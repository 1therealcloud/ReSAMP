// the platform layer's linux only parts: /proc and inotify
#include "platform.h"

#include <SDL3/SDL.h>
#include <dirent.h>
#include <dlfcn.h>
#include <execinfo.h>
#include <link.h>
#include <poll.h>
#include <setjmp.h>
#include <signal.h>
#include <ucontext.h>
#include <unistd.h>
#include <unordered_map>

#include <algorithm>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <string>
#include <sys/eventfd.h>
#include <sys/inotify.h>
#include <sys/stat.h>
#include <sys/uio.h>
#include <vector>

bool DebuggerAttached()
{
    // a tracer's pid in the process's status
    FILE* file = fopen("/proc/self/status", "r");
    char line[256];
    bool traced = false;

    if (!file)
        return false;
    while (fgets(line, sizeof(line), file))
    {
        if (strncmp(line, "TracerPid:", 10) == 0)
        {
            traced = atoi(line + 10) != 0;
            break;
        }
    }
    fclose(file);
    return traced;
}

struct DirectoryWatcher
{
    int notify; // the inotify instance
    int stop;   // an eventfd, readable once stopped
    std::string path;
    // the watched folders by their watch, with their paths in the folder ("" for itself)
    std::unordered_map<int, std::string> folders;
    bool scanned; // the subfolders are watched from the first wait, on the waiting thread
};

static const uint32_t WATCH_EVENTS = IN_CREATE | IN_DELETE | IN_MODIFY | IN_ATTRIB | IN_MOVED_FROM | IN_MOVED_TO | IN_DELETE_SELF | IN_MOVE_SELF | IN_ONLYDIR;
// folders this deep at most (a link back up stops there)
static const int WATCH_MAX_DEPTH = 32;

// a folder and its subfolders, links followed as ReadDirectory does
static void WatchFolder(DirectoryWatcher* watcher, const std::string& relPath, int depth)
{
    std::string full = relPath.empty() ? watcher->path : watcher->path + "/" + relPath;
    int wd = inotify_add_watch(watcher->notify, full.c_str(), WATCH_EVENTS);
    if (wd < 0)
        return;
    watcher->folders[wd] = relPath;
    if (depth >= WATCH_MAX_DEPTH)
        return;

    DIR* dir = opendir(full.c_str());
    if (!dir)
        return;
    while (struct dirent* found = readdir(dir))
    {
        if (!strcmp(found->d_name, ".") || !strcmp(found->d_name, ".."))
            continue;
        bool isDirectory = found->d_type == DT_DIR;
        if (found->d_type == DT_LNK || found->d_type == DT_UNKNOWN)
        {
            struct stat info;
            isDirectory = stat((full + "/" + found->d_name).c_str(), &info) == 0 && S_ISDIR(info.st_mode);
        }
        if (isDirectory)
            WatchFolder(watcher, relPath.empty() ? std::string(found->d_name) : relPath + "/" + found->d_name, depth + 1);
    }
    closedir(dir);
}

// a folder moved away and its subfolders
static void UnwatchFolder(DirectoryWatcher* watcher, const std::string& relPath)
{
    for (auto it = watcher->folders.begin(); it != watcher->folders.end();)
    {
        const std::string& path = it->second;
        if (path.compare(0, relPath.size(), relPath) == 0 && (path.size() == relPath.size() || path[relPath.size()] == '/'))
        {
            inotify_rm_watch(watcher->notify, it->first);
            it = watcher->folders.erase(it);
        }
        else
            ++it;
    }
}

DirectoryWatcher* OpenDirectoryWatcher(const char* path)
{
    char resolved[MAX_RESOLVED_PATH];
    path = ResolveGamePath(path, resolved, sizeof(resolved));
    int notify = inotify_init1(IN_NONBLOCK | IN_CLOEXEC);
    if (notify < 0)
        return NULL;
    int stop = eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
    int wd = stop >= 0 ? inotify_add_watch(notify, path, WATCH_EVENTS) : -1;
    if (wd < 0)
    {
        if (stop >= 0)
            close(stop);
        close(notify);
        return NULL;
    }
    DirectoryWatcher* watcher = new DirectoryWatcher;
    watcher->notify = notify;
    watcher->stop = stop;
    watcher->path = path;
    watcher->folders[wd] = "";
    watcher->scanned = false;
    return watcher;
}

