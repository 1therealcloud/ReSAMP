#pragma once

// the console's lines on the start, as x-ray's log: the build, the command line and the game's folders
void LogStartup(int argc, char** argv);
// the log and the crash handler, if the console's variables have them on: once this copy is the one that runs
void StartLog();
// the machine: the cpu, the device the engine started on and the ram
void LogRenderDevice();
