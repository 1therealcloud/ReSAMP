#include "platform.h"

#include <SDL3/SDL.h>
#include <iconv.h>
#include <mutex>

#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if defined(_WIN32)
#include <windows.h>
// psapi.h and shellapi.h need windows.h first
#include <psapi.h>
#include <shellapi.h>
// _setmode for PlatFMemOpen
#include <fcntl.h>
#include <io.h>
#pragma comment(lib, "psapi.lib")
#else
#include <dirent.h>
#include <sys/stat.h>
#include <unistd.h>
#if defined(__linux__)
#include <sys/uio.h>
#endif
#endif

// time

// deviation: GetTickCount counts from boot, sdl from its start; an hour on top keeps tests like `now - last > n`
// against a zero-initialised last true from the start, as they are with the system's uptime
#define PLAT_TICK_COUNT_BASE 3600000u

uint32_t PlatGetWheelScrollLines()
{
#if defined(_WIN32)
    UINT lines = 3;
    SystemParametersInfoA(SPI_GETWHEELSCROLLLINES, 0, &lines, 0);
    return lines;
#else
    return 3;
#endif
}

uint32_t PlatGetSystemMemoryMB()
{
    return (uint32_t)SDL_GetSystemRAM();
}

uint32_t PlatGetTickCount()
{
    return (uint32_t)SDL_GetTicks() + PLAT_TICK_COUNT_BASE;
}

uint64_t PlatGetTicks()
{
    return SDL_GetTicks();
}

uint64_t PlatGetPerformanceCounter()
{
    return SDL_GetPerformanceCounter();
}

uint64_t PlatGetPerformanceFrequency()
{
    return SDL_GetPerformanceFrequency();
}

void PlatSleep(uint32_t ms)
{
    SDL_Delay(ms);
}

void PlatSleepPrecise(uint64_t ns)
{
    SDL_DelayPrecise(ns);
}

// text

static bool CharsetExists(const char* charset)
{
    iconv_t cd = iconv_open("UTF-8", charset);
    if (cd == (iconv_t)-1)
        return false;
    iconv_close(cd);
    return true;
}

const char* PlatGetSystemCharset()
{
    static char charset[64];

    if (charset[0])
        return charset;
#if defined(_WIN32)
    UINT codepage = GetACP();
    if (codepage == CP_UTF8)
        strcpy(charset, "UTF-8");
    else
        snprintf(charset, sizeof(charset), "CP%u", codepage);
#else
    // LC_ALL, LC_CTYPE or LANG as language_territory.charset@modifier
    const char* locale = getenv("LC_ALL");
    if (!locale || !*locale)
        locale = getenv("LC_CTYPE");
    if (!locale || !*locale)
        locale = getenv("LANG");
    const char* dot = locale ? strchr(locale, '.') : NULL;
    if (dot)
    {
        size_t length = strcspn(dot + 1, "@");
        if (length < sizeof(charset))
        {
            memcpy(charset, dot + 1, length);
            charset[length] = '\0';
        }
        // a utf-8 locale says nothing about the servers' legacy charset
        if (SDL_strcasecmp(charset, "UTF-8") == 0 || SDL_strcasecmp(charset, "utf8") == 0)
            charset[0] = '\0';
    }
    // else the ansi codepage windows (GetACP) has for the locale's language
    if (!charset[0] && locale && strcspn(locale, "_.@") == 2)
    {
        static const struct
        {
            const char* language;
            const char* codepage;
        } codepages[] = {
            {"uk", "CP1251"}, {"ru", "CP1251"}, {"be", "CP1251"}, {"bg", "CP1251"}, {"sr", "CP1251"}, {"mk", "CP1251"},
            {"pl", "CP1250"}, {"cs", "CP1250"}, {"sk", "CP1250"}, {"hu", "CP1250"}, {"ro", "CP1250"}, {"hr", "CP1250"},
            {"sl", "CP1250"}, {"el", "CP1253"}, {"tr", "CP1254"}, {"he", "CP1255"}, {"ar", "CP1256"}, {"lt", "CP1257"},
            {"lv", "CP1257"}, {"et", "CP1257"}, {"vi", "CP1258"},
        };
        for (size_t i = 0; i < SDL_arraysize(codepages); i++)
        {
            if (SDL_strncasecmp(locale, codepages[i].language, 2) == 0)
            {
                strcpy(charset, codepages[i].codepage);
                break;
            }
        }
    }
#endif
    if (!charset[0] || !CharsetExists(charset))
        strcpy(charset, "WINDOWS-1252");
    return charset;
}

const char* PlatGetServerCharset()
{
#pragma todo("server charset: a config or per-server override")
    return PlatGetSystemCharset();
}

// one iconv descriptor per direction, opened on first use
struct PlatConverter
{
    char from[64];
    char to[64];
    iconv_t cd;
};

static PlatConverter s_converters[8];
static int s_converterCount;
static std::mutex s_converterMutex;

static iconv_t GetConverter(const char* from, const char* to)
{
    for (int i = 0; i < s_converterCount; i++)
    {
        if (strcmp(s_converters[i].from, from) == 0 && strcmp(s_converters[i].to, to) == 0)
            return s_converters[i].cd;
    }
    iconv_t cd = iconv_open(to, from);
    if (s_converterCount < (int)(sizeof(s_converters) / sizeof(s_converters[0])) && strlen(from) < 64 && strlen(to) < 64)
    {
        PlatConverter& converter = s_converters[s_converterCount++];
        strcpy(converter.from, from);
        strcpy(converter.to, to);
        converter.cd = cd;
    }
    return cd;
}

// the length of the character at text, for skipping one the converter refuses
static size_t InputCharLength(bool utf8, const char* text, size_t left)
{
    size_t length = 1;
    if (utf8)
    {
        unsigned char lead = (unsigned char)text[0];
        if (lead >= 0xF0)
            length = 4;
        else if (lead >= 0xE0)
            length = 3;
        else if (lead >= 0xC0)
            length = 2;
        // a broken sequence ends at the first byte that doesn't continue it
        for (size_t i = 1; i < length; i++)
        {
            if (i >= left || ((unsigned char)text[i] & 0xC0) != 0x80)
                return i;
        }
    }
    return length < left ? length : left;
}

size_t PlatConvert(const char* fromCharset, const char* toCharset, const char* text, char* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    out[0] = '\0';
    if (!text || !*text)
        return 0;

    std::lock_guard<std::mutex> lock(s_converterMutex);
    iconv_t cd = GetConverter(fromCharset, toCharset);
    bool utf8 = SDL_strcasecmp(fromCharset, "UTF-8") == 0;
    char* input = (char*)text;
    size_t inputLeft = strlen(text);
    char* output = out;
    size_t outputLeft = outSize - 1;

    if (cd == (iconv_t)-1)
    {
        // no such charset: ascii passes, the rest is unknown
        while (inputLeft && outputLeft)
        {
            size_t length = InputCharLength(utf8, input, inputLeft);
            *output++ = (unsigned char)*input < 0x80 ? *input : '?';
            outputLeft--;
            input += length;
            inputLeft -= length;
        }
        *output = '\0';
        return (size_t)(output - out);
    }

    iconv(cd, NULL, NULL, NULL, NULL);
    while (inputLeft)
    {
        if (iconv(cd, &input, &inputLeft, &output, &outputLeft) != (size_t)-1)
            break;
        // E2BIG: out is full, iconv stopped on a whole character
        if (errno != EILSEQ && errno != EINVAL)
            break;
        // deviation: characters the other side can't represent become '?' (sa-mp passed the bytes through)
        size_t length = InputCharLength(utf8, input, inputLeft);
        input += length;
        inputLeft -= length;
        if (!outputLeft)
            break;
        *output++ = '?';
        outputLeft--;
    }
    // stateful charsets return to their initial state
    iconv(cd, NULL, NULL, &output, &outputLeft);
    *output = '\0';
    return (size_t)(output - out);
}