eWatchResult WaitDirectoryWatcher(DirectoryWatcher* watcher, int32_t timeoutMs, DirectoryChangeCallback callback, void* userdata)
{
    if (!watcher->scanned)
    {
        watcher->scanned = true;
        WatchFolder(watcher, "", 0);
    }

    // the stop first, it wins over changes
    struct pollfd fds[2] = {{watcher->stop, POLLIN, 0}, {watcher->notify, POLLIN, 0}};
    int ready = poll(fds, 2, timeoutMs < 0 ? -1 : timeoutMs);
    if (ready < 0)
        return errno == EINTR ? WATCH_TIMEOUT : WATCH_FAILED;
    if (ready == 0)
        return WATCH_TIMEOUT;
    if (fds[0].revents)
        return WATCH_STOPPED;
    if (fds[1].revents & (POLLERR | POLLNVAL))
        return WATCH_FAILED;

    alignas(struct inotify_event) char buffer[16384];
    bool gone = false;
    for (;;)
    {
        // until there's nothing left (EAGAIN)
        ssize_t length = read(watcher->notify, buffer, sizeof(buffer));
        if (length <= 0)
            break;
        for (const char* p = buffer; p < buffer + length;)
        {
            const struct inotify_event* event = (const struct inotify_event*)p;
            p += sizeof(struct inotify_event) + event->len;

            if (event->mask & IN_Q_OVERFLOW)
            {
                // changes were lost, folders made meanwhile too
                callback(userdata, NULL);
                WatchFolder(watcher, "", 0);
                continue;
            }
            auto it = watcher->folders.find(event->wd);
            if (it == watcher->folders.end())
                continue;
            if (event->mask & IN_IGNORED)
            {
                gone = gone || it->second.empty();
                watcher->folders.erase(it);
                continue;
            }
            // a subfolder's going comes from its parent
            if (event->mask & (IN_DELETE_SELF | IN_MOVE_SELF))
            {
                gone = gone || it->second.empty();
                continue;
            }
            if (!event->len)
                continue;

            std::string relPath = it->second.empty() ? std::string(event->name) : it->second + "/" + event->name;
            if (event->mask & IN_ISDIR)
            {
                // a folder's own times
                if (event->mask & IN_ATTRIB)
                    continue;
                if (event->mask & IN_MOVED_FROM)
                    UnwatchFolder(watcher, relPath);
                if (event->mask & (IN_CREATE | IN_MOVED_TO))
                    WatchFolder(watcher, relPath, (int)std::count(relPath.begin(), relPath.end(), '/') + 1);
            }
            callback(userdata, relPath.c_str());
        }
    }
    if (gone)
    {
        callback(userdata, NULL);
        return WATCH_FAILED;
    }
    return WATCH_CHANGES;
}

void StopDirectoryWatcher(DirectoryWatcher* watcher)
{
    uint64_t one = 1;
    ssize_t written = write(watcher->stop, &one, sizeof(one));
    (void)written;
}

void CloseDirectoryWatcher(DirectoryWatcher* watcher)
{
    close(watcher->notify);
    close(watcher->stop);
    delete watcher;
}

bool GetProcessMemory(uint64_t* committed, uint64_t* resident)
{
    // statm's pages: size resident shared text lib data dt
    FILE* file = fopen("/proc/self/statm", "r");
    if (!file)
        return false;
    unsigned long long size, pages, shared, text, lib, data;
    int fields = fscanf(file, "%llu %llu %llu %llu %llu %llu", &size, &pages, &shared, &text, &lib, &data);
    fclose(file);
    if (fields != 6)
        return false;
    uint64_t pageSize = (uint64_t)sysconf(_SC_PAGESIZE);
    // data and stack stand for windows' committed private bytes
    *committed = data * pageSize;
    *resident = pages * pageSize;
    return true;
}

