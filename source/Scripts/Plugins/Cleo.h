#pragma once

// cleo 4's opcodes (0A8C-0AEF) and its plugins' (IniFiles, FileSystemOperations, IntOperations), dispatched past sa's
// own commands. Memory, pointers, native libraries and calls into them have no 64-bit form: their commands read
// their arguments and say once that they aren't supported

#include "../script.h"

#include <stddef.h>

#define CLEO_FIRST_COMMAND 0x0A8C
// cleo's MAX_STR_LEN, a string argument's longest
#define CLEO_MAX_STRING 255

// what ProcessOneCommand returns: 0 goes on with the next command, 1 waits for the next frame
typedef int8 (*CleoCommandHandler)(CRunningScript* pScript);

void CleoInit();
// closes what the scripts left open
void CleoShutdown();
// a script ends: its cleo_call frames go
void CleoScriptEnded(CRunningScript* pScript);
void CleoRegisterCommand(uint16 command, CleoCommandHandler handler);
// -1 if no handler takes it
int8 CleoProcessCommand(CRunningScript* pScript, int32 command);

// arguments, as cleo's plugin sdk reads them
uint8 CleoGetArgType(CRunningScript* pScript);
int32 CleoReadInt(CRunningScript* pScript);
float CleoReadFloat(CRunningScript* pScript);
void CleoWriteInt(CRunningScript* pScript, int32 value);
void CleoWriteFloat(CRunningScript* pScript, float value);
// a string literal or variable into pBuffer (a static one when NULL), NULL at the end of the arguments. An integer
// argument was a pointer to the string, which reads as empty here (cleo_call's string arguments excepted)
const char* CleoReadString(CRunningScript* pScript, char* pBuffer = NULL, size_t size = 0);
// a string variable's storage and the bytes up to its array's end, NULL (the argument skipped) if it isn't a variable
char* CleoGetVariable(CRunningScript* pScript, size_t* pSize);
// into a text label variable, cut to its length (8 or 16); a pointer argument is skipped
void CleoWriteString(CRunningScript* pScript, const char* pString);
void CleoSkipArgs(CRunningScript* pScript, int32 count);
// a variadic command's rest, to its terminator
void CleoSkipUnusedArgs(CRunningScript* pScript);
void CleoSetCondResult(CRunningScript* pScript, bool bResult);
// the console told once
void CleoNotSupported(CRunningScript* pScript, int32 command);

// the plugins
void RegisterIniFilesCommands();
void RegisterFileSystemOperationsCommands();
void RegisterIntOperationsCommands();