size_t PlatServerToUtf8(const char* text, char* out, size_t outSize)
{
    return PlatConvert(PlatGetServerCharset(), "UTF-8", text, out, outSize);
}

size_t PlatUtf8ToServer(const char* text, char* out, size_t outSize)
{
    return PlatConvert("UTF-8", PlatGetServerCharset(), text, out, outSize);
}

size_t PlatUtf8Length(const char* text)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    while (left > 0)
    {
        size_t step = InputCharLength(true, text, left);
        text += step;
        left -= step;
        length++;
    }
    return length;
}

size_t PlatUtf8Copy(char* out, size_t outSize, const char* text, size_t maxChars)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    if (outSize == 0)
        return 0;
    while (left > 0 && maxChars > 0)
    {
        size_t step = InputCharLength(true, text, left);
        if (length + step + 1 > outSize)
            break;
        memcpy(out + length, text, step);
        length += step;
        text += step;
        left -= step;
        maxChars--;
    }
    out[length] = '\0';
    return length;
}

// debug output

void PlatDebugOutput(const char* text)
{
#if defined(_WIN32)
    OutputDebugStringA(text);
#else
    fputs(text, stderr);
#endif
}

// message boxes

void PlatMessageBox(const char* title, const char* text, ePlatMessageBox type)
{
    char utf8Title[512];
    char utf8Text[4096];
    SDL_MessageBoxFlags flags = SDL_MESSAGEBOX_INFORMATION;

    if (type == PLAT_MESSAGEBOX_ERROR)
        flags = SDL_MESSAGEBOX_ERROR;
    else if (type == PLAT_MESSAGEBOX_WARNING)
        flags = SDL_MESSAGEBOX_WARNING;
    PlatConvert(PlatGetSystemCharset(), "UTF-8", title, utf8Title, sizeof(utf8Title));
    PlatConvert(PlatGetSystemCharset(), "UTF-8", text, utf8Text, sizeof(utf8Text));
    // deviation: no MB_TOPMOST | MB_TASKMODAL, sdl's boxes are modal to the calling thread
    SDL_ShowSimpleMessageBox(flags, utf8Title, utf8Text, NULL);
}

// files and paths: the game's paths are in the system's ansi code page on windows, sdl's in utf-8

#if defined(_WIN32)
static bool AnsiToUtf8(const char* ansi, char* out, int outSize)
{
    WCHAR wide[MAX_PATH * 2];
    if (!MultiByteToWideChar(CP_ACP, 0, ansi, -1, wide, MAX_PATH * 2))
        return false;
    return WideCharToMultiByte(CP_UTF8, 0, wide, -1, out, outSize, NULL, NULL) != 0;
}

static bool Utf8ToAnsi(const char* utf8, char* out, int outSize)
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
#else
static bool AnsiToUtf8(const char* ansi, char* out, int outSize)
{
    return SDL_strlcpy(out, ansi, (size_t)outSize) < (size_t)outSize;
}

static bool Utf8ToAnsi(const char* utf8, char* out, int outSize)
{
    return SDL_strlcpy(out, utf8, (size_t)outSize) < (size_t)outSize;
}
#endif

bool PlatPathExists(const char* path)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    char utf8[1024];
    path = PlatResolvePath(path, resolved, sizeof(resolved));
    if (!AnsiToUtf8(path, utf8, sizeof(utf8)))
        return false;
    return SDL_GetPathInfo(utf8, NULL);
}

bool PlatCreateDirectory(const char* path)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    char utf8[1024];
    path = PlatResolvePath(path, resolved, sizeof(resolved));
    if (!AnsiToUtf8(path, utf8, sizeof(utf8)))
        return false;
    // sdl's creates the parents as well, the game makes each level itself
    return SDL_CreateDirectory(utf8);
}

bool PlatGetDocumentsDirectory(char* buffer, size_t size)
{
    const char* folder = SDL_GetUserFolder(SDL_FOLDER_DOCUMENTS);
    if (!folder || size == 0 || !Utf8ToAnsi(folder, buffer, (int)size))
        return false;
    size_t length = strlen(buffer);
    while (length > 0 && (buffer[length - 1] == '\\' || buffer[length - 1] == '/'))
        buffer[--length] = '\0';
    return length > 0;
}

bool PlatGetCurrentDirectory(char* buffer, size_t size)
{
    char* current = SDL_GetCurrentDirectory();
    bool result = false;
    if (current)
    {
        result = Utf8ToAnsi(current, buffer, (int)size);
        SDL_free(current);
        size_t length = result ? strlen(buffer) : 0;
        // GetCurrentDirectory's has no trailing separator, sdl's has
        while (length > 3 && (buffer[length - 1] == '\\' || buffer[length - 1] == '/'))
            buffer[--length] = '\0';
    }
    return result;
}

bool PlatSetCurrentDirectory(const char* path)
{
#if defined(_WIN32)
    return SetCurrentDirectoryA(path) != 0;
#else
    char resolved[PLAT_MAX_RESOLVED_PATH];
    return chdir(PlatResolvePath(path, resolved, sizeof(resolved))) == 0;
#endif
}

bool PlatAcquireSingleInstance(const char* name)
{
#if defined(_WIN32)
    // a named event, as the original: it lives as long as the process
    CreateEventA(NULL, FALSE, TRUE, name);
    return GetLastError() != ERROR_ALREADY_EXISTS;
#else
#pragma todo("single instance off windows (a lock file)")
    (void)name;
    return true;
#endif
}

void PlatActivateOtherInstance(const char* windowClass, const char* title)
{
#if defined(_WIN32)
    HWND window = FindWindowA(windowClass, title);

    if (window)
        SetForegroundWindow(window);
#else
    (void)windowClass;
    (void)title;
#endif
}

bool PlatGetUserDataDirectory(char* buffer, size_t size)
{
#if defined(_WIN32)
    return PlatGetDocumentsDirectory(buffer, size);
#else
    // the xdg spec ignores a relative XDG_DATA_HOME
    const char* data = getenv("XDG_DATA_HOME");
    const char* home = getenv("HOME");
    int written;

    if (size == 0)
        return false;
    if (data && data[0] == '/')
        written = snprintf(buffer, size, "%s", data);
    else if (home && home[0])
        written = snprintf(buffer, size, "%s/.local/share", home);
    else
        return false;
    if (written < 0 || (size_t)written >= size)
        return false;
    size_t length = strlen(buffer);
    while (length > 1 && buffer[length - 1] == '/')
        buffer[--length] = '\0';
    return length > 0;
#endif
}

// game paths off windows

#if !defined(_WIN32)
#include <string>
#include <unordered_map>

// an entry's name as found, by its directory's absolute path and its lowered name ("dir\0name")
static std::unordered_map<std::string, std::string> s_pathCache;
static std::mutex s_pathMutex;