bool IsMemoryReadable(const void* memory, size_t size)
{
    if (size == 0)
        return true;
    // the kernel's copy fails rather than faulting on what can't be read
    char buffer[256];
    const char* p = (const char*)memory;
    while (size > 0)
    {
        size_t chunk = size < sizeof(buffer) ? size : sizeof(buffer);
        struct iovec local = {buffer, chunk};
        struct iovec remote = {(void*)p, chunk};
        if (process_vm_readv(getpid(), &local, 1, &remote, 1, 0) != (ssize_t)chunk)
            return false;
        p += chunk;
        size -= chunk;
    }
    return true;
}

// the crash report

static char s_crashPath[GAME_MAX_PATH];
static CrashReportProc s_crashProc;
// a stack overflow leaves none for the handler
static char s_crashStack[64 * 1024];

static const struct
{
    int signal;
    const char* name;
} s_crashSignals[] = {
    {SIGSEGV, "SIGSEGV"}, {SIGBUS, "SIGBUS"}, {SIGILL, "SIGILL"}, {SIGFPE, "SIGFPE"}, {SIGABRT, "SIGABRT"},
};

// "module+offset" of an address, its address alone outside the modules
static void CrashFormatAddress(char* buffer, size_t size, const void* address)
{
    Dl_info info;
    if (dladdr(address, &info) && info.dli_fname && info.dli_fname[0])
    {
        const char* name = strrchr(info.dli_fname, '/');
        snprintf(buffer, size, "%s+%zx", name ? name + 1 : info.dli_fname, (size_t)((const char*)address - (const char*)info.dli_fbase));
    }
    else
        snprintf(buffer, size, "%p", address);
}

static int CrashWriteModule(struct dl_phdr_info* info, size_t size, void* data)
{
    fprintf((FILE*)data, "%s    %p\n", info->dlpi_name[0] ? info->dlpi_name : program_invocation_short_name, (void*)info->dlpi_addr);
    return 0;
}

static void CrashHandler(int signal, siginfo_t* info, void* userContext)
{
    static volatile sig_atomic_t s_entered;
    if (!s_entered)
    {
        s_entered = 1;
        FILE* file = fopen(s_crashPath, "a");
        if (file)
        {
            const char* name = "signal";
            for (size_t i = 0; i < SDL_arraysize(s_crashSignals); i++)
            {
                if (s_crashSignals[i].signal == signal)
                    name = s_crashSignals[i].name;
            }
            char address[GAME_MAX_PATH + 32];

            fprintf(file, "\n%s caught an exception.\n", program_invocation_short_name);
            fprintf(file, "> Exception record:\n");
            fprintf(file, "Cause: %s, code: %d\n", name, info->si_code);
            fprintf(file, "Address: %p\n", info->si_addr);
            char location[sizeof(address)];
            location[0] = '\0';

            const ucontext_t* context = (const ucontext_t*)userContext;
#if defined(__x86_64__)
            const greg_t* r = context->uc_mcontext.gregs;
            CrashFormatAddress(address, sizeof(address), (const void*)r[REG_RIP]);
            fprintf(file, "Module: %s\n", address);
            SDL_strlcpy(location, address, sizeof(location));
            fprintf(file, "> Exception context:\n");
            fprintf(file, "RAX: %016llx    RBX: %016llx    RCX: %016llx\n", r[REG_RAX], r[REG_RBX], r[REG_RCX]);
            fprintf(file, "RDX: %016llx    RSI: %016llx    RDI: %016llx\n", r[REG_RDX], r[REG_RSI], r[REG_RDI]);
            fprintf(file, "RBP: %016llx    RSP: %016llx    RIP: %016llx\n", r[REG_RBP], r[REG_RSP], r[REG_RIP]);
            fprintf(file, "R8:  %016llx    R9:  %016llx    R10: %016llx\n", r[REG_R8], r[REG_R9], r[REG_R10]);
            fprintf(file, "R11: %016llx    R12: %016llx    R13: %016llx\n", r[REG_R11], r[REG_R12], r[REG_R13]);
            fprintf(file, "R14: %016llx    R15: %016llx    EFlags: %08llx\n", r[REG_R14], r[REG_R15], r[REG_EFL]);
#else
            (void)context;
#endif

            // the handler's own frames and the signal's trampoline come first
            void* frames[64];
            int count = backtrace(frames, SDL_arraysize(frames));
            fprintf(file, "> Stack:\n");
            for (int i = 0; i < count; i++)
            {
                CrashFormatAddress(address, sizeof(address), frames[i]);
                fprintf(file, "%s\n", address);
            }

            fprintf(file, "> Modules:\n");
            dl_iterate_phdr(CrashWriteModule, file);
            fclose(file);

            // not async signal safe, the report is written already if it hangs
            if (s_crashProc)
                s_crashProc(name, location[0] ? location : "unknown");
        }
    }

    // SA_RESETHAND put the default back: a fault comes again on the return, a sent signal is sent again
    if (info->si_code <= 0)
        raise(signal);
}

