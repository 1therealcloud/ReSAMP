// the samp natives that need lua: the scripts' chat and console commands, the raknet events
#include "../../GUI/console.h"
#include "../../Network/rakhook.h"
#include "../../Text/charset.h"
#include "../Plugins/Cleo.h"
#include "LuaNatives.h"
#include "LuaScript.h"
#include "MoonLoader.h"

#include <string.h>

#include <string>
#include <vector>

struct SLuaCommand
{
    std::string name; // the chat's lowercase in the server's charset, the console's utf-8
    CLuaScript* pScript;
    int functionRef;
};

static std::vector<SLuaCommand> ms_chatCommands;
static std::vector<SLuaCommand> ms_consoleCommands;

static std::string Lower(const char* text)
{
    std::string lower = text;
    for (char& c : lower)
        c = (char)SDL_tolower((unsigned char)c);
    return lower;
}

static std::string ToUtf8(const char* text)
{
    std::string utf8(strlen(text) * UTF8_MAX_CHAR + 1, '\0');
    utf8.resize(ServerToUtf8(text, &utf8[0], utf8.size()));
    return utf8.c_str();
}

static std::string FromUtf8(const char* text)
{
    std::string server(strlen(text) + 1, '\0');
    Utf8ToServer(text, &server[0], server.size());
    return server.c_str();
}

// the command's function in a lua_thread of its own, so it can wait, with the params
static void RunCommand(const SLuaCommand& command, const char* params)
{
    if (!command.pScript->IsAlive())
        return;
    lua_State* L = command.pScript->GetCallState();
    lua_rawgeti(L, LUA_REGISTRYINDEX, command.functionRef);
    lua_pushstring(L, params);
    command.pScript->CreateThread(L, lua_gettop(L) - 1, 1, false);
    lua_pop(L, 1);
}

static void OnChatCommand(void* pOwner, const char* name, const char* params)
{
    for (const SLuaCommand& command : ms_chatCommands)
    {
        if (command.pScript == pOwner && command.name == name)
        {
            RunCommand(command, params);
            return;
        }
    }
}

static void OnConsoleCommand(const char* name, const char* params)
{
    for (const SLuaCommand& command : ms_consoleCommands)
    {
        if (command.name == name)
        {
            RunCommand(command, FromUtf8(params).c_str());
            return;
        }
    }
}

static int Register(lua_State* L, std::vector<SLuaCommand>& commands, const std::string& name, bool bChat)
{
    luaL_checktype(L, 2, LUA_TFUNCTION);
    CLuaScript* pScript = CLuaScript::FromState(L);
    bool bResult = pScript && !name.empty();
    if (bResult)
    {
        if (bChat)
            bResult = SampFuncsAddChatCommand(name.c_str(), pScript, OnChatCommand);
        else if ((bResult = name.find(' ') == std::string::npos && !CConsole::HasCommand(name.c_str())))
            CConsole::AddNamedCommand(name.c_str(), "", OnConsoleCommand);
    }
    if (bResult)
    {
        lua_pushvalue(L, 2);
        commands.push_back({name, pScript, luaL_ref(L, LUA_REGISTRYINDEX)});
    }
    lua_pushboolean(L, bResult);
    return 1;
}

static int Unregister(lua_State* L, std::vector<SLuaCommand>& commands, const std::string& name, bool bChat)
{
    CLuaScript* pScript = CLuaScript::FromState(L);
    for (size_t i = 0; i < commands.size(); i++)
    {
        if (commands[i].pScript == pScript && commands[i].name == name)
        {
            if (bChat)
                SampFuncsRemoveChatCommand(name.c_str(), pScript);
            else
                CConsole::RemoveCommand(name.c_str());
            luaL_unref(L, LUA_REGISTRYINDEX, commands[i].functionRef);
            commands.erase(commands.begin() + i);
            lua_pushboolean(L, true);
            return 1;
        }
    }
    lua_pushboolean(L, false);
    return 1;
}

static int sampRegisterChatCommand(lua_State* L)
{
    return Register(L, ms_chatCommands, Lower(luaL_checkstring(L, 1)), true);
}

static int sampUnregisterChatCommand(lua_State* L)
{
    return Unregister(L, ms_chatCommands, Lower(luaL_checkstring(L, 1)), true);
}

static int sampfuncsRegisterConsoleCommand(lua_State* L)
{
    return Register(L, ms_consoleCommands, ToUtf8(luaL_checkstring(L, 1)), false);
}

static int sampfuncsUnregisterConsoleCommand(lua_State* L)
{
    return Unregister(L, ms_consoleCommands, ToUtf8(luaL_checkstring(L, 1)), false);
}