static bool EntryExists(const std::string& path)
{
    struct stat info;
    return lstat(path.c_str(), &info) == 0;
}

// the entry of dir (absolute as absoluteDir) named name in any case, "" if there is none
static std::string FindEntry(const std::string& dir, const std::string& absoluteDir, const std::string& name)
{
    std::string key = absoluteDir;
    key += '\0';
    for (char c : name)
        key += (char)SDL_tolower((unsigned char)c);

    auto cached = s_pathCache.find(key);
    if (cached != s_pathCache.end())
    {
        // gone, or made again in another case, since it was looked up
        if (EntryExists(dir + "/" + cached->second))
            return cached->second;
        s_pathCache.erase(cached);
    }

    std::string result;
    DIR* directory = opendir(dir.c_str());
    if (!directory)
        return result;
    while (struct dirent* entry = readdir(directory))
    {
        if (SDL_strcasecmp(entry->d_name, name.c_str()) == 0)
        {
            result = entry->d_name;
            break;
        }
    }
    closedir(directory);
    if (!result.empty())
        s_pathCache[key] = result;
    return result;
}

// each part of a slashed path that isn't there as written, in the case its directory has it
static std::string ResolveCase(const std::string& path)
{
    std::lock_guard<std::mutex> lock(s_pathMutex);
    bool absolute = path[0] == '/';
    std::string base;
    std::string result;
    bool matching = true;
    size_t start = 0;

    // a relative path's directories are keyed under the current one
    if (!absolute)
    {
        char* current = getcwd(NULL, 0);
        base = current ? current : ".";
        free(current);
    }

    while (start <= path.size())
    {
        size_t end = path.find('/', start);
        if (end == std::string::npos)
            end = path.size();
        std::string part = path.substr(start, end - start);

        if (matching && !part.empty() && part != "." && part != ".." && !EntryExists(result + part))
        {
            std::string dir = result.empty() ? "." : result;
            std::string absoluteDir = absolute ? dir : base + "/" + dir;
            std::string found = FindEntry(dir, absoluteDir, part);
            if (found.empty())
                matching = false; // the rest is made, or isn't there: as written
            else
                part = found;
        }
        result += part;
        if (end < path.size())
            result += '/';
        start = end + 1;
    }
    return result;
}
#endif

const char* PlatResolvePath(const char* path, char* buffer, size_t size)
{
#if defined(_WIN32)
    (void)buffer;
    (void)size;
    return path;
#else
    if (!path || !path[0])
        return path;
    std::string slashed(path);
    for (char& c : slashed)
    {
        if (c == '\\')
            c = '/';
    }
    // windows drops a name's trailing spaces and dots, the data's lists have names with them (gta.dat)
    while (slashed.size() > 1 && (slashed.back() == ' ' || slashed.back() == '.'))
        slashed.pop_back();
    std::string result = EntryExists(slashed) ? slashed : ResolveCase(slashed);
    if (result.size() + 1 > size)
        return path;
    memcpy(buffer, result.c_str(), result.size() + 1);
    return buffer;
#endif
}

FILE* PlatFOpen(const char* path, const char* mode)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    return fopen(PlatResolvePath(path, resolved, sizeof(resolved)), mode);
}

FILE* PlatFMemOpen(const void* data, size_t size, bool text)
{
#if defined(_WIN32)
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
#else
    (void)text;
    // older glibc's fmemopen fails on an empty buffer, an empty temporary file reads the same
    if (size == 0)
        return tmpfile();
    return fmemopen(const_cast<void*>(data), size, "r");
#endif
}

// the process and the system

#if defined(_WIN32)
#include <intrin.h>
#else
#if defined(__i386__) || defined(__x86_64__)
#include <cpuid.h>
#include <x86intrin.h>
#endif
#if defined(__linux__)
#include <sys/sysinfo.h>
#endif
#include <string>

static std::string s_commandLine;
#endif

void PlatSetCommandLine(int argc, char** argv)
{
#if defined(_WIN32)
    (void)argc;
    (void)argv;
#else
    s_commandLine.clear();
    for (int i = 0; i < argc; i++)
    {
        const char* argument = argv[i];
        bool quoted = false;

        // the game's split takes no empty argument and no quotes inside one
        if (!argument[0])
            continue;
        for (const char* p = argument; *p; p++)
        {
            if ((unsigned char)*p <= ' ')
                quoted = true;
        }
        if (!s_commandLine.empty())
            s_commandLine += ' ';
        if (quoted)
            s_commandLine += '"';
        s_commandLine += argument;
        if (quoted)
            s_commandLine += '"';
    }
#endif
}

const char* PlatGetCommandLine()
{
#if defined(_WIN32)
    return GetCommandLineA();
#else
    return s_commandLine.c_str();
#endif
}

bool PlatIsDebuggerPresent()
{
#if defined(_WIN32)
    return IsDebuggerPresent() != FALSE;
#elif defined(__linux__)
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
#else
    return false;
#endif
}

bool PlatGetCpuVendor(char* vendor)
{
    // cpuid 0: the vendor in ebx, edx, ecx
#if defined(_MSC_VER) && (defined(_M_IX86) || defined(_M_X64))
    int registers[4];

    __cpuid(registers, 0);
    memcpy(vendor, &registers[1], 4);
    memcpy(vendor + 4, &registers[3], 4);
    memcpy(vendor + 8, &registers[2], 4);
    return true;
#elif defined(__i386__) || defined(__x86_64__)
    unsigned int eax, ebx, ecx, edx;

    if (!__get_cpuid(0, &eax, &ebx, &ecx, &edx))
        return false;
    memcpy(vendor, &ebx, 4);
    memcpy(vendor + 4, &edx, 4);
    memcpy(vendor + 8, &ecx, 4);
    return true;
#else
    (void)vendor;
    return false;
#endif
}

void PlatGetOsVersion(uint32_t* platformId, uint32_t* major, uint32_t* minor)
{
#if defined(_WIN32)
    OSVERSIONINFOA version;

    version.dwOSVersionInfoSize = sizeof(version);
#pragma warning(suppress : 4996)
    GetVersionExA(&version);
    *platformId = version.dwPlatformId;
    *major = version.dwMajorVersion;
    *minor = version.dwMinorVersion;
#else
    *platformId = PLAT_OS_WIN32_NT;
    *major = 10;
    *minor = 0;
#endif
}

void PlatGetMemoryStatus(PlatMemoryStatus* status)
{
#if defined(_WIN32)
    MEMORYSTATUS memory;

    GlobalMemoryStatus(&memory);
    status->totalPhys = memory.dwTotalPhys;
    status->availPhys = memory.dwAvailPhys;
    status->totalVirtual = memory.dwTotalVirtual;
    status->availVirtual = memory.dwAvailVirtual;
#elif defined(__linux__)
    struct sysinfo info;

    memset(status, 0, sizeof(*status));
    if (sysinfo(&info) != 0)
        return;
    status->totalPhys = (uint64_t)info.totalram * info.mem_unit;
    status->availPhys = (uint64_t)info.freeram * info.mem_unit;
    // deviation: the memory and swap the system has, windows' was the process's address space
    status->totalVirtual = status->totalPhys + (uint64_t)info.totalswap * info.mem_unit;
    status->availVirtual = status->availPhys + (uint64_t)info.freeswap * info.mem_unit;
#else
    status->totalPhys = (uint64_t)SDL_GetSystemRAM() << 20;
    status->availPhys = status->totalPhys;
    status->totalVirtual = status->totalPhys;
    status->availVirtual = status->totalPhys;
#endif
}

