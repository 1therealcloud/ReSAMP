#pragma once

#include "_types.h"

#include <string>
#include <vector>

class CIniFile;

// the console without its window (GUI/Windows/ConsoleWindow.h): its lines, commands, macros, and its options in
// console.ini in the user's files
enum eConsoleOption
{
    CONSOLE_LOGGING,          // what it prints goes to console.log too
    CONSOLE_ALTERNATE_KEY,    // 2 + ` opens it, ` alone types
    CONSOLE_MULTIPROCESS,     // more than one copy of the game can run, from the next start
    CONSOLE_CRASH_HANDLER,    // a crash's report goes to console.log and a window shows it
    CONSOLE_WINDOW_MODE,      // windowed, from the start
    CONSOLE_WINDOW_TOPMOST,   // windowed on top of the others
    CONSOLE_WINDOW_NO_BORDER, // windowed without the frame
    CONSOLE_FPS,              // the fps counter in the corner
    CONSOLE_DEBUG,            // the debug overlay: frame times, memory, pools, culling
    NUM_CONSOLE_OPTIONS
};

struct ConsoleOptionInfo
{
    const char* pKey; // console.ini's, sampfuncs' name
    const char* pLabel;
    bool bRestart; // takes effect on the next start
};

enum eConsoleCompletion
{
    COMPLETION_BUILT_IN,
    COMPLETION_COMMAND,
    COMPLETION_MACRO,
};

// what a typed text can become, pText is good until a command's added or removed
struct ConsoleCompletion
{
    const char* pText;
    eConsoleCompletion type;
};

// console.ini's section of the options and the window's place
#define CONSOLE_SECTION "console"

// a command's handler, params is what follows its name and the space
typedef void (*ConsoleCommandProc)(const char* params);
// a line that's no command's, true if it took it
typedef bool (*ConsoleUnknownCommandProc)(const char* line);
// one proc for many commands (sampfuncs' script commands)
typedef void (*ConsoleNamedCommandProc)(const char* name, const char* params);

class CConsole
{
public:
    // console.ini, once the user's files are there
    static void Init();
    // the log and the crash handler, once this copy is the one that runs
    static void Start();
    // the options back to console.ini
    static void Shutdown();

    static CIniFile& GetIni();
    static void SaveIni();

    static const ConsoleOptionInfo& GetOptionInfo(eConsoleOption option);
    static bool GetOption(eConsoleOption option);
    static void SetOption(eConsoleOption option, bool bValue);
    // the window options changed since the last call
    static bool TakeWindowOptionsChanged();

    // the printed lines are numbered from the start, the oldest go with time: adds those from this number on, with their
    // {RRGGBB} tags, and gives the number of the oldest one there is
    static uint64 GetLines(uint64 from, std::vector<std::string>& lines);
    static void Clear();

    // the built in ones are first in cmdlist and can't be removed
    static void AddCommand(const char* name, const char* description, ConsoleCommandProc proc, bool bBuiltIn = false);
    static void AddNamedCommand(const char* name, const char* description, ConsoleNamedCommandProc proc);
    // false for a built in one or none
    static bool RemoveCommand(const char* name);
    static bool HasCommand(const char* name);
    static void SetCommandDescription(const char* name, const char* description);
    static void SetUnknownCommandHandler(ConsoleUnknownCommandProc proc);
    static void FindCompletions(const char* text, std::vector<ConsoleCompletion>& completions);

    static void Execute(const char* text);
    // a line the user typed: std::cin's if a thread waits on it, else executed
    static void Submit(const char* text);
};
