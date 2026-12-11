// the platform layer on windows
#include <windows.h>

#include "../Text/charset.h"
#include "internal.h"
#include "platform.h"

#include <SDL3/SDL.h>
// psapi.h and shellapi.h need windows.h first
#include <fcntl.h>
#include <io.h>
#include <shellapi.h>

#include <psapi.h>
#include <stdio.h>
#include <string.h>

#pragma comment(lib, "psapi.lib")

uint32_t GetWheelScrollLines()
{
    UINT lines = 3;
    SystemParametersInfoA(SPI_GETWHEELSCROLLLINES, 0, &lines, 0);
    return lines;
}

const char* GetSystemCharset()
{
    static char charset[64];

    if (charset[0])
        return charset;
    UINT codepage = GetACP();
    if (codepage == CP_UTF8)
        strcpy(charset, "UTF-8");
    else
        snprintf(charset, sizeof(charset), "CP%u", codepage);
    if (!charset[0] || !CharsetExists(charset))
        strcpy(charset, "WINDOWS-1252");
    return charset;
}

void DebugOutput(const char* text)
{
    OutputDebugStringA(text);
}

bool SystemToUtf8(const char* ansi, char* out, int outSize)
{
    WCHAR wide[MAX_PATH * 2];
    if (!MultiByteToWideChar(CP_ACP, 0, ansi, -1, wide, MAX_PATH * 2))
        return false;
    return WideCharToMultiByte(CP_UTF8, 0, wide, -1, out, outSize, NULL, NULL) != 0;
}

bool Utf8ToSystem(const char* utf8, char* out, int outSize)
{
    WCHAR wide[MAX_PATH * 2];
    if (!MultiByteToWideChar(CP_UTF8, 0, utf8, -1, wide, MAX_PATH * 2))
        return false;
    BOOL lossy = FALSE;
    if (!WideCharToMultiByte(CP_ACP, 0, wide, -1, out, outSize, NULL, &lossy))
        return false;
    // a path the ansi apis can't open is no path
    return !lossy;
}

bool SetWorkingDirectory(const char* path)
{
    return SetCurrentDirectoryA(path) != 0;
}

bool AcquireSingleInstance(const char* name)
{
    // a named event, as the original: it lives as long as the process
    CreateEventA(NULL, FALSE, TRUE, name);
    return GetLastError() != ERROR_ALREADY_EXISTS;
}

bool GetUserDataDirectory(char* buffer, size_t size)
{
    const char* folder = SDL_GetUserFolder(SDL_FOLDER_DOCUMENTS);
    if (!folder || size == 0 || !Utf8ToSystem(folder, buffer, (int)size))
        return false;
    size_t length = strlen(buffer);
    while (length > 0 && (buffer[length - 1] == '\\' || buffer[length - 1] == '/'))
        buffer[--length] = '\0';
    return length > 0;
}

const char* ResolveGamePath(const char* path, char* buffer, size_t size)
{
    (void)buffer;
    (void)size;
    return path;
}

FILE* MemFOpen(const void* data, size_t size, bool text)
{
    // tmpfile's file is deleted when it's closed
    FILE* file = tmpfile();
    if (file == NULL)
        return NULL;
    if ((size != 0 && fwrite(data, 1, size, file) != size) || fflush(file) != 0)
    {
        fclose(file);
        return NULL;
    }
    rewind(file);
    if (text)
        _setmode(_fileno(file), _O_TEXT);
    return file;
}

bool DebuggerAttached()
{
    return IsDebuggerPresent() != FALSE;
}

void GetLanguageIds(uint16_t* system, uint16_t* user, uint16_t* keyboard)
{
    *system = LANGIDFROMLCID(GetSystemDefaultLCID());
    *user = LANGIDFROMLCID(GetUserDefaultLCID());
    *keyboard = LOWORD((DWORD_PTR)GetKeyboardLayout(0));
}

struct Directory
{
    HANDLE find;
    WIN32_FIND_DATAA data;
    bool first;
};

Directory* OpenDirectory(const char* path)
{
    char search[GAME_MAX_PATH * 2];
    snprintf(search, sizeof(search), "%s\\*.*", path);
    Directory* directory = new Directory;
    directory->find = FindFirstFileA(search, &directory->data);
    if (directory->find == INVALID_HANDLE_VALUE)
    {
        delete directory;
        return NULL;
    }
    directory->first = true;
    return directory;
}