#if !defined(_WIN32)
// the locale's language as a windows language id: the languages the game has texts or keyboards for, else english
static uint16_t LocaleLanguageId()
{
    static const struct
    {
        const char* code;
        uint16_t primary;
    } languages[] = {
        {"en", 0x09}, {"de", 0x07}, {"fr", 0x0c}, {"es", 0x0a}, {"it", 0x10},
    };
    const char* locale = getenv("LC_ALL");

    if (!locale || !*locale)
        locale = getenv("LC_MESSAGES");
    if (!locale || !*locale)
        locale = getenv("LANG");
    if (!locale)
        locale = "";

    for (size_t i = 0; i < SDL_arraysize(languages); i++)
    {
        if (SDL_strncasecmp(locale, languages[i].code, 2) == 0 && !SDL_isalpha((unsigned char)locale[2]))
        {
            // SUBLANG_DEFAULT, but australia's english (SUBLANG_ENGLISH_AUS), which the game tests
            uint16_t sub = 0x01;
            if (languages[i].primary == 0x09 && SDL_strncasecmp(locale + 2, "_AU", 3) == 0)
                sub = 0x03;
            return (uint16_t)(languages[i].primary | sub << 10);
        }
    }
    return 0x0409;
}
#endif

void PlatGetLanguageIds(uint16_t* system, uint16_t* user, uint16_t* keyboard)
{
#if defined(_WIN32)
    *system = LANGIDFROMLCID(GetSystemDefaultLCID());
    *user = LANGIDFROMLCID(GetUserDefaultLCID());
    *keyboard = LOWORD((DWORD_PTR)GetKeyboardLayout(0));
#else
    // deviation: the keyboard's layout is the locale's language too
    *system = *user = *keyboard = LocaleLanguageId();
#endif
}

bool PlatFindCdromVolume(const char* label, char* root, size_t size)
{
#if defined(_WIN32)
    char drive[5];
    char volume[256];
    int length = 0;
    bool found = false;

    uint32_t needed = GetLogicalDriveStringsA(0, NULL);
    char* drives = new char[needed];
    uint32_t count = GetLogicalDriveStringsA(needed, drives);

    // "C:\", "D:\" and so on, each terminated
    for (uint32_t i = 0; i < count; i++)
    {
        drive[length] = drives[i];
        length++;

        if (drives[i] == '\0')
        {
            if (GetDriveTypeA(drive) == DRIVE_CDROM && GetVolumeInformationA(drive, volume, 255, NULL, NULL, NULL, NULL, 0) && strcmp(volume, label) == 0)
            {
                found = SDL_strlcpy(root, drive, size) < size;
                break;
            }

            length = 0;
        }
    }

    delete[] drives;

    return found;
#else
    // deviation: no disc lookup off windows
    (void)label;
    (void)root;
    (void)size;
    return false;
#endif
}

void PlatSuppressCriticalErrorBoxes(bool suppress)
{
#if defined(_WIN32)
    SetErrorMode(suppress ? SEM_FAILCRITICALERRORS : 0);
#else
    (void)suppress;
#endif
}

#if defined(_WIN32)
static STICKYKEYS s_savedStickyKeys;
#endif

void PlatClearForegroundLockTimeout()
{
#if defined(_WIN32)
    SystemParametersInfoA(SPI_SETFOREGROUNDLOCKTIMEOUT, 0, 0, SPIF_SENDCHANGE);
#endif
}

void PlatDisableSystemSettings()
{
#if defined(_WIN32)
    STICKYKEYS stickyKeys;

    SystemParametersInfoA(SPI_SETSCREENSAVEACTIVE, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETPOWEROFFACTIVE, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETLOWPOWERACTIVE, 0, 0, SPIF_SENDCHANGE);

    s_savedStickyKeys.cbSize = sizeof(STICKYKEYS);
    stickyKeys.cbSize = sizeof(STICKYKEYS);

    SystemParametersInfoA(SPI_GETSTICKYKEYS, sizeof(STICKYKEYS), &s_savedStickyKeys, SPIF_SENDCHANGE);

    // SKF_HOTKEYACTIVE off, and sticky keys with it
    stickyKeys.dwFlags = 0x100;

    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &stickyKeys, SPIF_SENDCHANGE);
#endif
}

void PlatRestoreSystemSettings()
{
#if defined(_WIN32)
    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &s_savedStickyKeys, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETPOWEROFFACTIVE, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETLOWPOWERACTIVE, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETSCREENSAVEACTIVE, 1, 0, SPIF_SENDCHANGE);
#endif
}

// windows

void* PlatGetNativeWindow(SDL_Window* window)
{
#if defined(_WIN32)
    return SDL_GetPointerProperty(SDL_GetWindowProperties(window), SDL_PROP_WINDOW_WIN32_HWND_POINTER, NULL);
#else
    return window;
#endif
}

void PlatClearWindowTopmost(SDL_Window* window)
{
#if defined(_WIN32)
    HWND handle = (HWND)PlatGetNativeWindow(window);

    if (handle)
        SetWindowPos(handle, HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE);
#else
    (void)window;
#endif
}

#if defined(_WIN32)
static void (*s_sizeMoveCallback)();

static bool SDLCALL SizeMoveHook(void* userdata, MSG* msg)
{
    if (msg->message == WM_ENTERSIZEMOVE && s_sizeMoveCallback)
        s_sizeMoveCallback();
    return true;
}
#endif

void PlatSetSizeMoveCallback(void (*callback)())
{
#if defined(_WIN32)
    s_sizeMoveCallback = callback;
    SDL_SetWindowsMessageHook(callback ? SizeMoveHook : NULL, NULL);
#else
    (void)callback;
#endif
}

// clipboard

wchar_t* PlatGetClipboardTextWide()
{
    if (!SDL_HasClipboardText())
        return NULL;
    char* utf8 = SDL_GetClipboardText();
    if (!utf8)
        return NULL;
    wchar_t* wide = (wchar_t*)SDL_iconv_string("WCHAR_T", "UTF-8", utf8, strlen(utf8) + 1);
    SDL_free(utf8);
    return wide;
}

bool PlatSetClipboardTextWide(const wchar_t* text, size_t length)
{
    char* utf8 = SDL_iconv_string("UTF-8", "WCHAR_T", (const char*)text, length * sizeof(wchar_t));
    if (!utf8)
        return false;
    bool result = SDL_SetClipboardText(utf8);
    SDL_free(utf8);
    return result;
}

void PlatFree(void* memory)
{
    SDL_free(memory);
}

// keyboard and mouse state

#define VKEY_LBUTTON 0x01
#define VKEY_RBUTTON 0x02
#define VKEY_MBUTTON 0x04
#define VKEY_XBUTTON1 0x05
#define VKEY_XBUTTON2 0x06
#define VKEY_SHIFT 0x10
#define VKEY_CONTROL 0x11
#define VKEY_MENU 0x12
#define VKEY_LSHIFT 0xA0
#define VKEY_RSHIFT 0xA1
#define VKEY_LCONTROL 0xA2
#define VKEY_RCONTROL 0xA3
#define VKEY_LMENU 0xA4
#define VKEY_RMENU 0xA5