// samp.events passes its ffi buffers: an address in the scripts' memory, else the process'
static int raknetBitStreamReadBuffer(lua_State* L)
{
    RakNet::BitStream* pBitStream = SampFuncsGetBitStream((uint32)luaL_checknumber(L, 1));
    int size = (int)luaL_checkinteger(L, 3);
    uint8* pBuffer = size > 0 ? MemoryPointer(L, 2, size, true) : nullptr;
    bool bResult = pBitStream && pBuffer && pBitStream->Read((char*)pBuffer, size);
    lua_pushboolean(L, bResult);
    return 1;
}

static int raknetBitStreamWriteBuffer(lua_State* L)
{
    RakNet::BitStream* pBitStream = SampFuncsGetBitStream((uint32)luaL_checknumber(L, 1));
    int size = (int)luaL_checkinteger(L, 3);
    uint8* pBuffer = size > 0 ? MemoryPointer(L, 2, size, false) : nullptr;
    bool bResult = pBitStream && pBuffer;
    if (bResult)
        pBitStream->Write((const char*)pBuffer, size);
    lua_pushboolean(L, bResult);
    return 1;
}

// samp.events casts it with ffi: the data itself, not a mapping in the scripts' memory
static int raknetBitStreamGetDataPtr(lua_State* L)
{
    RakNet::BitStream* pBitStream = SampFuncsGetBitStream((uint32)luaL_checknumber(L, 1));
    lua_pushnumber(L, pBitStream ? (lua_Number)(uintptr_t)pBitStream->GetData() : 0);
    return 1;
}

// ---- the raknet events ----

struct SRakEvent
{
    int type;
    tRakHookData* pData;
    uint32 handle;
};

static int PushRakEventArgs(lua_State* L, void* user)
{
    SRakEvent* pEvent = (SRakEvent*)user;
    // each handler reads it from the start
    if (RakNet::BitStream* pBitStream = SampFuncsGetBitStream(pEvent->handle))
        pBitStream->ResetReadPointer();
    lua_pushinteger(L, pEvent->pData->id);
    lua_pushinteger(L, pEvent->handle);
    if (pEvent->type == RAKHOOK_INCOMING_RPC || pEvent->type == RAKHOOK_INCOMING_PACKET)
        return 2;
    lua_pushinteger(L, pEvent->pData->priority);
    lua_pushinteger(L, pEvent->pData->reliability);
    lua_pushinteger(L, pEvent->pData->orderingChannel);
    if (pEvent->type == RAKHOOK_OUTGOING_PACKET)
        return 5;
    lua_pushboolean(L, pEvent->pData->bShiftTimestamp);
    return 6;
}

// false drops it
static bool TakeRakEventResult(lua_State* L, int numResults, void* user)
{
    return numResults < 1 || !lua_isboolean(L, -numResults) || lua_toboolean(L, -numResults);
}

static bool OnRakHook(int type, tRakHookData* pData, uint32 handle)
{
    static const char* const names[NUM_RAKHOOKS] = {"onSendRpc", "onSendPacket", "onReceiveRpc", "onReceivePacket"};
    SRakEvent event = {type, pData, handle};
    return CMoonLoader::DispatchEvent(names[type], PushRakEventArgs, &event, TakeRakEventResult, nullptr);
}

void InitSampNatives()
{
    SampFuncsSetMoonRakHook(OnRakHook);
}

void ShutdownSampNatives()
{
    SampFuncsSetMoonRakHook(nullptr);
}

void RegisterSampNatives(lua_State* L)
{
    static const luaL_Reg natives[] = {
        {"raknetBitStreamReadBuffer", raknetBitStreamReadBuffer},
        {"raknetBitStreamWriteBuffer", raknetBitStreamWriteBuffer},
        {"raknetBitStreamGetDataPtr", raknetBitStreamGetDataPtr},
        {"sampRegisterChatCommand", sampRegisterChatCommand},
        {"sampUnregisterChatCommand", sampUnregisterChatCommand},
        {"sampfuncsRegisterConsoleCommand", sampfuncsRegisterConsoleCommand},
        {"sampfuncsUnregisterConsoleCommand", sampfuncsUnregisterConsoleCommand},
    };
    for (const luaL_Reg& reg : natives)
        lua_register(L, reg.name, reg.func);
}

// its state's closed, the refs went with it
void ReleaseSampNatives(CLuaScript* pScript)
{
    SampFuncsRemoveChatCommands(pScript);
    for (size_t i = 0; i < ms_chatCommands.size();)
    {
        if (ms_chatCommands[i].pScript == pScript)
            ms_chatCommands.erase(ms_chatCommands.begin() + i);
        else
            i++;
    }
    for (size_t i = 0; i < ms_consoleCommands.size();)
    {
        if (ms_consoleCommands[i].pScript == pScript)
        {
            CConsole::RemoveCommand(ms_consoleCommands[i].name.c_str());
            ms_consoleCommands.erase(ms_consoleCommands.begin() + i);
        }
        else
            i++;
    }
}