size_t GetProcessMemoryUsage()
{
    // statm's second number: the resident pages
    FILE* file = fopen("/proc/self/statm", "r");
    if (!file)
        return 0;
    unsigned long size = 0, resident = 0;
    int numRead = fscanf(file, "%lu %lu", &size, &resident);
    fclose(file);
    if (numRead != 2)
        return 0;
    return (size_t)resident * (size_t)sysconf(_SC_PAGESIZE);
}

void SetDebugOutputHandler(DebugOutputProc proc) {}

static thread_local sigjmp_buf* s_pGuardJump;

static void GuardHandler(int signal)
{
    siglongjmp(*s_pGuardJump, 1);
}

bool RunGuarded(void (*proc)(void*), void* data)
{
    struct sigaction action, oldSegv, oldBus;
    memset(&action, 0, sizeof(action));
    action.sa_handler = GuardHandler;
    action.sa_flags = SA_ONSTACK | SA_NODEFER;
    sigemptyset(&action.sa_mask);
    sigaction(SIGSEGV, &action, &oldSegv);
    sigaction(SIGBUS, &action, &oldBus);

    sigjmp_buf jump;
    sigjmp_buf* pOldJump = s_pGuardJump;
    s_pGuardJump = &jump;
    bool bOk = true;
    if (sigsetjmp(jump, 1) == 0)
        proc(data);
    else
        bOk = false;
    s_pGuardJump = pOldJump;

    sigaction(SIGSEGV, &oldSegv, NULL);
    sigaction(SIGBUS, &oldBus, NULL);
    return bOk;
}

void InstallCrashHandler(const char* path, CrashReportProc proc)
{
    if (!path || s_crashPath[0])
        return;
    SDL_strlcpy(s_crashPath, path, sizeof(s_crashPath));
    s_crashProc = proc;

    // the first backtrace loads libgcc, which mustn't happen in the handler
    void* frame;
    backtrace(&frame, 1);

    stack_t stack;
    stack.ss_sp = s_crashStack;
    stack.ss_size = sizeof(s_crashStack);
    stack.ss_flags = 0;
    sigaltstack(&stack, NULL);

    struct sigaction action;
    memset(&action, 0, sizeof(action));
    action.sa_sigaction = CrashHandler;
    action.sa_flags = SA_SIGINFO | SA_ONSTACK | SA_RESETHAND;
    sigemptyset(&action.sa_mask);
    for (size_t i = 0; i < SDL_arraysize(s_crashSignals); i++)
        sigaction(s_crashSignals[i].signal, &action, NULL);
}

void RaiseFatalError()
{
    abort();
}