struct VirtualKeyScancode
{
    uint8_t vk;
    SDL_Scancode scancode;
};

// one row per key; the first row of a virtual-key code is its scancode
static const VirtualKeyScancode s_keys[] = {
    {0x08, SDL_SCANCODE_BACKSPACE},
    {0x09, SDL_SCANCODE_TAB},
    {0x0D, SDL_SCANCODE_RETURN},
    {0x0D, SDL_SCANCODE_KP_ENTER},
    {VKEY_SHIFT, SDL_SCANCODE_LSHIFT},
    {VKEY_SHIFT, SDL_SCANCODE_RSHIFT},
    {VKEY_CONTROL, SDL_SCANCODE_LCTRL},
    {VKEY_CONTROL, SDL_SCANCODE_RCTRL},
    {VKEY_MENU, SDL_SCANCODE_LALT},
    {VKEY_MENU, SDL_SCANCODE_RALT},
    {0x13, SDL_SCANCODE_PAUSE},
    {0x14, SDL_SCANCODE_CAPSLOCK},
    {0x1B, SDL_SCANCODE_ESCAPE},
    {0x20, SDL_SCANCODE_SPACE},
    {0x21, SDL_SCANCODE_PAGEUP},
    {0x22, SDL_SCANCODE_PAGEDOWN},
    {0x23, SDL_SCANCODE_END},
    {0x24, SDL_SCANCODE_HOME},
    {0x25, SDL_SCANCODE_LEFT},
    {0x26, SDL_SCANCODE_UP},
    {0x27, SDL_SCANCODE_RIGHT},
    {0x28, SDL_SCANCODE_DOWN},
    {0x2C, SDL_SCANCODE_PRINTSCREEN},
    {0x2D, SDL_SCANCODE_INSERT},
    {0x2E, SDL_SCANCODE_DELETE},
    {0x30, SDL_SCANCODE_0},
    {0x31, SDL_SCANCODE_1},
    {0x32, SDL_SCANCODE_2},
    {0x33, SDL_SCANCODE_3},
    {0x34, SDL_SCANCODE_4},
    {0x35, SDL_SCANCODE_5},
    {0x36, SDL_SCANCODE_6},
    {0x37, SDL_SCANCODE_7},
    {0x38, SDL_SCANCODE_8},
    {0x39, SDL_SCANCODE_9},
    {0x41, SDL_SCANCODE_A},
    {0x42, SDL_SCANCODE_B},
    {0x43, SDL_SCANCODE_C},
    {0x44, SDL_SCANCODE_D},
    {0x45, SDL_SCANCODE_E},
    {0x46, SDL_SCANCODE_F},
    {0x47, SDL_SCANCODE_G},
    {0x48, SDL_SCANCODE_H},
    {0x49, SDL_SCANCODE_I},
    {0x4A, SDL_SCANCODE_J},
    {0x4B, SDL_SCANCODE_K},
    {0x4C, SDL_SCANCODE_L},
    {0x4D, SDL_SCANCODE_M},
    {0x4E, SDL_SCANCODE_N},
    {0x4F, SDL_SCANCODE_O},
    {0x50, SDL_SCANCODE_P},
    {0x51, SDL_SCANCODE_Q},
    {0x52, SDL_SCANCODE_R},
    {0x53, SDL_SCANCODE_S},
    {0x54, SDL_SCANCODE_T},
    {0x55, SDL_SCANCODE_U},
    {0x56, SDL_SCANCODE_V},
    {0x57, SDL_SCANCODE_W},
    {0x58, SDL_SCANCODE_X},
    {0x59, SDL_SCANCODE_Y},
    {0x5A, SDL_SCANCODE_Z},
    {0x5B, SDL_SCANCODE_LGUI},
    {0x5C, SDL_SCANCODE_RGUI},
    {0x5D, SDL_SCANCODE_APPLICATION},
    {0x60, SDL_SCANCODE_KP_0},
    {0x61, SDL_SCANCODE_KP_1},
    {0x62, SDL_SCANCODE_KP_2},
    {0x63, SDL_SCANCODE_KP_3},
    {0x64, SDL_SCANCODE_KP_4},
    {0x65, SDL_SCANCODE_KP_5},
    {0x66, SDL_SCANCODE_KP_6},
    {0x67, SDL_SCANCODE_KP_7},
    {0x68, SDL_SCANCODE_KP_8},
    {0x69, SDL_SCANCODE_KP_9},
    {0x6A, SDL_SCANCODE_KP_MULTIPLY},
    {0x6B, SDL_SCANCODE_KP_PLUS},
    {0x6D, SDL_SCANCODE_KP_MINUS},
    {0x6E, SDL_SCANCODE_KP_PERIOD},
    {0x6F, SDL_SCANCODE_KP_DIVIDE},
    {0x70, SDL_SCANCODE_F1},
    {0x71, SDL_SCANCODE_F2},
    {0x72, SDL_SCANCODE_F3},
    {0x73, SDL_SCANCODE_F4},
    {0x74, SDL_SCANCODE_F5},
    {0x75, SDL_SCANCODE_F6},
    {0x76, SDL_SCANCODE_F7},
    {0x77, SDL_SCANCODE_F8},
    {0x78, SDL_SCANCODE_F9},
    {0x79, SDL_SCANCODE_F10},
    {0x7A, SDL_SCANCODE_F11},
    {0x7B, SDL_SCANCODE_F12},
    {0x90, SDL_SCANCODE_NUMLOCKCLEAR},
    {0x91, SDL_SCANCODE_SCROLLLOCK},
    {VKEY_LSHIFT, SDL_SCANCODE_LSHIFT},
    {VKEY_RSHIFT, SDL_SCANCODE_RSHIFT},
    {VKEY_LCONTROL, SDL_SCANCODE_LCTRL},
    {VKEY_RCONTROL, SDL_SCANCODE_RCTRL},
    {VKEY_LMENU, SDL_SCANCODE_LALT},
    {VKEY_RMENU, SDL_SCANCODE_RALT},
    {0xBA, SDL_SCANCODE_SEMICOLON},
    {0xBB, SDL_SCANCODE_EQUALS},
    {0xBC, SDL_SCANCODE_COMMA},
    {0xBD, SDL_SCANCODE_MINUS},
    {0xBE, SDL_SCANCODE_PERIOD},
    {0xBF, SDL_SCANCODE_SLASH},
    {0xC0, SDL_SCANCODE_GRAVE},
    {0xDB, SDL_SCANCODE_LEFTBRACKET},
    {0xDC, SDL_SCANCODE_BACKSLASH},
    {0xDD, SDL_SCANCODE_RIGHTBRACKET},
    {0xDE, SDL_SCANCODE_APOSTROPHE},
    {0xE2, SDL_SCANCODE_NONUSBACKSLASH},
};

// the keypad's keys without num lock are the navigation keys, as windows sends them
static const VirtualKeyScancode s_keypadNoNumLock[] = {
    {0x2D, SDL_SCANCODE_KP_0}, {0x23, SDL_SCANCODE_KP_1}, {0x28, SDL_SCANCODE_KP_2}, {0x22, SDL_SCANCODE_KP_3}, {0x25, SDL_SCANCODE_KP_4},      {0x0C, SDL_SCANCODE_KP_5},
    {0x27, SDL_SCANCODE_KP_6}, {0x24, SDL_SCANCODE_KP_7}, {0x26, SDL_SCANCODE_KP_8}, {0x21, SDL_SCANCODE_KP_9}, {0x2E, SDL_SCANCODE_KP_PERIOD},
};

