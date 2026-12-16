// the natives over script commands: each runs its command through the interpreter, as the original does
#include "../../platform/platform.h"
#include "../commands.h"
#include "../script.h"
#include "LuaNatives.h"
#include "LuaScript.h"
#include "MoonLoader.h"

#include <memory>
#include <string.h>
#include <unordered_map>
#include <vector>

struct SScriptNative
{
    const char* name;
    uint16 command;
    const char* inputs;
    const char* outputs;
    const char* order;
    bool bCondition;
};

static const SScriptNative s_aNatives[] = {
#include "ScriptNatives.inc"
};

// each lua script's own thread for the commands
static std::unordered_map<int32_t, std::unique_ptr<CRunningScript>> ms_threads;
static std::vector<uint8> ms_code;

static CRunningScript* GetThread(CLuaScript* pScript)
{
    auto& thread = ms_threads[pScript->m_id];
    if (!thread)
    {
        thread = std::make_unique<CRunningScript>();
        thread->Init();
        strncpy(thread->ScriptName, pScript->m_name.c_str(), sizeof(thread->ScriptName) - 1);
    }
    return thread.get();
}

void ReleaseOpcodeThread(CLuaScript* pScript)
{
    ms_threads.erase(pScript->m_id);
}

static void Write(const void* data, size_t size)
{
    ms_code.insert(ms_code.end(), (const uint8*)data, (const uint8*)data + size);
}

static void Write8(uint8 value)
{
    ms_code.push_back(value);
}

static void Write16(uint16 value)
{
    Write(&value, 2);
}

static void Write32(uint32 value)
{
    Write(&value, 4);
}

// past 2^31 too: colours come as 0xAARRGGBB
static int32 ToInt(lua_State* L, int index)
{
    if (lua_isboolean(L, index))
        return lua_toboolean(L, index);
    return (int32)(int64)lua_tonumber(L, index);
}

static void WriteInput(lua_State* L, char type, int index)
{
    switch (type)
    {
        case 'i':
            Write8(ARGLIST_VALUE);
            Write32((uint32)ToInt(L, index));
            break;
        case 'b':
            Write8(ARGLIST_VALUE8);
            Write8(lua_isboolean(L, index) ? lua_toboolean(L, index) : ToInt(L, index) != 0);
            break;
        case 'f':
        {
            float value = (float)lua_tonumber(L, index);
            Write8(ARGLIST_FLOAT);
            Write(&value, 4);
            break;
        }
        case 's':
        {
            char label[SCRIPT_TEXT_LABEL16_LENGTH] = {};
            const char* text = lua_tostring(L, index);
            if (text)
                strncpy(label, text, sizeof(label) - 1);
            bool bLong = label[SCRIPT_TEXT_LABEL_LENGTH - 1] != '\0';
            Write8(bLong ? ARGLIST_TEXT_LABEL16 : ARGLIST_TEXT_LABEL);
            Write(label, bLong ? SCRIPT_TEXT_LABEL16_LENGTH : SCRIPT_TEXT_LABEL_LENGTH);
            break;
        }
        case 'S':
        {
            size_t length = 0;
            const char* text = lua_tolstring(L, index, &length);
            if (!text)
                text = "";
            if (length > 255)
                length = 255;
            Write8(ARGLIST_LONG_TEXT_LABEL);
            Write8((uint8)length);
            Write(text, length);
            break;
        }
        case 'G':
            Write8(ARGLIST_GLOBAL);
            Write16((uint16)ToInt(L, index));
            break;
    }
}

static void RunCommand(void* pThread)
{
    ((CRunningScript*)pThread)->ProcessOneCommand();
}

static int CallNative(lua_State* L)
{
    const SScriptNative* pNative = (const SScriptNative*)lua_touserdata(L, lua_upvalueindex(1));
    CLuaScript* pScript = CLuaScript::FromState(L);
    if (!pScript)
        return 0;
    CRunningScript* pThread = GetThread(pScript);

    ms_code.clear();
    Write16(pNative->command);
    for (int i = 0; pNative->inputs[i]; i++)
        WriteInput(L, pNative->inputs[i], pNative->order[0] ? pNative->order[i] - '0' : i + 1);
    // the outputs into the thread's locals, a text label takes two
    int local = 0;
    for (int i = 0; pNative->outputs[i]; i++)
    {
        Write8(pNative->outputs[i] == 's' ? ARGLIST_LOCAL_TEXT_LABEL_VARIABLE : ARGLIST_LOCAL);
        Write16((uint16)local);
        local += pNative->outputs[i] == 's' ? 2 : 1;
    }
    if (pNative->command == COMMAND_START_NEW_STREAMED_SCRIPT)
        Write8(ARGLIST_END);
    // should it jump on or read too far
    Write16(COMMAND_TERMINATE_THIS_SCRIPT);

    pThread->BaseAddressOfThisScript = ms_code.data();
    pThread->PCPointer = ms_code.data();
    pThread->StackDepth = 0;
    pThread->AndOrState = 0;
    pThread->CmpFlag = false;
    pThread->bActive = true;
    bool bOk = RunGuarded(RunCommand, pThread);
    pThread->BaseAddressOfThisScript = NULL;
    pThread->PCPointer = NULL;
    if (!bOk)
        return luaL_error(L, "opcode %04X crashed (a bad handle?)", pNative->command);

    int numResults = 0;
    if (pNative->bCondition)
    {
        lua_pushboolean(L, pThread->CmpFlag);
        numResults++;
    }
    local = 0;
    for (int i = 0; pNative->outputs[i]; i++)
    {
        switch (pNative->outputs[i])
        {
            case 'f':
                lua_pushnumber(L, *(float*)&pThread->Locals[local++]);
                break;
            case 's':
            {
                char label[SCRIPT_TEXT_LABEL_LENGTH + 1] = {};
                memcpy(label, &pThread->Locals[local], SCRIPT_TEXT_LABEL_LENGTH);
                lua_pushstring(L, label);
                local += 2;
                break;
            }
            default:
                lua_pushinteger(L, pThread->Locals[local++]);
                break;
        }
        numResults++;
    }
    return numResults;
}

void RegisterOpcodeNatives(lua_State* L)
{
    for (const SScriptNative& native : s_aNatives)
    {
        lua_pushlightuserdata(L, (void*)&native);
        lua_pushcclosure(L, CallNative, 1);
        lua_setglobal(L, native.name);
    }
}
