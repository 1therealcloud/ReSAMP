#pragma once

// the crash handler: a fault, an unhandled c++ exception, abort, a pure virtual call or a bad crt argument writes the
// report into the log, a "!" line with the cause and the place, and shows a window saying so

// path is the log the report goes to, title the window's
void ExceptionsInstall(const char* path, const char* title);
// the game's window, minimized before an error's window shows
void ExceptionsSetWindow(struct SDL_Window* window);
// minimizes it and lets go of the mouse: a fullscreen one would cover the error's window and hold the cursor
void ExceptionsMinimizeWindow();

// a fatal error found by the code itself, its text in the log and the window, reported as a crash
[[noreturn]] void FatalError(const char* format, ...);