// bit 0 of PlatGetAsyncKeyState
static bool s_pressed[256];
// PlatSetInputBlocked's
static bool s_keysBlocked;
static bool s_mouseButtonsBlocked;

void PlatNoteKeyPressed(int vk)
{
    if (vk > 0 && vk < 256)
        s_pressed[vk] = true;
}

int PlatVirtualKeyToScancode(int vk)
{
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].vk == vk)
            return s_keys[i].scancode;
    }
    return SDL_SCANCODE_UNKNOWN;
}

int PlatScancodeToVirtualKey(int scancode)
{
    if (!(SDL_GetModState() & SDL_KMOD_NUM))
    {
        for (size_t i = 0; i < SDL_arraysize(s_keypadNoNumLock); i++)
        {
            if (s_keypadNoNumLock[i].scancode == scancode)
                return s_keypadNoNumLock[i].vk;
        }
    }
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].scancode == scancode)
            return s_keys[i].vk;
    }
    return 0;
}

bool PlatIsExtendedScancode(int scancode)
{
    switch (scancode)
    {
        case SDL_SCANCODE_RCTRL:
        case SDL_SCANCODE_RALT:
        case SDL_SCANCODE_INSERT:
        case SDL_SCANCODE_DELETE:
        case SDL_SCANCODE_HOME:
        case SDL_SCANCODE_END:
        case SDL_SCANCODE_PAGEUP:
        case SDL_SCANCODE_PAGEDOWN:
        case SDL_SCANCODE_LEFT:
        case SDL_SCANCODE_RIGHT:
        case SDL_SCANCODE_UP:
        case SDL_SCANCODE_DOWN:
        case SDL_SCANCODE_KP_DIVIDE:
        case SDL_SCANCODE_KP_ENTER:
        case SDL_SCANCODE_NUMLOCKCLEAR:
        case SDL_SCANCODE_LGUI:
        case SDL_SCANCODE_RGUI:
        case SDL_SCANCODE_APPLICATION:
        case SDL_SCANCODE_PRINTSCREEN:
            return true;
    }
    return false;
}

static bool IsVirtualKeyDown(int vk)
{
    const bool* keys = SDL_GetKeyboardState(NULL);
    SDL_MouseButtonFlags buttons;

    switch (vk)
    {
        case VKEY_LBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_LMASK) != 0;
        case VKEY_RBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_RMASK) != 0;
        case VKEY_MBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_MMASK) != 0;
        case VKEY_XBUTTON1:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_X1MASK) != 0;
        case VKEY_XBUTTON2:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_X2MASK) != 0;
        case VKEY_SHIFT:
            return keys[SDL_SCANCODE_LSHIFT] || keys[SDL_SCANCODE_RSHIFT];
        case VKEY_CONTROL:
            return keys[SDL_SCANCODE_LCTRL] || keys[SDL_SCANCODE_RCTRL];
        case VKEY_MENU:
            return keys[SDL_SCANCODE_LALT] || keys[SDL_SCANCODE_RALT];
    }

    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].vk == vk && keys[s_keys[i].scancode])
            return true;
    }
    return false;
}

static bool IsMouseButton(int vk)
{
    return vk == VKEY_LBUTTON || vk == VKEY_RBUTTON || vk == VKEY_MBUTTON || vk == VKEY_XBUTTON1 || vk == VKEY_XBUTTON2;
}

void PlatSetInputBlocked(bool keys, bool mouseButtons)
{
    // nothing pressed before a change carries over
    if (keys != s_keysBlocked || mouseButtons != s_mouseButtonsBlocked)
    {
        for (int vk = 0; vk < (int)SDL_arraysize(s_pressed); vk++)
        {
            if (IsMouseButton(vk) ? mouseButtons != s_mouseButtonsBlocked : keys != s_keysBlocked)
                s_pressed[vk] = false;
        }
    }
    s_keysBlocked = keys;
    s_mouseButtonsBlocked = mouseButtons;
}

int16_t PlatGetAsyncKeyState(int vk)
{
    int16_t state = 0;

    if (IsMouseButton(vk) ? s_mouseButtonsBlocked : s_keysBlocked)
        return 0;

    // deviation: sdl's state is the window's, GetAsyncKeyState's was the whole system's
    if (IsVirtualKeyDown(vk))
        state |= (int16_t)0x8000;
    if (vk > 0 && vk < 256 && s_pressed[vk])
    {
        state |= 1;
        s_pressed[vk] = false;
    }
    return state;
}

// folders

#if defined(_WIN32)
struct PlatDirectory
{
    HANDLE find;
    WIN32_FIND_DATAA data;
    bool first;
};

PlatDirectory* PlatOpenDirectory(const char* path)
{
    char search[PLAT_MAX_PATH * 2];
    snprintf(search, sizeof(search), "%s\\*.*", path);
    PlatDirectory* directory = new PlatDirectory;
    directory->find = FindFirstFileA(search, &directory->data);
    if (directory->find == INVALID_HANDLE_VALUE)
    {
        delete directory;
        return NULL;
    }
    directory->first = true;
    return directory;
}

bool PlatReadDirectory(PlatDirectory* directory, PlatDirectoryEntry* entry)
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

void PlatCloseDirectory(PlatDirectory* directory)
{
    FindClose(directory->find);
    delete directory;
}

ePlatPathType PlatGetPathType(const char* path)
{
    DWORD attributes = GetFileAttributesA(path);
    if (attributes == INVALID_FILE_ATTRIBUTES)
        return PLAT_PATH_NONE;
    return (attributes & FILE_ATTRIBUTE_DIRECTORY) ? PLAT_PATH_DIRECTORY : PLAT_PATH_FILE;
}

bool PlatGetFileInfo(const char* path, uint64_t* size, uint64_t* writeTime)
{
    WIN32_FILE_ATTRIBUTE_DATA data;
    if (!GetFileAttributesExA(path, GetFileExInfoStandard, &data))
        return false;
    *size = ((uint64_t)data.nFileSizeHigh << 32) | data.nFileSizeLow;
    *writeTime = ((uint64_t)data.ftLastWriteTime.dwHighDateTime << 32) | data.ftLastWriteTime.dwLowDateTime;
    return true;
}
#else
struct PlatDirectory
{
    DIR* dir;
    char path[PLAT_MAX_PATH];
};

PlatDirectory* PlatOpenDirectory(const char* path)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    path = PlatResolvePath(path, resolved, sizeof(resolved));
    DIR* dir = opendir(path);
    if (!dir)
        return NULL;
    PlatDirectory* directory = new PlatDirectory;
    directory->dir = dir;
    SDL_strlcpy(directory->path, path, sizeof(directory->path));
    return directory;
}

bool PlatReadDirectory(PlatDirectory* directory, PlatDirectoryEntry* entry)
{
    struct dirent* found = readdir(directory->dir);
    if (!found)
        return false;
    SDL_strlcpy(entry->name, found->d_name, sizeof(entry->name));
    // d_type doesn't follow links, FindFirstFileA's attributes are the target's for a folder link
    char full[PLAT_MAX_PATH * 2];
    snprintf(full, sizeof(full), "%s/%s", directory->path, found->d_name);
    struct stat info;
    bool bFound = stat(full, &info) == 0;
    entry->isDirectory = bFound && S_ISDIR(info.st_mode);
    entry->size = bFound && !entry->isDirectory ? (uint64_t)info.st_size : 0;
    entry->writeTime = bFound ? (uint64_t)info.st_mtim.tv_sec * 1000000000 + (uint64_t)info.st_mtim.tv_nsec : 0;
    return true;
}

