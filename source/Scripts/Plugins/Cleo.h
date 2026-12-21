#pragma once

// cleo 4's and its plugins' opcodes. pointers are script memory addresses (ScriptMemory.h), native library
// opcodes aren't supported

#include "../script.h"

#include <stddef.h>

class CEntity;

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
// argument is the string's address in the scripts' memory
const char* CleoReadString(CRunningScript* pScript, char* pBuffer = NULL, size_t size = 0);
// a string variable's storage and the bytes up to its array's end, NULL (the argument skipped) if it isn't a variable
char* CleoGetVariable(CRunningScript* pScript, size_t* pSize);
// into a text label variable, cut to its length (8 or 16), or to an address in the scripts' memory
void CleoWriteString(CRunningScript* pScript, const char* pString);
void CleoSkipArgs(CRunningScript* pScript, int32 count);
// a variadic command's rest, to its terminator
void CleoSkipUnusedArgs(CRunningScript* pScript);
void CleoSetCondResult(CRunningScript* pScript, bool bResult);
// the console told once
void CleoNotSupported(CRunningScript* pScript, int32 command);
// 0AD3's format over the script's arguments into pOut (cut to size), -1 if it was cut
int CleoFormat(CRunningScript* pScript, char* pOut, size_t size, const char* pFormat);
// 0A96-0A98's pointer of a ped, vehicle or object, 0 for anything else
uint32 CleoEntityStructAddress(CEntity* pEntity);

// the plugins
void RegisterIniFilesCommands();
void RegisterFileSystemOperationsCommands();
void RegisterIntOperationsCommands();
void RegisterSampFuncsCommands();
// sampfuncs' per frame (timers, keys) and what it keeps of a script and of all
void SampFuncsProcess();
void SampFuncsScriptEnded(CRunningScript* pScript);
void SampFuncsInit();
void SampFuncsShutdown();
// whether a sampfuncs command takes any number of arguments to a terminator
bool SampFuncsIsVariadic(int32 command);
// the plugins' chat commands go in sampfuncs' list, name and params in the server's charset
typedef void (*SampFuncsChatCommandProc)(void* pOwner, const char* pName, const char* pParams);
bool SampFuncsAddChatCommand(const char* pName, void* pOwner, SampFuncsChatCommandProc pProc);
bool SampFuncsRemoveChatCommand(const char* pName, void* pOwner);
void SampFuncsRemoveChatCommands(void* pOwner);
// the plugins' raknet events, before the cleo scripts' hooks: the bitstream's a sampfuncs handle while it runs. False
// drops it
struct tRakHookData;
namespace RakNet
{
class BitStream;
}
typedef bool (*SampFuncsRakHookProc)(int type, tRakHookData* pData, uint32 bitStreamHandle);
void SampFuncsSetPluginRakHook(SampFuncsRakHookProc pProc);
RakNet::BitStream* SampFuncsGetBitStream(uint32 handle);