bool ReadDirectory(Directory* directory, DirectoryEntry* entry)
{
    if (!directory->first && !FindNextFileA(directory->find, &directory->data))
        return false;
    directory->first = false;
    strcpy(entry->name, directory->data.cFileName);
    entry->isDirectory = (directory->data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
    entry->size = entry->isDirectory ? 0 : ((uint64_t)directory->data.nFileSizeHigh << 32) | directory->data.nFileSizeLow;
    entry->writeTime = ((uint64_t)directory->data.ftLastWriteTime.dwHighDateTime << 32) | directory->data.ftLastWriteTime.dwLowDateTime;
    return true;
}

void CloseDirectory(Directory* directory)
{
    FindClose(directory->find);
    delete directory;
}

ePathType GetPathType(const char* path)
{
    DWORD attributes = GetFileAttributesA(path);
    if (attributes == INVALID_FILE_ATTRIBUTES)
        return PATH_NONE;
    return (attributes & FILE_ATTRIBUTE_DIRECTORY) ? PATH_DIRECTORY : PATH_FILE;
}

bool GetFileInfo(const char* path, uint64_t* size, uint64_t* writeTime)
{
    WIN32_FILE_ATTRIBUTE_DATA data;
    if (!GetFileAttributesExA(path, GetFileExInfoStandard, &data))
        return false;
    *size = ((uint64_t)data.nFileSizeHigh << 32) | data.nFileSizeLow;
    *writeTime = ((uint64_t)data.ftLastWriteTime.dwHighDateTime << 32) | data.ftLastWriteTime.dwLowDateTime;
    return true;
}

struct DirectoryWatcher
{
    HANDLE directory;
    HANDLE stop; // manual reset: once set, every wait stops
    OVERLAPPED overlapped;
    bool reading; // a ReadDirectoryChangesW is pending
    // the folder's, to tell a folder's own changes
    wchar_t path[GAME_MAX_PATH * 2];
    size_t pathLength;
    // FILE_NOTIFY_INFORMATION records, dword aligned; 64 kb at most for a folder on the network
    DWORD changes[16384];
};

static const DWORD WATCH_FILTER =
    FILE_NOTIFY_CHANGE_FILE_NAME | FILE_NOTIFY_CHANGE_DIR_NAME | FILE_NOTIFY_CHANGE_SIZE | FILE_NOTIFY_CHANGE_LAST_WRITE | FILE_NOTIFY_CHANGE_CREATION;

DirectoryWatcher* OpenDirectoryWatcher(const char* path)
{
    DirectoryWatcher* watcher = new DirectoryWatcher;
    memset(&watcher->overlapped, 0, sizeof(watcher->overlapped));
    watcher->reading = false;
    int length = MultiByteToWideChar(CP_ACP, 0, path, -1, watcher->path, GAME_MAX_PATH * 2);
    watcher->pathLength = length > 0 ? (size_t)length - 1 : 0;
    watcher->directory = CreateFileA(path, FILE_LIST_DIRECTORY, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, NULL, OPEN_EXISTING,
                                     FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OVERLAPPED, NULL);
    watcher->stop = CreateEventA(NULL, TRUE, FALSE, NULL);
    watcher->overlapped.hEvent = CreateEventA(NULL, TRUE, FALSE, NULL);
    if (length <= 0 || watcher->directory == INVALID_HANDLE_VALUE || !watcher->stop || !watcher->overlapped.hEvent)
    {
        CloseDirectoryWatcher(watcher);
        return NULL;
    }
    return watcher;
}

// a folder's FILE_ACTION_MODIFIED is its times changing with its entries, which come themselves
static bool IsFolderModified(const DirectoryWatcher* watcher, const FILE_NOTIFY_INFORMATION* info)
{
    if (info->Action != FILE_ACTION_MODIFIED)
        return false;
    wchar_t full[GAME_MAX_PATH * 4];
    size_t nameLength = info->FileNameLength / sizeof(WCHAR);
    if (watcher->pathLength + 1 + nameLength >= sizeof(full) / sizeof(full[0]))
        return false;
    memcpy(full, watcher->path, watcher->pathLength * sizeof(wchar_t));
    full[watcher->pathLength] = L'\\';
    memcpy(full + watcher->pathLength + 1, info->FileName, nameLength * sizeof(wchar_t));
    full[watcher->pathLength + 1 + nameLength] = L'\0';
    DWORD attributes = GetFileAttributesW(full);
    return attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
}

eWatchResult WaitDirectoryWatcher(DirectoryWatcher* watcher, int32_t timeoutMs, DirectoryChangeCallback callback, void* userdata)
{
    if (WaitForSingleObject(watcher->stop, 0) == WAIT_OBJECT_0)
        return WATCH_STOPPED;
    // the system keeps what changes between two reads
    if (!watcher->reading)
    {
        DWORD unused = 0;
        ResetEvent(watcher->overlapped.hEvent);
        if (!ReadDirectoryChangesW(watcher->directory, watcher->changes, sizeof(watcher->changes), TRUE, WATCH_FILTER, &unused, &watcher->overlapped, NULL))
            return WATCH_FAILED;
        watcher->reading = true;
    }

    // the stop first, it wins over changes
    HANDLE handles[2] = {watcher->stop, watcher->overlapped.hEvent};
    DWORD waited = WaitForMultipleObjects(2, handles, FALSE, timeoutMs < 0 ? INFINITE : (DWORD)timeoutMs);
    if (waited == WAIT_TIMEOUT)
        return WATCH_TIMEOUT;
    if (waited == WAIT_OBJECT_0)
        return WATCH_STOPPED;
    if (waited != WAIT_OBJECT_0 + 1)
        return WATCH_FAILED;

    DWORD bytes = 0;
    BOOL completed = GetOverlappedResult(watcher->directory, &watcher->overlapped, &bytes, FALSE);
    watcher->reading = false;
    if (!completed)
    {
        if (GetLastError() != ERROR_NOTIFY_ENUM_DIR)
            return WATCH_FAILED;
        bytes = 0;
    }
    // more than the buffer holds
    if (bytes == 0)
    {
        callback(userdata, NULL);
        return WATCH_CHANGES;
    }

    const BYTE* record = (const BYTE*)watcher->changes;
    for (;;)
    {
        const FILE_NOTIFY_INFORMATION* info = (const FILE_NOTIFY_INFORMATION*)record;
        if (!IsFolderModified(watcher, info))
        {
            char name[GAME_MAX_PATH * 4];
            int length = WideCharToMultiByte(CP_ACP, 0, info->FileName, (int)(info->FileNameLength / sizeof(WCHAR)), name, (int)sizeof(name) - 1, NULL, NULL);
            if (length > 0)
            {
                name[length] = '\0';
                for (char* c = name; *c; c++)
                {
                    if (*c == '\\')
                        *c = '/';
                }
                callback(userdata, name);
            }
            else
                callback(userdata, NULL);
        }
        if (!info->NextEntryOffset)
            break;
        record += info->NextEntryOffset;
    }
    return WATCH_CHANGES;
}

void StopDirectoryWatcher(DirectoryWatcher* watcher)
{
    SetEvent(watcher->stop);
}

void CloseDirectoryWatcher(DirectoryWatcher* watcher)
{
    if (watcher->reading)
    {
        // the read writes into the watcher until it's cancelled
        DWORD bytes = 0;
        CancelIoEx(watcher->directory, &watcher->overlapped);
        GetOverlappedResult(watcher->directory, &watcher->overlapped, &bytes, TRUE);
    }
    if (watcher->directory != INVALID_HANDLE_VALUE)
        CloseHandle(watcher->directory);
    if (watcher->overlapped.hEvent)
        CloseHandle(watcher->overlapped.hEvent);
    if (watcher->stop)
        CloseHandle(watcher->stop);
    delete watcher;
}

size_t Utf8ToWide(const char* text, wchar_t* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    int length = MultiByteToWideChar(CP_UTF8, 0, text, -1, out, (int)outSize);
    if (length <= 0)
    {
        out[0] = L'\0';
        return 0;
    }
    return (size_t)length - 1;
}

size_t WideToUtf8(const wchar_t* text, char* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    int length = WideCharToMultiByte(CP_UTF8, 0, text, -1, out, (int)outSize, NULL, NULL);
    if (length <= 0)
    {
        out[0] = '\0';
        return 0;
    }
    return (size_t)length - 1;
}

static int s_argc;
static char** s_argv;

char** GetCommandLineArgs(int* argc)
{
    // built once from the wide command line, kept for the process's life
    if (!s_argv)
    {
        int count = 0;
        LPWSTR* wide = CommandLineToArgvW(GetCommandLineW(), &count);
        if (!wide)
        {
            *argc = 0;
            return NULL;
        }
        size_t bytes = (count + 1) * sizeof(char*);
        for (int i = 0; i < count; i++)
        {
            int length = WideCharToMultiByte(CP_UTF8, 0, wide[i], -1, NULL, 0, NULL, NULL);
            bytes += length > 0 ? length : 1;
        }
        char** argv = (char**)SDL_malloc(bytes);
        if (argv)
        {
            char* text = (char*)(argv + count + 1);
            char* end = (char*)argv + bytes;
            for (int i = 0; i < count; i++)
            {
                argv[i] = text;
                int length = WideCharToMultiByte(CP_UTF8, 0, wide[i], -1, text, (int)(end - text), NULL, NULL);
                if (length <= 0)
                {
                    *text = '\0';
                    length = 1;
                }
                text += length;
            }
            argv[count] = NULL;
            s_argc = count;
            s_argv = argv;
        }
        LocalFree(wide);
    }
    *argc = s_argc;
    return s_argv;
}

bool GetProcessMemory(uint64_t* committed, uint64_t* resident)
{
    PROCESS_MEMORY_COUNTERS counters;
    memset(&counters, 0, sizeof(counters));
    if (!GetProcessMemoryInfo(GetCurrentProcess(), &counters, sizeof(counters)))
        return false;
    *committed = counters.PagefileUsage;
    *resident = counters.WorkingSetSize;
    return true;
}

bool IsMemoryReadable(const void* memory, size_t size)
{
    if (size == 0)
        return true;
    return !IsBadReadPtr(memory, size);
}