void PlatCloseDirectory(PlatDirectory* directory)
{
    closedir(directory->dir);
    delete directory;
}

ePlatPathType PlatGetPathType(const char* path)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    struct stat info;
    if (stat(PlatResolvePath(path, resolved, sizeof(resolved)), &info) != 0)
        return PLAT_PATH_NONE;
    return S_ISDIR(info.st_mode) ? PLAT_PATH_DIRECTORY : PLAT_PATH_FILE;
}

bool PlatGetFileInfo(const char* path, uint64_t* size, uint64_t* writeTime)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    struct stat info;
    if (stat(PlatResolvePath(path, resolved, sizeof(resolved)), &info) != 0)
        return false;
    *size = S_ISDIR(info.st_mode) ? 0 : (uint64_t)info.st_size;
    *writeTime = (uint64_t)info.st_mtim.tv_sec * 1000000000 + (uint64_t)info.st_mtim.tv_nsec;
    return true;
}
#endif

// folder watchers

#if defined(_WIN32)
struct PlatDirectoryWatcher
{
    HANDLE directory;
    HANDLE stop; // manual reset: once set, every wait stops
    OVERLAPPED overlapped;
    bool reading; // a ReadDirectoryChangesW is pending
    // the folder's, to tell a folder's own changes
    wchar_t path[PLAT_MAX_PATH * 2];
    size_t pathLength;
    // FILE_NOTIFY_INFORMATION records, dword aligned; 64 kb at most for a folder on the network
    DWORD changes[16384];
};

static const DWORD WATCH_FILTER =
    FILE_NOTIFY_CHANGE_FILE_NAME | FILE_NOTIFY_CHANGE_DIR_NAME | FILE_NOTIFY_CHANGE_SIZE | FILE_NOTIFY_CHANGE_LAST_WRITE | FILE_NOTIFY_CHANGE_CREATION;

PlatDirectoryWatcher* PlatOpenDirectoryWatcher(const char* path)
{
    PlatDirectoryWatcher* watcher = new PlatDirectoryWatcher;
    memset(&watcher->overlapped, 0, sizeof(watcher->overlapped));
    watcher->reading = false;
    int length = MultiByteToWideChar(CP_ACP, 0, path, -1, watcher->path, PLAT_MAX_PATH * 2);
    watcher->pathLength = length > 0 ? (size_t)length - 1 : 0;
    watcher->directory = CreateFileA(path, FILE_LIST_DIRECTORY, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, NULL, OPEN_EXISTING,
                                     FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OVERLAPPED, NULL);
    watcher->stop = CreateEventA(NULL, TRUE, FALSE, NULL);
    watcher->overlapped.hEvent = CreateEventA(NULL, TRUE, FALSE, NULL);
    if (length <= 0 || watcher->directory == INVALID_HANDLE_VALUE || !watcher->stop || !watcher->overlapped.hEvent)
    {
        PlatCloseDirectoryWatcher(watcher);
        return NULL;
    }
    return watcher;
}

