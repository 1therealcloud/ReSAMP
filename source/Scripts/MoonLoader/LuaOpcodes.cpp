// the natives over script commands: each runs its command through the interpreter, as the original does
#include "../../platform/platform.h"
#include "../commands.h"
#include "../ScriptMemory.h"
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
    const char* slots;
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

// the copies and buffers a call hands out by address, freed after it
static std::vector<uint32> ms_allocations;

static uint32 Allocate(size_t size)
{
    uint32 address = ScriptMemoryAllocate(size);
    if (address)
        ms_allocations.push_back(address);
    return address;
}

static uint32 CopyString(const char* text, size_t length)
{
    uint32 address = Allocate(length + 1);
    if (uint8* p = ScriptMemoryGet(address, length + 1, NULL, true))
        memcpy(p, text, length);
    return address;
}

static void WriteValue(uint32 value)
{
    Write8(ARGLIST_VALUE);
    Write32(value);
}

static void WriteInput(lua_State* L, char type, int index)
{
    switch (type)
    {
        case 'i':
            WriteValue((uint32)ToInt(L, index));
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
        case 'p':
        {
            size_t length = 0;
            const char* text = lua_tolstring(L, index, &length);
            if (!text)
                text = "";
            // longer ones by address, as the original passes its pointer
            if (type == 'S' && length <= 255)
            {
                Write8(ARGLIST_LONG_TEXT_LABEL);
                Write8((uint8)length);
                Write(text, length);
            }
            else
                WriteValue(CopyString(text, length));
            break;
        }
        case 'g':
            Write8(ARGLIST_GLOBAL);
            Write16((uint16)ToInt(L, index));
            break;
    }
}

// a value of any type: whole numbers as ints, the rest as floats
static void WriteAny(lua_State* L, int index)
{
    switch (lua_type(L, index))
    {
        case LUA_TNUMBER:
        {
            lua_Number value = lua_tonumber(L, index);
            WriteInput(L, value == (lua_Number)(int64)value ? 'i' : 'f', index);
            break;
        }
        case LUA_TBOOLEAN:
            WriteInput(L, 'b', index);
            break;
        case LUA_TSTRING:
            WriteInput(L, 'S', index);
            break;
        default:
            WriteValue(0);
            break;
    }
}

static void RunCommand(void* pThread)
{
    ((CRunningScript*)pThread)->ProcessOneCommand();
}

// a string in the scripts' memory, "" if nothing's there
static void PushString(lua_State* L, uint32 address)
{
    size_t available = 0;
    const char* p = (const char*)ScriptMemoryGet(address, 1, &available);
    lua_pushlstring(L, p ? p : "", p ? strnlen(p, available) : 0);
}

static int CallNative(lua_State* L)
{
    const SScriptNative* pNative = (const SScriptNative*)lua_touserdata(L, lua_upvalueindex(1));
    CLuaScript* pScript = CLuaScript::FromState(L);
    if (!pScript)
        return 0;
    CRunningScript* pThread = GetThread(pScript);
    const char* slots = pNative->slots;

    ms_code.clear();
    ms_allocations.clear();
    Write16(pNative->command);
    // the lua arguments go to the inputs in order, the outputs to the thread's locals (a text label takes two)
    uint32 aBuffers[8] = {};
    int numBuffers = 0;
    int input = 0;
    int local = 0;
    for (int i = 0; slots[i]; i++)
    {
        switch (slots[i])
        {
            case 'i':
            case 'b':
            case 'f':
            case 's':
            case 'S':
            case 'p':
            case 'g':
            {
                int index = pNative->order[0] ? pNative->order[input] - '0' : input + 1;
                input++;
                WriteInput(L, slots[i], index);
                break;
            }
            case 'a':
            case 't':
            {
                int index = pNative->order[0] ? pNative->order[input] - '0' : input + 1;
                input++;
                if (slots[i] == 'a')
                {
                    WriteAny(L, index);
                    break;
                }
                // a table's values as the new thread's locals
                if (lua_istable(L, index))
                {
                    lua_pushnil(L);
                    while (lua_next(L, index))
                    {
                        WriteAny(L, lua_gettop(L));
                        lua_pop(L, 1);
                    }
                }
                Write8(ARGLIST_END);
                break;
            }
            case 'l':
                WriteValue((uint32)lua_objlen(L, input));
                break;
            case '0':
            case '1':
            case '2':
            case '3':
            case '4':
            case '5':
            case '6':
            case '7':
            case '8':
            case '9':
                WriteValue((uint32)(slots[i] - '0'));
                break;
            case 'm':
                WriteValue(UINT32_MAX);
                break;
            case 'e':
                Write8(ARGLIST_END);
                break;
            case 'z':
            {
                // a size after it is the buffer's
                size_t size = 4096;
                if (slots[i + 1] == 'i')
                    size = SDL_max(size, (size_t)SDL_max(ToInt(L, input + 1), 0) + 1);
                aBuffers[numBuffers] = Allocate(size);
                WriteValue(aBuffers[numBuffers++]);
                break;
            }
            case 'L':
                Write8(ARGLIST_LOCAL_TEXT_LABEL_VARIABLE);
                Write16((uint16)local);
                local += 2;
                break;
            default:
                Write8(ARGLIST_LOCAL);
                Write16((uint16)local++);
                break;
        }
    }
    if (pNative->command == COMMAND_START_NEW_STREAMED_SCRIPT)
        Write8(ARGLIST_END);
    // should it jump on or read too far
    Write16(COMMAND_TERMINATE_THIS_SCRIPT);

    memset(pThread->Locals, 0, sizeof(pThread->Locals));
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
    {
        for (uint32 address : ms_allocations)
            ScriptMemoryFree(address);
        return luaL_error(L, "opcode %04X crashed (a bad handle?)", pNative->command);
    }

    int numResults = 0;
    if (pNative->bCondition)
    {
        lua_pushboolean(L, pThread->CmpFlag);
        numResults++;
    }
    numBuffers = 0;
    local = 0;
    for (int i = 0; slots[i]; i++)
    {
        switch (slots[i])
        {
            case 'I':
                lua_pushinteger(L, pThread->Locals[local++]);
                break;
            case 'U':
                lua_pushnumber(L, (uint32)pThread->Locals[local++]);
                break;
            case 'F':
                lua_pushnumber(L, *(float*)&pThread->Locals[local++]);
                break;
            case 'B':
                lua_pushboolean(L, pThread->Locals[local++] != 0);
                break;
            case 'Z':
                PushString(L, (uint32)pThread->Locals[local++]);
                break;
            case 'z':
                PushString(L, aBuffers[numBuffers++]);
                break;
            case 'L':
            {
                char label[SCRIPT_TEXT_LABEL_LENGTH + 1] = {};
                memcpy(label, &pThread->Locals[local], SCRIPT_TEXT_LABEL_LENGTH);
                lua_pushstring(L, label);
                local += 2;
                break;
            }
            default:
                continue;
        }
        numResults++;
    }
    for (uint32 address : ms_allocations)
        ScriptMemoryFree(address);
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
