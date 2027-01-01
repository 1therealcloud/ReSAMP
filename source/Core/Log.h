#pragma once

typedef void (*LogListener)(const char* line, char mark);            // mark is GetMark's, a message's further lines without one have the last's

// the game's log. a line starts with its kind's mark, the console's window colours it by that:
// "* " information, "~ " a warning (the game goes on without something or with something else), "! " an error
class CLog
{
public:
    static void Open(const char* path);
    static void Close();
    static void SetListener(LogListener listener);            // gets every line, whether the file is open or not

    static void SetDebug(bool bDebug);            // the console's dbg_overlay: lines only a developer needs are printed
    static bool IsDebug();

    static void Print(const char* format, ...);            // utf-8 with sa-mp's {RRGGBB} colours, from any thread
    static char GetMark(const char* line);                 // the '*', '~' or '!' it starts with, 0 without
};
