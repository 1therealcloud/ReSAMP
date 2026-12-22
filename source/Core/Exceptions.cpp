#include "Exceptions.h"

#include "../GUI/console.h"
#include "../app/app.h"
#include "../platform/platform.h"
#include "../skeleton/skeleton.h"

#include <SDL3/SDL.h>

#include <exception>
#include <signal.h>
#include <stdexcept>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static char s_logPath[GAME_MAX_PATH];
// what the code said before it raised the error, empty for a fault
static char s_reason[512];

static void OnCrashReported(const char* cause, const char* location)
{
    // straight to the file: the console's lock may be held by the thread that crashed
    if (FILE* file = fopen(s_logPath, "a"))
    {
        if (s_reason[0])
            fprintf(file, "! the game crashed: %s (%s) at %s\n", s_reason, cause, location);
        else
            fprintf(file, "! the game crashed: %s at %s\n", cause, location);
        fclose(file);
    }

    char message[2048];
    snprintf(message, sizeof(message), "The game crashed.\n\n%s%sCause: %s\nWhere: %s\n\nThe report is at the end of %s", s_reason, s_reason[0] ? "\n" : "", cause,
             location, s_logPath);
    // a fullscreen window would cover the message
    if (gWindow)
        SDL_HideWindow(gWindow);
    ShowMessageBox(RsGlobal.appName, message, MESSAGEBOX_ERROR);
}

void FatalError(const char* format, ...)
{
    // the first one's text stays, a second error on the way out doesn't replace it
    if (!s_reason[0])
    {
        va_list args;
        va_start(args, format);
        vsnprintf(s_reason, sizeof(s_reason), format, args);
        va_end(args);
    }
    RaiseFatalError();
}

static void OnTerminate()
{
    if (std::exception_ptr pending = std::current_exception())
    {
        try
        {
            std::rethrow_exception(pending);
        }
        catch (const std::exception& e)
        {
            FatalError("unhandled c++ exception: %s", e.what());
        }
        catch (...)
        {
            FatalError("unhandled c++ exception");
        }
    }
    FatalError("std::terminate was called");
}

#if defined(PLATFORM_WINDOWS)
static void OnAbort(int)
{
    FatalError("abort was called");
}

static void OnPureCall()
{
    FatalError("pure virtual function call");
}

static void OnInvalidParameter(const wchar_t*, const wchar_t*, const wchar_t*, unsigned int, uintptr_t)
{
    FatalError("invalid argument to a c runtime function");
}
#endif

// "crash [fault|fatal|throw|abort]": tries the handler out
static void CmdCrash(const char* params)
{
    if (params && !strcmp(params, "fatal"))
        FatalError("crash command: a fatal error");
    if (params && !strcmp(params, "throw"))
        throw std::runtime_error("crash command: a thrown exception");
    if (params && !strcmp(params, "abort"))
        abort();
    volatile int* volatile pNull = nullptr;
    *pNull = 0;
}

void ExceptionsInstall(const char* path)
{
    snprintf(s_logPath, sizeof(s_logPath), "%s", path);
    InstallCrashHandler(s_logPath, OnCrashReported);
    std::set_terminate(OnTerminate);
#if defined(PLATFORM_WINDOWS)
    // the crt's own abort message and error reporting give way to the report
    _set_abort_behavior(0, _WRITE_ABORT_MSG | _CALL_REPORTFAULT);
    signal(SIGABRT, OnAbort);
    _set_purecall_handler(OnPureCall);
    _set_invalid_parameter_handler(OnInvalidParameter);
#endif
    CConsole::AddCommand("crash", "crash the game to test the crash handler: crash [fault|fatal|throw|abort]", CmdCrash);
}
