#pragma once

// the crash handler: a fault, an unhandled c++ exception, abort, a pure virtual call or a bad crt argument writes the
// report into the log, a "!" line with the cause and the place, and shows a window saying so

// path is the log the report goes to
void ExceptionsInstall(const char* path);

// a fatal error found by the code itself, its text in the log and the window, reported as a crash
[[noreturn]] void FatalError(const char* format, ...);