// a folder's FILE_ACTION_MODIFIED is its times changing with its entries, which come themselves
static bool IsFolderModified(const PlatDirectoryWatcher* watcher, const FILE_NOTIFY_INFORMATION* info)
{
    if (info->Action != FILE_ACTION_MODIFIED)
        return false;
    wchar_t full[PLAT_MAX_PATH * 4];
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

ePlatWatchResult PlatWaitDirectoryWatcher(PlatDirectoryWatcher* watcher, int32_t timeoutMs, PlatDirectoryChangeCallback callback, void* userdata)
{
    if (WaitForSingleObject(watcher->stop, 0) == WAIT_OBJECT_0)
        return PLAT_WATCH_STOPPED;
    // the system keeps what changes between two reads
    if (!watcher->reading)
    {
        DWORD unused = 0;
        ResetEvent(watcher->overlapped.hEvent);
        if (!ReadDirectoryChangesW(watcher->directory, watcher->changes, sizeof(watcher->changes), TRUE, WATCH_FILTER, &unused, &watcher->overlapped, NULL))
            return PLAT_WATCH_FAILED;
        watcher->reading = true;
    }

    // the stop first, it wins over changes
    HANDLE handles[2] = {watcher->stop, watcher->overlapped.hEvent};
    DWORD waited = WaitForMultipleObjects(2, handles, FALSE, timeoutMs < 0 ? INFINITE : (DWORD)timeoutMs);
    if (waited == WAIT_TIMEOUT)
        return PLAT_WATCH_TIMEOUT;
    if (waited == WAIT_OBJECT_0)
        return PLAT_WATCH_STOPPED;
    if (waited != WAIT_OBJECT_0 + 1)
        return PLAT_WATCH_FAILED;

    DWORD bytes = 0;
    BOOL completed = GetOverlappedResult(watcher->directory, &watcher->overlapped, &bytes, FALSE);
    watcher->reading = false;
    if (!completed)
    {
        if (GetLastError() != ERROR_NOTIFY_ENUM_DIR)
            return PLAT_WATCH_FAILED;
        bytes = 0;
    }
    // more than the buffer holds
    if (bytes == 0)
    {
        callback(userdata, NULL);
        return PLAT_WATCH_CHANGES;
    }

    const BYTE* record = (const BYTE*)watcher->changes;
    for (;;)
    {
        const FILE_NOTIFY_INFORMATION* info = (const FILE_NOTIFY_INFORMATION*)record;
        if (!IsFolderModified(watcher, info))
        {
            char name[PLAT_MAX_PATH * 4];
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
    return PLAT_WATCH_CHANGES;
}

void PlatStopDirectoryWatcher(PlatDirectoryWatcher* watcher)
{
    SetEvent(watcher->stop);
}

void PlatCloseDirectoryWatcher(PlatDirectoryWatcher* watcher)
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
#elif defined(__linux__)
#include <algorithm>
#include <poll.h>
#include <sys/eventfd.h>
#include <sys/inotify.h>

struct PlatDirectoryWatcher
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

// a folder and its subfolders, links followed as PlatReadDirectory does
static void WatchFolder(PlatDirectoryWatcher* watcher, const std::string& relPath, int depth)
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
static void UnwatchFolder(PlatDirectoryWatcher* watcher, const std::string& relPath)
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

PlatDirectoryWatcher* PlatOpenDirectoryWatcher(const char* path)
{
    char resolved[PLAT_MAX_RESOLVED_PATH];
    path = PlatResolvePath(path, resolved, sizeof(resolved));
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
    PlatDirectoryWatcher* watcher = new PlatDirectoryWatcher;
    watcher->notify = notify;
    watcher->stop = stop;
    watcher->path = path;
    watcher->folders[wd] = "";
    watcher->scanned = false;
    return watcher;
}

ePlatWatchResult PlatWaitDirectoryWatcher(PlatDirectoryWatcher* watcher, int32_t timeoutMs, PlatDirectoryChangeCallback callback, void* userdata)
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
        return errno == EINTR ? PLAT_WATCH_TIMEOUT : PLAT_WATCH_FAILED;
    if (ready == 0)
        return PLAT_WATCH_TIMEOUT;
    if (fds[0].revents)
        return PLAT_WATCH_STOPPED;
    if (fds[1].revents & (POLLERR | POLLNVAL))
        return PLAT_WATCH_FAILED;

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
        return PLAT_WATCH_FAILED;
    }
    return PLAT_WATCH_CHANGES;
}

void PlatStopDirectoryWatcher(PlatDirectoryWatcher* watcher)
{
    uint64_t one = 1;
    ssize_t written = write(watcher->stop, &one, sizeof(one));
    (void)written;
}

void PlatCloseDirectoryWatcher(PlatDirectoryWatcher* watcher)
{
    close(watcher->notify);
    close(watcher->stop);
    delete watcher;
}
#else
#pragma todo("folder watchers off windows and linux")
PlatDirectoryWatcher* PlatOpenDirectoryWatcher(const char* path)
{
    (void)path;
    return NULL;
}

ePlatWatchResult PlatWaitDirectoryWatcher(PlatDirectoryWatcher* watcher, int32_t timeoutMs, PlatDirectoryChangeCallback callback, void* userdata)
{
    (void)watcher;
    (void)timeoutMs;
    (void)callback;
    (void)userdata;
    return PLAT_WATCH_FAILED;
}

void PlatStopDirectoryWatcher(PlatDirectoryWatcher* watcher)
{
    (void)watcher;
}

void PlatCloseDirectoryWatcher(PlatDirectoryWatcher* watcher)
{
    (void)watcher;
}
#endif

// wide text

#if defined(_WIN32)
size_t PlatUtf8ToWide(const char* text, wchar_t* out, size_t outSize)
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

size_t PlatWideToUtf8(const wchar_t* text, char* out, size_t outSize)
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
#else
// one code point of utf-8, U+FFFD and a byte for an invalid sequence
static uint32_t DecodeUtf8(const unsigned char*& p)
{
    unsigned char c = *p++;
    if (c < 0x80)
        return c;
    int extra;
    uint32_t cp, min;
    if ((c & 0xe0) == 0xc0)
        extra = 1, cp = c & 0x1f, min = 0x80;
    else if ((c & 0xf0) == 0xe0)
        extra = 2, cp = c & 0x0f, min = 0x800;
    else if ((c & 0xf8) == 0xf0)
        extra = 3, cp = c & 0x07, min = 0x10000;
    else
        return 0xfffd;
    for (int i = 0; i < extra; i++)
    {
        if ((p[i] & 0xc0) != 0x80)
            return 0xfffd;
    }
    for (int i = 0; i < extra; i++)
        cp = (cp << 6) | (*p++ & 0x3f);
    if (cp < min || cp > 0x10ffff || (cp >= 0xd800 && cp <= 0xdfff))
        return 0xfffd;
    return cp;
}

size_t PlatUtf8ToWide(const char* text, wchar_t* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    const unsigned char* p = (const unsigned char*)text;
    size_t length = 0;
    while (*p && length + 1 < outSize)
        out[length++] = (wchar_t)DecodeUtf8(p);
    out[length] = L'\0';
    return length;
}

size_t PlatWideToUtf8(const wchar_t* text, char* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    size_t length = 0;
    for (; *text; text++)
    {
        uint32_t cp = (uint32_t)*text;
        if (cp > 0x10ffff || (cp >= 0xd800 && cp <= 0xdfff))
            cp = 0xfffd;
        char bytes[4];
        size_t count;
        if (cp < 0x80)
            bytes[0] = (char)cp, count = 1;
        else if (cp < 0x800)
            bytes[0] = (char)(0xc0 | (cp >> 6)), bytes[1] = (char)(0x80 | (cp & 0x3f)), count = 2;
        else if (cp < 0x10000)
            bytes[0] = (char)(0xe0 | (cp >> 12)), bytes[1] = (char)(0x80 | ((cp >> 6) & 0x3f)),
            bytes[2] = (char)(0x80 | (cp & 0x3f)), count = 3;
        else
            bytes[0] = (char)(0xf0 | (cp >> 18)), bytes[1] = (char)(0x80 | ((cp >> 12) & 0x3f)),
            bytes[2] = (char)(0x80 | ((cp >> 6) & 0x3f)), bytes[3] = (char)(0x80 | (cp & 0x3f)), count = 4;
        // never a cut character
        if (length + count >= outSize)
            break;
        memcpy(out + length, bytes, count);
        length += count;
    }
    out[length] = '\0';
    return length;
}
#endif

// the process

char** PlatGetCommandLineUtf8(int* argc)
{
    *argc = 0;
#if defined(_WIN32)
    int count = 0;
    LPWSTR* wide = CommandLineToArgvW(GetCommandLineW(), &count);
    if (!wide)
        return NULL;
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
        *argc = count;
    }
    LocalFree(wide);
    return argv;
#elif defined(__linux__)
    // the arguments as the kernel keeps them, each terminated
    FILE* file = fopen("/proc/self/cmdline", "rb");
    if (!file)
        return NULL;
    size_t size = 0, capacity = 4096;
    char* data = (char*)SDL_malloc(capacity);
    while (data)
    {
        size += fread(data + size, 1, capacity - size, file);
        if (size < capacity)
            break;
        capacity *= 2;
        char* grown = (char*)SDL_realloc(data, capacity);
        if (!grown)
            SDL_free(data);
        data = grown;
    }
    fclose(file);
    if (!data)
        return NULL;
    int count = 0;
    for (size_t i = 0; i < size; i++)
        count += data[i] == '\0';
    if (size > 0 && data[size - 1] != '\0')
        count++;
    char** argv = (char**)SDL_malloc((count + 1) * sizeof(char*) + size + 1);
    if (argv)
    {
        char* text = (char*)(argv + count + 1);
        memcpy(text, data, size);
        text[size] = '\0';
        for (int i = 0; i < count; i++)
        {
            argv[i] = text;
            text += strlen(text) + 1;
        }
        argv[count] = NULL;
        *argc = count;
    }
    SDL_free(data);
    return argv;
#else
#pragma todo("the command line off windows and linux (main's argv)")
    return NULL;
#endif
}

bool PlatGetProcessMemory(uint64_t* committed, uint64_t* resident)
{
#if defined(_WIN32)
    PROCESS_MEMORY_COUNTERS counters;
    memset(&counters, 0, sizeof(counters));
    if (!GetProcessMemoryInfo(GetCurrentProcess(), &counters, sizeof(counters)))
        return false;
    *committed = counters.PagefileUsage;
    *resident = counters.WorkingSetSize;
    return true;
#elif defined(__linux__)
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
    // deviation: data and stack stand for windows' committed private bytes
    *committed = data * pageSize;
    *resident = pages * pageSize;
    return true;
#else
    (void)committed;
    (void)resident;
    return false;
#endif
}

void PlatRequestQuit()
{
    SDL_Event event;
    SDL_zero(event);
    event.type = SDL_EVENT_QUIT;
    SDL_PushEvent(&event);
}

bool PlatIsReadable(const void* memory, size_t size)
{
    if (size == 0)
        return true;
#if defined(_WIN32)
    return !IsBadReadPtr(memory, size);
#elif defined(__linux__)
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
#else
#pragma todo("readable memory off windows and linux")
    (void)memory;
    return true;
#endif
}
