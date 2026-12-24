#include "StartupLog.h"

#include "../Core/Charset.h"
#include "../Core/Console.h"
#include "../Core/CpuInfo.h"
#include "../Core/Exceptions.h"
#include "../Core/FileMgr.h"
#include "../Core/Log.h"
#include "../Core/Platform/platform.h"
#include "../Core/Threading/JobManager.h"
#include "../ModLoader/ModLoader.h"

#include <SDL3/SDL.h>
#include <buildinfo.h>
#include <chrono>
#include <stdexcept>

#include <ctime>
#include <stdlib.h>
#include <string.h>
#include <string>

using Days = std::chrono::duration<int32, std::ratio<86400>>;

// the first build's day, the number counts the days since
const int32 FIRST_BUILD_YEAR = 2006;
const int32 FIRST_BUILD_MONTH = 5;
const int32 FIRST_BUILD_DAY = 9;

const char* const aMonthNames[12] = {"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"};

static std::string GetLogPath()
{
    return std::string(CFileMgr::GetUserDirectory()) + PATH_SEPARATOR_STRING "console.log";
}

static void OnLoggingChanged(CConVarBase&);
static CConVar s_logging("logging", true, "Enable logging", CVAR_SAVE | CVAR_OPTION, OnLoggingChanged);
static CConVar s_exceptionHandler("exception-handler", true, "Use built-in exception handler", CVAR_SAVE | CVAR_OPTION | CVAR_RESTART);

static void OnLoggingChanged(CConVarBase&)
{
    if (s_logging.Get())
        CLog::Open(GetLogPath().c_str(), false);
    else
        CLog::Close();
}

// "crash [fault|fatal|throw|abort]": tries the handler out
static void CmdCrash(const char* params)
{
    if (!strcmp(params, "fatal"))
        FatalError("crash command: a fatal error");
    if (!strcmp(params, "throw"))
        throw std::runtime_error("crash command: a thrown exception");
    if (!strcmp(params, "abort"))
        abort();
    volatile int* volatile pNull = nullptr;
    *pNull = 0;
}

void StartLog()
{
    // the log starts over each time
    if (s_logging.Get())
        CLog::Open(GetLogPath().c_str(), true);
    if (s_exceptionHandler.Get())
    {
        ExceptionsInstall(GetLogPath().c_str(), "GTA: San Andreas");
        CConsole::AddCommand("crash", "crash the game to test the crash handler: crash [fault|fatal|throw|abort]", CmdCrash, true);
    }
}

// the days since the first build's, noon keeps a daylight saving shift off the day
static int32 GetBuildNumber()
{
    std::tm first = {};
    first.tm_year = FIRST_BUILD_YEAR - 1900;
    first.tm_mon = FIRST_BUILD_MONTH - 1;
    first.tm_mday = FIRST_BUILD_DAY;
    first.tm_hour = 12;
    std::tm build = first;
    build.tm_year = BUILD_YEAR - 1900;
    build.tm_mon = BUILD_MONTH - 1;
    build.tm_mday = BUILD_DAY;
    auto days = std::chrono::system_clock::from_time_t(std::mktime(&build)) - std::chrono::system_clock::from_time_t(std::mktime(&first));
    return std::chrono::round<Days>(days).count();
}

void LogStartup(int argc, char** argv)
{
#ifdef NDEBUG
    const char* config = "Release";
#else
    const char* config = "Debug";
#endif
#ifdef PLATFORM_WINDOWS
    const char* system = "Windows";
#elif defined(PLATFORM_MACOS)
    const char* system = "macOS";
#elif defined(PLATFORM_ANDROID)
    const char* system = "Android";
#else
    const char* system = "Linux";
#endif
#ifdef RW_VULKAN
    const char* renderer = "Vulkan";
#else
    const char* renderer = "OpenGL";
#endif
    CLog::Print("gta_sa %s build %d, %s %d %d (%s %d-bit, %s)", config, GetBuildNumber(), aMonthNames[BUILD_MONTH - 1], BUILD_DAY, BUILD_YEAR, system, (int)sizeof(void*) * 8,
                renderer);
    CLog::Print("commit[%s] branch[%s]", BUILD_COMMIT, BUILD_BRANCH);

    // the server's password stays out of the log
    std::string commandLine;
    for (int32 i = 1; i < argc; i++)
    {
        if (!commandLine.empty())
            commandLine += ' ';
        bool bHidden = i > 1 && strcmp(argv[i - 1], "-z") == 0;
        commandLine += bHidden ? "***" : argv[i];
    }
    CLog::Print("command line: %s", commandLine.c_str());
    CLog::Print("");

    // the log is utf-8, the paths are in the system's charset
    char path[GAME_MAX_PATH * UTF8_MAX_CHAR + 1];
    SystemToUtf8(CFileMgr::GetRootDirectory(), path, sizeof(path));
    CLog::Print("* game folder: %s", path);
    SystemToUtf8(CFileMgr::GetUserDirectory(), path, sizeof(path));
    CLog::Print("* user files: %s", path);
    if (CModLoader::IsPresent())
    {
        SystemToUtf8(CModLoader::GetRootPath().c_str(), path, sizeof(path));
        CLog::Print("* mod loader: %s, %d mods", path, (int)CModLoader::GetActiveMods().size());
    }
}

void LogRenderDevice()
{
    CLog::Print("");
    CLog::Print("* CPU: %s, %d threads", CCpuInfo::GetName(), CCpuInfo::GetNumThreads());
    CLog::Print("* workers: %d", CJobManager::GetNumThreads() - 1);
    if (*CCpuInfo::GetInstructionSets())
        CLog::Print("* instruction sets: %s", CCpuInfo::GetInstructionSets());
#ifdef RW_VULKAN
    rw::vk::DeviceInfo info;
    rw::vk::getDeviceInfo(&info);
    CLog::Print("* GPU [vendor:%04X]-[device:%04X]: %s", info.vendorId, info.deviceId, info.name);
    // vulkan.h's VK_API_VERSION_ packing, the header isn't in the game's
    CLog::Print("* driver: %s, vulkan %u.%u.%u", info.driver, (info.apiVersion >> 22) & 0x7F, (info.apiVersion >> 12) & 0x3FF, info.apiVersion & 0xFFF);
    CLog::Print("* video memory: %u mb", (uint32)(info.memory / (1024 * 1024)));
#else
    rw::gl3::DeviceInfo info;
    rw::gl3::getDeviceInfo(&info);
    CLog::Print("* GPU: %s (%s)", info.name ? info.name : "unknown", info.vendor ? info.vendor : "unknown");
    CLog::Print("* driver: opengl %s", info.version ? info.version : "unknown");
#endif
    CLog::Print("* RAM: %d mb", SDL_GetSystemRAM());
    CLog::Print("");
}
