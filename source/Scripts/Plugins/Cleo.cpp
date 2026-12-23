// cleo 4's opcodes, from its CCustomOpcodeSystem. handles are table ids, not pointers
#include "Cleo.h"

#include "../../Audio/ScriptAudioStream.h"
#include "../../Core/FileMgr.h"
#include "../../FrontEnd/Frontend.h"
#include "../../FrontEnd/Hud.h"
#include "../../FrontEnd/Messages.h"
#include "../../FrontEnd/Radar.h"
#include "../../FrontEnd/Text.h"
#include "../../GUI/console.h"
#include "../../ModelInfo/ModelInfo.h"
#include "../../ModelInfo/VehicleModelInfo.h"
#include "../../Objects/Object.h"
#include "../../Peds/Ped.h"
#include "../../Peds/PedIntelligence.h"
#include "../../Peds/PlayerPed.h"
#include "../../Peds/player.h"
#include "../../Vehicles/Vehicle.h"
#include "../../World/Pools.h"
#include "../../World/World.h"
#include "../../app/keyboard.h"
#include "../../platform/platform.h"
#include "../CustomScript.h"
#include "../ScriptMemory.h"
#include "../commands.h"

#include <SDL3/SDL_stdinc.h>
#include <stdint.h>
#include <unordered_map>

#include <ctype.h>
#include <math.h>
#include <memory>
#include <stdio.h>
#include <string.h>
#include <string>
#include <vector>

#define NUM_CLEO_COMMANDS (0x8000 - CLEO_FIRST_COMMAND)
// sscanf's and fscanf's variables, cleo's limit
#define MAX_SCAN_ARGS 35
#define CLEO_CALL_ARGS 32
#define NUM_BIG_MESSAGE_STYLES 7
// 0A96-0A98's pointers, past the scripts' memory: only 0AEA-0AEC take them back
#define PED_STRUCT_BASE 0x7F100000
#define VEHICLE_STRUCT_BASE 0x7F200000
#define OBJECT_STRUCT_BASE 0x7F300000
#define ENTITY_STRUCT_RANGE 0x00100000

static CleoCommandHandler s_aHandlers[NUM_CLEO_COMMANDS];

// handles

static std::unordered_map<int32, FILE*> s_Files;
static int32 s_nNextFile = 1;

struct tFileSearch
{
    Directory* pDirectory;
    std::string mask;
};
static std::unordered_map<int32, tFileSearch> s_Searches;
static int32 s_nNextSearch = 1;

// cleo_call's frames, per script
struct tScmFunction
{
    uint8* pReturn;
    int32 aSavedLocals[CLEO_CALL_ARGS];
    bool bSavedCmpFlag;
    uint16 SavedAndOrState;
    bool bSavedNot;
    // the literal strings passed, and what was mapped for the arguments
    std::vector<std::unique_ptr<std::string>> strings;
    std::vector<uint32> mapped;
};
static std::unordered_map<CRunningScript*, std::vector<std::unique_ptr<tScmFunction>>> s_ScmFunctions;

static int32 NextHandle(int32& next)
{
    int32 handle = next++;
    if (next <= 0)
        next = 1;
    return handle;
}

static FILE* GetFile(int32 handle)
{
    auto it = s_Files.find(handle);
    return it != s_Files.end() ? it->second : NULL;
}

static int32* GetLocals(CRunningScript* pScript)
{
    return pScript->ThisMustBeTheOnlyMissionRunning ? CTheScripts::LocalVariablesForCurrentMission : pScript->Locals;
}

// arguments

static bool IsVariableType(uint8 type)
{
    switch (type)
    {
        case ARGLIST_GLOBAL:
        case ARGLIST_LOCAL:
        case ARGLIST_GLOBAL_ARRAY:
        case ARGLIST_LOCAL_ARRAY:
        case ARGLIST_GLOBAL_TEXT_LABEL_VARIABLE:
        case ARGLIST_LOCAL_TEXT_LABEL_VARIABLE:
        case ARGLIST_GLOBAL_TEXT_LABEL_ARRAY:
        case ARGLIST_LOCAL_TEXT_LABEL_ARRAY:
        case ARGLIST_GLOBAL_TEXT_LABEL16_VARIABLE:
        case ARGLIST_LOCAL_TEXT_LABEL16_VARIABLE:
        case ARGLIST_GLOBAL_TEXT_LABEL16_ARRAY:
        case ARGLIST_LOCAL_TEXT_LABEL16_ARRAY:
            return true;
    }
    return false;
}

// cleo's test for a number (a pointer, where a string goes)
static bool IsNumberType(uint8 type)
{
    return type >= ARGLIST_VALUE && type <= ARGLIST_LOCAL_ARRAY;
}

static bool IsTextLabelVariableType(uint8 type)
{
    return type >= ARGLIST_GLOBAL_TEXT_LABEL_VARIABLE && type <= ARGLIST_LOCAL_TEXT_LABEL_ARRAY;
}

static bool IsTextLabel16VariableType(uint8 type)
{
    return type >= ARGLIST_GLOBAL_TEXT_LABEL16_VARIABLE && type <= ARGLIST_LOCAL_TEXT_LABEL16_ARRAY;
}

uint8 CleoGetArgType(CRunningScript* pScript)
{
    return *pScript->PCPointer;
}

int32 CleoReadInt(CRunningScript* pScript)
{
    pScript->CollectParameters(1);
    return ScriptParams[0];
}

float CleoReadFloat(CRunningScript* pScript)
{
    pScript->CollectParameters(1);
    return *(float*)&ScriptParams[0];
}

void CleoWriteInt(CRunningScript* pScript, int32 value)
{
    ScriptParams[0] = value;
    pScript->StoreParameters(1);
}

void CleoWriteFloat(CRunningScript* pScript, float value)
{
    *(float*)&ScriptParams[0] = value;
    pScript->StoreParameters(1);
}

void CleoSetCondResult(CRunningScript* pScript, bool bResult)
{
    pScript->UpdateCompareFlag(bResult);
}

void CleoNotSupported(CRunningScript* pScript, int32 command)
{
    pScript->CommandNotSupported(command);
}

void CleoSkipArgs(CRunningScript* pScript, int32 count)
{
    char buffer[CLEO_MAX_STRING + 1];
    while (count-- > 0)
    {
        uint8 type = CleoGetArgType(pScript);
        if (type == ARGLIST_END)
            return;
        if (IsNumberType(type))
            pScript->CollectParameters(1);
        else
            pScript->ReadTextLabelFromScript(buffer, CLEO_MAX_STRING);
    }
}

void CleoSkipUnusedArgs(CRunningScript* pScript)
{
    while (CleoGetArgType(pScript) != ARGLIST_END)
        CleoSkipArgs(pScript, 1);
    pScript->PCPointer++;
}

char* CleoGetVariable(CRunningScript* pScript, size_t* pSize)
{
    if (!IsVariableType(CleoGetArgType(pScript)))
    {
        CleoSkipArgs(pScript, 1);
        if (pSize)
            *pSize = 0;
        return NULL;
    }
    uint8* pVariable = (uint8*)pScript->GetPointerToScriptVariable(0);
    // what the variable's array (the globals, the locals) has from it on
    uint8* pEnd;
    if (pVariable >= CTheScripts::ScriptSpace && pVariable < CTheScripts::ScriptSpace + SIZE_SCRIPT_SPACE)
        pEnd = CTheScripts::ScriptSpace + SIZE_SCRIPT_SPACE;
    else if (pVariable >= (uint8*)CTheScripts::LocalVariablesForCurrentMission && pVariable < (uint8*)(CTheScripts::LocalVariablesForCurrentMission + NUM_MISSION_LOCAL_VARIABLES))
        pEnd = (uint8*)(CTheScripts::LocalVariablesForCurrentMission + NUM_MISSION_LOCAL_VARIABLES);
    else
        pEnd = (uint8*)(pScript->Locals + NUM_LOCAL_VARIABLES);
    if (pSize)
        *pSize = pEnd > pVariable ? pEnd - pVariable : 0;
    return (char*)pVariable;
}

const char* CleoReadString(CRunningScript* pScript, char* pBuffer, size_t size)
{
    static char s_aBuffers[4][CLEO_MAX_STRING + 1];
    static int s_nBuffer;
    if (!pBuffer)
    {
        pBuffer = s_aBuffers[s_nBuffer];
        s_nBuffer = (s_nBuffer + 1) % 4;
        size = sizeof(s_aBuffers[0]);
    }
    if (size == 0)
        return NULL;
    memset(pBuffer, 0, size);

    uint8 type = CleoGetArgType(pScript);
    if (type == ARGLIST_END)
        return NULL;
    if (IsNumberType(type))
    {
        // the string's address
        ScriptMemoryReadString((uint32)CleoReadInt(pScript), pBuffer, size);
        return pBuffer;
    }
    if (type == ARGLIST_LONG_TEXT_LABEL)
    {
        // ReadTextLabelFromScript doesn't stop at the buffer's end
        pScript->PCPointer++;
        uint8 length = *pScript->PCPointer++;
        memcpy(pBuffer, pScript->PCPointer, SDL_min((size_t)length, size - 1));
        pScript->PCPointer += length;
        return pBuffer;
    }
    // a text label reads its 8 or 16 characters whatever the size, so it goes through a buffer that takes them
    char label[CLEO_MAX_STRING + 1] = {};
    pScript->ReadTextLabelFromScript(label, CLEO_MAX_STRING);
    SDL_strlcpy(pBuffer, label, size);
    return pBuffer;
}

void CleoWriteString(CRunningScript* pScript, const char* pString)
{
    uint8 type = CleoGetArgType(pScript);
    size_t length;
    if (IsTextLabelVariableType(type))
        length = SCRIPT_TEXT_LABEL_LENGTH;
    else if (IsTextLabel16VariableType(type))
        length = SCRIPT_TEXT_LABEL16_LENGTH;
    else if (IsNumberType(type))
    {
        size_t available;
        if (char* pDest = (char*)ScriptMemoryGet((uint32)CleoReadInt(pScript), 1, &available, true))
            SDL_strlcpy(pDest, pString, available);
        return;
    }
    else
    {
        CleoSkipArgs(pScript, 1);
        return;
    }
    char* pVariable = CleoGetVariable(pScript, NULL);
    memset(pVariable, 0, length);
    strncpy(pVariable, pString, length - 1);
}

// a destination for a whole string: a variable (up to its array's end) or an address; NULL if neither
static char* GetStringDestination(CRunningScript* pScript, size_t* pSize)
{
    // a number (or a number variable) is the string's address
    if (IsNumberType(CleoGetArgType(pScript)))
        return (char*)ScriptMemoryGet((uint32)CleoReadInt(pScript), 1, pSize, true);
    return CleoGetVariable(pScript, pSize);
}

// sprintf over the script's arguments, cleo's format()
static int Format(CRunningScript* pScript, char* pOut, size_t size, const char* pFormat)
{
    size_t written = 0;
    const char* iter = pFormat;
    char buffer[CLEO_MAX_STRING + 64];
    char spec[64];

    if (size == 0)
        return -1;
    while (*iter)
    {
        while (*iter && *iter != '%')
        {
            if (written + 1 >= size)
                return -1;
            pOut[written++] = *iter++;
        }
        if (*iter != '%')
            break;
        if (iter[1] == '%')
        {
            if (written + 1 >= size)
                return -1;
            pOut[written++] = '%';
            iter += 2;
            continue;
        }

        // flags and width
        char* pSpec = spec;
        char* pSpecEnd = spec + sizeof(spec) - 16;
        *pSpec++ = *iter++;
        while (*iter == '0' || *iter == '+' || *iter == '-' || *iter == ' ' || *iter == '*' || *iter == '#')
        {
            if (*iter == '*')
                pSpec += snprintf(pSpec, pSpecEnd - pSpec, "%d", CleoReadInt(pScript));
            else if (pSpec < pSpecEnd)
                *pSpec++ = *iter;
            iter++;
        }
        while (isdigit((uint8)*iter))
        {
            if (pSpec < pSpecEnd)
                *pSpec++ = *iter;
            iter++;
        }
        // precision
        if (*iter == '.')
        {
            *pSpec++ = *iter++;
            if (*iter == '*')
            {
                pSpec += snprintf(pSpec, pSpecEnd - pSpec, "%d", CleoReadInt(pScript));
                iter++;
            }
            else
            {
                while (isdigit((uint8)*iter))
                {
                    if (pSpec < pSpecEnd)
                        *pSpec++ = *iter;
                    iter++;
                }
            }
        }
        // the arguments are 32-bit whatever the size says, so it's dropped
        if (*iter == 'h' || *iter == 'l')
            iter++;
        if (*iter == '\0')
            break;

        const char* pText = buffer;
        switch (*iter)
        {
            case 's':
            {
                const char* pString = CleoReadString(pScript);
                pText = pString ? pString : "(null)";
                break;
            }
            case 'c':
                buffer[0] = (char)CleoReadInt(pScript);
                buffer[1] = '\0';
                break;
            case 'p':
            case 'P':
                snprintf(buffer, sizeof(buffer), "%08X", (uint32)CleoReadInt(pScript));
                break;
            case 'a':
            case 'A':
            case 'e':
            case 'E':
            case 'f':
            case 'F':
            case 'g':
            case 'G':
                *pSpec++ = *iter;
                *pSpec = '\0';
                snprintf(buffer, sizeof(buffer), spec, (double)CleoReadFloat(pScript));
                break;
            default:
                *pSpec++ = *iter;
                *pSpec = '\0';
                snprintf(buffer, sizeof(buffer), spec, CleoReadInt(pScript));
                break;
        }
        iter++;
        while (*pText)
        {
            if (written + 1 >= size)
                return -1;
            pOut[written++] = *pText++;
        }
    }
    pOut[written] = '\0';
    return (int)written;
}

static void FormatOrTruncate(CRunningScript* pScript, char* pOut, size_t size, const char* pFormat)
{
    if (Format(pScript, pOut, size, pFormat) < 0)
        pOut[size - 1] = '\0';
}

int CleoFormat(CRunningScript* pScript, char* pOut, size_t size, const char* pFormat)
{
    int written = Format(pScript, pOut, size, pFormat);
    if (written < 0)
        pOut[size - 1] = '\0';
    return written;
}

uint32 CleoEntityStructAddress(CEntity* pEntity)
{
    if (!pEntity)
        return 0;
    int32 handle = -1;
    uint32 base = 0;
    if (pEntity->GetIsTypePed())
    {
        handle = CPools::GetPedPool().GetIndex((CPed*)pEntity);
        base = PED_STRUCT_BASE;
    }
    else if (pEntity->GetIsTypeVehicle())
    {
        handle = CPools::GetVehiclePool().GetIndex((CVehicle*)pEntity);
        base = VEHICLE_STRUCT_BASE;
    }
    else if (pEntity->GetIsTypeObject())
    {
        handle = CPools::GetObjectPool().GetIndex((CObject*)pEntity);
        base = OBJECT_STRUCT_BASE;
    }
    return handle >= 0 && handle < ENTITY_STRUCT_RANGE ? base + handle : 0;
}

static void ThreadJump(CRunningScript* pScript, int32 offset)
{
    pScript->UpdatePC(offset);
}

static bool FileExists(const char* pPath)
{
    char resolved[MAX_RESOLVED_PATH];
    return GetPathType(CCustomScripts::ResolvePath(pPath, resolved, sizeof(resolved))) == PATH_FILE;
}

// '*' and '?', case-insensitive as windows' find
static bool MatchMask(const char* pMask, const char* pName)
{
    if (*pMask == '\0')
        return *pName == '\0';
    if (*pMask == '*')
        return MatchMask(pMask + 1, pName) || (*pName && MatchMask(pMask, pName + 1));
    if (*pName == '\0')
        return false;
    if (*pMask != '?' && tolower((uint8)*pMask) != tolower((uint8)*pName))
        return false;
    return MatchMask(pMask + 1, pName + 1);
}

static bool NextSearchMatch(tFileSearch& search, DirectoryEntry& entry)
{
    while (ReadDirectory(search.pDirectory, &entry))
    {
        if (MatchMask(search.mask.c_str(), entry.name))
            return true;
    }
    return false;
}

// the found file's name into the variable, at most a text label's (cleo's find_first_file)
static void StoreFoundName(CRunningScript* pScript, const char* pName)
{
    CleoWriteString(pScript, pName);
}

static CPed* GetPed(int32 handle)
{
    return CPools::GetPedPool().GetAt(handle);
}

static CVehicle* GetVehicle(int32 handle)
{
    return CPools::GetVehiclePool().GetAt(handle);
}

static CObject* GetObject(int32 handle)
{
    return CPools::GetObjectPool().GetAt(handle);
}

// the messages keep the pointer, cleo copied the texts
static char s_aBigMessages[NUM_BIG_MESSAGE_STYLES][CLEO_MAX_STRING + 1];
static char s_szMessage[CLEO_MAX_STRING + 1];
static char s_szMessageNow[CLEO_MAX_STRING + 1];
static char s_szHelp[CLEO_MAX_STRING + 1];

static void PrintHelp(const char* pText)
{
    SDL_strlcpy(s_szHelp, pText, sizeof(s_szHelp));
    CHud::SetHelpMessage(s_szHelp, false, false);
}

static void PrintBig(const char* pText, int32 time, int32 style)
{
    if (style < 1 || style > NUM_BIG_MESSAGE_STYLES)
        return;
    SDL_strlcpy(s_aBigMessages[style - 1], pText, sizeof(s_aBigMessages[0]));
    CMessages::AddBigMessage(s_aBigMessages[style - 1], time, style - 1);
}

static void Print(const char* pText, int32 time)
{
    SDL_strlcpy(s_szMessage, pText, sizeof(s_szMessage));
    CMessages::AddMessage(s_szMessage, time, 0);
}

static void PrintNow(const char* pText, int32 time)
{
    SDL_strlcpy(s_szMessageNow, pText, sizeof(s_szMessageNow));
    CMessages::AddMessageJumpQ(s_szMessageNow, time, 0);
}

// commands without a 64-bit form: count arguments read, outputs stored as value

static int8 NotSupported(CRunningScript* pScript, int32 numIn, int32 numOut, int32 value)
{
    CleoNotSupported(pScript, CRunningScript::LastCommand);
    CleoSkipArgs(pScript, numIn);
    for (int32 i = 0; i < numOut; i++)
        CleoWriteInt(pScript, value);
    return 0;
}

// 0A8C=4,write_memory %1d% size %2d% value %3d% virtual_protect %4d%
static int8 CmdWriteMemory(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    ScriptMemoryWrite(ScriptParams[0], ScriptParams[1], ScriptParams[2]);
    return 0;
}

// 0A8D=4,%4d% = read_memory %1d% size %2d% virtual_protect %3d%
static int8 CmdReadMemory(CRunningScript* pScript)
{
    pScript->CollectParameters(3);
    CleoWriteInt(pScript, ScriptMemoryRead(ScriptParams[0], ScriptParams[1]));
    return 0;
}

// 0A8E=3,%3d% = %1d% + %2d% ; int
static int8 CmdIntAdd(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptParams[0] += ScriptParams[1];
    pScript->StoreParameters(1);
    return 0;
}

// 0A8F=3,%3d% = %1d% - %2d% ; int
static int8 CmdIntSub(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptParams[0] -= ScriptParams[1];
    pScript->StoreParameters(1);
    return 0;
}

// 0A90=3,%3d% = %1d% * %2d% ; int
static int8 CmdIntMul(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptParams[0] *= ScriptParams[1];
    pScript->StoreParameters(1);
    return 0;
}

// 0A91=3,%3d% = %1d% / %2d% ; int
static int8 CmdIntDiv(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    // a division by zero (or INT_MIN / -1) faulted the original
    if (ScriptParams[1] == 0 || (ScriptParams[0] == INT32_MIN && ScriptParams[1] == -1))
        ScriptParams[0] = 0;
    else
        ScriptParams[0] /= ScriptParams[1];
    pScript->StoreParameters(1);
    return 0;
}

// 0A92=-1,create_custom_thread %1d%
static int8 CmdCreateCustomThread(CRunningScript* pScript)
{
    char name[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, name, sizeof(name));
    CCustomScript* pNew = CCustomScripts::Start(name, false);
    CleoSetCondResult(pScript, pNew != NULL);
    if (pNew)
        pScript->ReadParametersForNewlyStartedScript(pNew);
    else
    {
        CConsole::Print("! cleo: %s couldn't start %s", pScript->ScriptName, name);
        CleoSkipUnusedArgs(pScript);
    }
    return 0;
}

// 0A93=0,end_custom_thread
static int8 CmdEndCustomThread(CRunningScript* pScript)
{
    CCustomScript* pCustom = CCustomScripts::AsCustom(pScript);
    if (!pCustom || pScript->IsThisAMissionScript)
        return 0;
    CCustomScripts::Terminate(pCustom);
    return 1;
}

// 0A94=-1,create_custom_mission %1d%
static int8 CmdCreateCustomMission(CRunningScript* pScript)
{
    char name[CLEO_MAX_STRING + 4];
    CleoReadString(pScript, name, CLEO_MAX_STRING + 1);
    strcat(name, ".cm");
    CCustomScript* pNew = CCustomScripts::Start(name, true);
    CleoSetCondResult(pScript, pNew != NULL);
    if (pNew)
    {
        // the mission's locals are the shared ones
        pScript->ReadParametersForNewlyStartedScript(pNew);
        memcpy(CTheScripts::LocalVariablesForCurrentMission, pNew->Locals, SCRIPT_TIMERA * sizeof(int32));
    }
    else
    {
        CConsole::Print("! cleo: %s couldn't start mission %s", pScript->ScriptName, name);
        CleoSkipUnusedArgs(pScript);
    }
    return 0;
}

// 0A95=0,enable_thread_saving
static int8 CmdEnableThreadSaving(CRunningScript* pScript)
{
    // nothing is saved
    return 0;
}

// 0A96=2,%2d% = actor %1d% struct (0A97 car, 0A98 object): the game's memory isn't there, the pointer only goes
// back to the handle through 0AEA-0AEC
static int8 CmdEntityStruct(CRunningScript* pScript)
{
    int32 handle = CleoReadInt(pScript);
    uint32 pointer = 0;
    if (handle >= 0 && handle < ENTITY_STRUCT_RANGE)
    {
        if (CRunningScript::LastCommand == 0x0A96 && GetPed(handle))
            pointer = PED_STRUCT_BASE + handle;
        else if (CRunningScript::LastCommand == 0x0A97 && GetVehicle(handle))
            pointer = VEHICLE_STRUCT_BASE + handle;
        else if (CRunningScript::LastCommand == 0x0A98 && GetObject(handle))
            pointer = OBJECT_STRUCT_BASE + handle;
    }
    CleoWriteInt(pScript, pointer);
    return 0;
}

// 0A99=1,chdir %1b:userdir/rootdir%
static int8 CmdChangeDirectory(CRunningScript* pScript)
{
    if (IsNumberType(CleoGetArgType(pScript)))
    {
        if (CleoReadInt(pScript))
            CCustomScripts::SetDirectoryToUser();
        else
            CCustomScripts::SetDirectoryToGame();
    }
    else
    {
        char path[CLEO_MAX_STRING + 1];
        CleoReadString(pScript, path, sizeof(path));
        CCustomScripts::SetDirectory(path);
    }
    return 0;
}

// 0A9A=3,%3d% = openfile %1d% mode %2d% // IF and SET
static int8 CmdOpenFile(CRunningScript* pScript)
{
    char name[CLEO_MAX_STRING + 1];
    char mode[16] = {};
    CleoReadString(pScript, name, sizeof(name));
    if (IsNumberType(CleoGetArgType(pScript)))
    {
        // cleo 3's mode: the characters packed in an integer
        int32 packed = CleoReadInt(pScript);
        memcpy(mode, &packed, sizeof(packed));
    }
    else
        CleoReadString(pScript, mode, sizeof(mode));

    char resolved[MAX_RESOLVED_PATH];
    FILE* fp = fopen(CCustomScripts::ResolvePath(name, resolved, sizeof(resolved)), mode);
    int32 handle = 0;
    if (fp)
    {
        handle = NextHandle(s_nNextFile);
        s_Files[handle] = fp;
    }
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, fp != NULL);
    return 0;
}

// 0A9B=1,closefile %1d%
static int8 CmdCloseFile(CRunningScript* pScript)
{
    int32 handle = CleoReadInt(pScript);
    auto it = s_Files.find(handle);
    if (it != s_Files.end())
    {
        fclose(it->second);
        s_Files.erase(it);
    }
    return 0;
}

// 0A9C=2,%2d% = file %1d% size
static int8 CmdGetFileSize(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    if (!fp)
    {
        // cleo left the variable as it was
        CleoSkipArgs(pScript, 1);
        return 0;
    }
    long pos = ftell(fp);
    fseek(fp, 0, SEEK_END);
    int32 size = (int32)ftell(fp);
    fseek(fp, pos, SEEK_SET);
    CleoWriteInt(pScript, size);
    return 0;
}

// 0A9D=3,readfile %1d% size %2d% to %3d%
static int8 CmdReadFile(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    FILE* fp = GetFile(ScriptParams[0]);
    uint32 size = ScriptParams[1];
    size_t capacity;
    char* pVariable = CleoGetVariable(pScript, &capacity);
    if (fp && pVariable)
        fread(pVariable, SDL_min((size_t)size, capacity), 1, fp);
    return 0;
}

// 0A9E=3,writefile %1d% size %2d% from %3d%
static int8 CmdWriteFile(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    FILE* fp = GetFile(ScriptParams[0]);
    uint32 size = ScriptParams[1];
    size_t capacity;
    char* pVariable = CleoGetVariable(pScript, &capacity);
    if (fp && pVariable)
    {
        fwrite(pVariable, SDL_min((size_t)size, capacity), 1, fp);
        fflush(fp);
    }
    return 0;
}

// 0A9F=1,%1d% = current_thread_pointer
static int8 CmdCurrentThreadPointer(CRunningScript* pScript)
{
    CleoWriteInt(pScript, ScriptMemoryScriptAddress(pScript));
    return 0;
}

// 0AA0=1,gosub_if_false %1p%
static int8 CmdGosubIfFalse(CRunningScript* pScript)
{
    int32 offset = CleoReadInt(pScript);
    if (pScript->CmpFlag)
        return 0;
    if (pScript->StackDepth >= MAX_STACK_DEPTH)
    {
        CConsole::Print("! script %.8s: gosub stack overflow, the script ends", pScript->ScriptName);
        pScript->PCPointer = CTheScripts::GetMainScriptAddress(0);
        return 0;
    }
    pScript->PCStack[pScript->StackDepth++] = pScript->PCPointer;
    ThreadJump(pScript, offset);
    return 0;
}

// 0AA1=0,return_if_false
static int8 CmdReturnIfFalse(CRunningScript* pScript)
{
    if (pScript->CmpFlag || pScript->StackDepth == 0)
        return 0;
    pScript->PCPointer = pScript->PCStack[--pScript->StackDepth];
    return 0;
}

// 0AA2=2,%2h% = load_library %1d% // IF and SET
static int8 CmdLoadLibrary(CRunningScript* pScript)
{
    CleoNotSupported(pScript, CRunningScript::LastCommand);
    CleoReadString(pScript);
    CleoWriteInt(pScript, 0);
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AA3=1,free_library %1h%
static int8 CmdFreeLibrary(CRunningScript* pScript)
{
    return NotSupported(pScript, 1, 0, 0);
}

// 0AA4=3,%3d% = get_proc_address %1d% library %2d% // IF and SET
static int8 CmdGetProcAddress(CRunningScript* pScript)
{
    CleoNotSupported(pScript, CRunningScript::LastCommand);
    CleoReadString(pScript);
    CleoSkipArgs(pScript, 1);
    CleoWriteInt(pScript, 0);
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AA5=-1,call %1d% num_params %2h% pop %3h%, 0AA6 call_method, 0AA7 call_function, 0AA8 call_function_method:
// the result variable stays as it was
static int8 CmdCallFunction(CRunningScript* pScript)
{
    CleoNotSupported(pScript, CRunningScript::LastCommand);
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0AA9=0,  is_game_version_original
static int8 CmdIsGameVersionOriginal(CRunningScript* pScript)
{
    // the scripts that test it go on to patch 1.0's memory
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AAA=2,  %2d% = thread %1d% pointer  // IF and SET
static int8 CmdThreadPointer(CRunningScript* pScript)
{
    char name[SCRIPT_TEXT_LABEL_LENGTH];
    CleoReadString(pScript, name, sizeof(name));
    CRunningScript* pFound = CCustomScripts::FindNamed(name);
    for (CRunningScript* pCurrent = CTheScripts::pActiveScripts; pCurrent && !pFound; pCurrent = pCurrent->pNext)
    {
        if (SDL_strncasecmp(pCurrent->ScriptName, name, SCRIPT_TEXT_LABEL_LENGTH) == 0)
            pFound = pCurrent;
    }
    CleoWriteInt(pScript, ScriptMemoryScriptAddress(pFound));
    CleoSetCondResult(pScript, pFound != NULL);
    return 0;
}

// 0AAB=1,  file_exists %1d%
static int8 CmdFileExists(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, FileExists(CleoReadString(pScript)));
    return 0;
}

// 0AAC=2,  %2d% = load_audiostream %1d%  // IF and SET (0AC1 with 3d support)
static int8 LoadAudioStreamCommon(CRunningScript* pScript, bool b3D)
{
    char resolved[MAX_RESOLVED_PATH];
    const char* pPath = CleoReadString(pScript);
    if (!pPath)
        pPath = "";
    // a url goes as it is
    bool bURL = SDL_strncasecmp(pPath, "http://", 7) == 0 || SDL_strncasecmp(pPath, "https://", 8) == 0;
    int32 handle = ScriptAudioStreamLoad(bURL ? pPath : CCustomScripts::ResolvePath(pPath, resolved, sizeof(resolved)), b3D);
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

static int8 CmdLoadAudioStream(CRunningScript* pScript)
{
    return LoadAudioStreamCommon(pScript, false);
}

static int8 CmdLoad3dAudioStream(CRunningScript* pScript)
{
    return LoadAudioStreamCommon(pScript, true);
}

// 0AAD=2,set_audiostream %1d% perform_action %2d%
static int8 CmdSetAudioStreamAction(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamAction(ScriptParams[0], ScriptParams[1]);
    return 0;
}

// 0AAE=1,release_audiostream %1d%
static int8 CmdReleaseAudioStream(CRunningScript* pScript)
{
    ScriptAudioStreamRelease(CleoReadInt(pScript));
    return 0;
}

// 0AAF=2,%2d% = get_audiostream_length %1d%
static int8 CmdGetAudioStreamLength(CRunningScript* pScript)
{
    CleoWriteInt(pScript, ScriptAudioStreamGetLength(CleoReadInt(pScript)));
    return 0;
}

// 0AB0=1,  key_pressed %1d%
static int8 CmdKeyPressed(CRunningScript* pScript)
{
    int32 key = CleoReadInt(pScript);
    CleoSetCondResult(pScript, (AsyncKeyState(key) & 0x8000) != 0);
    return 0;
}

// 0AB1=-1,call_scm_func %1p%
static int8 CmdCallScmFunction(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    int32 label = ScriptParams[0];
    int32 numParams = ScriptParams[1];

    std::unique_ptr<tScmFunction> pFunction(new tScmFunction);
    int32* pLocals = GetLocals(pScript);
    memcpy(pFunction->aSavedLocals, pLocals, sizeof(pFunction->aSavedLocals));
    pFunction->bSavedCmpFlag = pScript->CmpFlag;
    pFunction->SavedAndOrState = pScript->AndOrState;
    pFunction->bSavedNot = pScript->NotForLatestExpression;

    int32 aArguments[CLEO_CALL_ARGS] = {};
    for (int32 i = 0; i < numParams && i < CLEO_CALL_ARGS; i++)
    {
        uint8 type = CleoGetArgType(pScript);
        if (type == ARGLIST_END)
            break;
        if (IsNumberType(type))
            aArguments[i] = CleoReadInt(pScript);
        else if (IsVariableType(type))
        {
            // a string variable goes as its address; one of the caller's locals is the saved copy once inside
            ScriptMemoryScriptAddress(pScript);
            char* pVariable = CleoGetVariable(pScript, NULL);
            if (pVariable >= (char*)pLocals && pVariable < (char*)(pLocals + CLEO_CALL_ARGS))
            {
                uint32 saved = ScriptMemoryMap(pFunction->aSavedLocals, sizeof(pFunction->aSavedLocals), true);
                pFunction->mapped.push_back(saved);
                aArguments[i] = saved ? saved + (uint32)(pVariable - (char*)pLocals) : 0;
            }
            else
                aArguments[i] = ScriptMemoryAddressOf(pVariable);
        }
        else
        {
            // a literal: the script's text has no terminator, so a copy
            pFunction->strings.emplace_back(new std::string(CleoReadString(pScript)));
            std::string& copy = *pFunction->strings.back();
            aArguments[i] = ScriptMemoryMap(&copy[0], copy.size() + 1, false);
            pFunction->mapped.push_back(aArguments[i]);
        }
    }
    if (numParams > CLEO_CALL_ARGS)
        CleoSkipArgs(pScript, numParams - CLEO_CALL_ARGS);

    pFunction->pReturn = pScript->PCPointer;
    // the arguments are the new scope's locals, the rest zeroed
    memcpy(pLocals, aArguments, sizeof(aArguments));
    pScript->CmpFlag = false;
    pScript->AndOrState = 0;
    pScript->NotForLatestExpression = false;

    s_ScmFunctions[pScript].push_back(std::move(pFunction));
    ThreadJump(pScript, label);
    return 0;
}

// 0AB2=-1,ret
static int8 CmdReturnFromScmFunction(CRunningScript* pScript)
{
    auto it = s_ScmFunctions.find(pScript);
    if (it == s_ScmFunctions.end() || it->second.empty())
    {
        CConsole::Print("! script %.8s: ret without cleo_call, the script ends", pScript->ScriptName);
        pScript->PCPointer = CTheScripts::GetMainScriptAddress(0);
        return 0;
    }
    std::unique_ptr<tScmFunction> pFunction = std::move(it->second.back());
    it->second.pop_back();
    if (it->second.empty())
        s_ScmFunctions.erase(it);

    int32 numReturns = SDL_min(CleoReadInt(pScript), NUM_SCRIPT_PARAMS);
    if (numReturns > 0)
        pScript->CollectParameters(numReturns);

    // the caller's scope back, the function's condition folded into the caller's and/or
    memcpy(GetLocals(pScript), pFunction->aSavedLocals, sizeof(pFunction->aSavedLocals));
    bool bResult = pScript->CmpFlag;
    if (pFunction->bSavedNot)
        bResult = !bResult;
    uint16 andOr = pFunction->SavedAndOrState;
    if (andOr >= ANDOR_ALL_MIN && andOr < ANDOR_ALL_MAX)
    {
        pScript->CmpFlag = pFunction->bSavedCmpFlag && bResult;
        pScript->AndOrState = andOr - 1;
    }
    else if (andOr >= ANDOR_ANY_MIN && andOr < ANDOR_ANY_MAX)
    {
        pScript->CmpFlag = pFunction->bSavedCmpFlag || bResult;
        pScript->AndOrState = andOr - 1;
    }
    else
    {
        pScript->CmpFlag = bResult;
        pScript->AndOrState = andOr;
    }
    pScript->PCPointer = pFunction->pReturn;

    if (numReturns > 0)
        pScript->StoreParameters(numReturns);
    CleoSkipUnusedArgs(pScript);

    for (uint32 address : pFunction->mapped)
        ScriptMemoryUnmap(address);
    return 0;
}

// 0AB3=2,var %1d% = %2d%
static int8 CmdSetCleoVariable(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    if ((uint32)ScriptParams[0] < NUM_CLEO_VARIABLES)
        CCustomScripts::Variables[ScriptParams[0]] = ScriptParams[1];
    return 0;
}

// 0AB4=2,%2d% = var %1d%
static int8 CmdGetCleoVariable(CRunningScript* pScript)
{
    uint32 index = CleoReadInt(pScript);
    CleoWriteInt(pScript, index < NUM_CLEO_VARIABLES ? CCustomScripts::Variables[index] : 0);
    return 0;
}

// 0AB5=3,store_actor %1d% closest_vehicle_to %2d% closest_ped_to %3d%
static int8 CmdStoreClosestEntities(CRunningScript* pScript)
{
    CPed* pPed = GetPed(CleoReadInt(pScript));
    int32 vehicle = -1;
    int32 ped = -1;
    if (pPed)
    {
        CPedIntelligence* pIntelligence = pPed->GetPedIntelligence();
        CEntity** ppVehicles = pIntelligence->GetNearbyVehicles();
        for (int32 i = 0; i < CEntityScanner::MAX_NUM_ENTITIES; i++)
        {
            CVehicle* pVehicle = (CVehicle*)ppVehicles[i];
            if (pVehicle && pVehicle->GetVehicleCreatedBy() != MISSION_VEHICLE && !pVehicle->m_nVehicleFlags.bFadeOut)
            {
                vehicle = CPools::GetVehiclePool().GetIndex(pVehicle);
                break;
            }
        }
        CEntity** ppPeds = pIntelligence->GetNearbyPeds();
        for (int32 i = 0; i < CEntityScanner::MAX_NUM_ENTITIES; i++)
        {
            CPed* pNearby = (CPed*)ppPeds[i];
            if (pNearby && pNearby != pPed && pNearby->GetCharCreatedBy() == RANDOM_CHAR && !pNearby->m_nPedFlags.bFadeOut)
            {
                ped = CPools::GetPedPool().GetIndex(pNearby);
                break;
            }
        }
    }
    CleoWriteInt(pScript, vehicle);
    CleoWriteInt(pScript, ped);
    return 0;
}

// 0AB6=3,store_target_marker_coords_to %1d% %2d% %3d% // IF and SET
static int8 CmdStoreTargetMarkerCoords(CRunningScript* pScript)
{
    int32 index = FrontEndMenuManager.m_field2c ? CRadar::GetActualBlipArrayIndex(FrontEndMenuManager.m_field2c) : -1;
    if (index >= 0)
    {
        CVector pos = CRadar::ms_RadarTrace[index].position;
        pos.z = CWorld::FindGroundZForCoord(pos.x, pos.y);
        *(CVector*)ScriptParams = pos;
        pScript->StoreParameters(3);
        CleoSetCondResult(pScript, true);
    }
    else
    {
        CleoSkipArgs(pScript, 3);
        CleoSetCondResult(pScript, false);
    }
    return 0;
}

// 0AB7=2,get_vehicle %1d% number_of_gears_to %2d%
static int8 CmdGetVehicleNumberOfGears(CRunningScript* pScript)
{
    CVehicle* pVehicle = GetVehicle(CleoReadInt(pScript));
    CleoWriteInt(pScript, pVehicle ? pVehicle->pHandling->Transmission.m_nNumberOfGears : 0);
    return 0;
}

// 0AB8=2,get_vehicle %1d% current_gear_to %2d%
static int8 CmdGetVehicleCurrentGear(CRunningScript* pScript)
{
    CVehicle* pVehicle = GetVehicle(CleoReadInt(pScript));
    CleoWriteInt(pScript, pVehicle ? pVehicle->m_nCurrentGear : 0);
    return 0;
}

// 0AB9=2,get_audiostream %1d% state_to %2d%
static int8 CmdGetAudioStreamState(CRunningScript* pScript)
{
    CleoWriteInt(pScript, ScriptAudioStreamGetState(CleoReadInt(pScript)));
    return 0;
}

// 0ABA=1,end_custom_thread_named %1d%
static int8 CmdEndCustomThreadNamed(CRunningScript* pScript)
{
    char name[SCRIPT_TEXT_LABEL_LENGTH];
    CleoReadString(pScript, name, sizeof(name));
    CCustomScript* pFound = CCustomScripts::FindNamed(name);
    if (pFound)
        CCustomScripts::Terminate(pFound);
    return pFound == pScript ? 1 : 0;
}

// 0ABB=2,%2d% = audiostream %1d% volume
static int8 CmdGetAudioStreamVolume(CRunningScript* pScript)
{
    CleoWriteFloat(pScript, ScriptAudioStreamGetVolume(CleoReadInt(pScript)));
    return 0;
}

// 0ABC=2,set_audiostream %1d% volume %2d%
static int8 CmdSetAudioStreamVolume(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamSetVolume(ScriptParams[0], *(float*)&ScriptParams[1]);
    return 0;
}

// 0ABD=1,  vehicle %1d% siren_on
static int8 CmdIsVehicleSirenOn(CRunningScript* pScript)
{
    CVehicle* pVehicle = GetVehicle(CleoReadInt(pScript));
    CleoSetCondResult(pScript, pVehicle && pVehicle->m_nVehicleFlags.bSirenOrAlarm);
    return 0;
}

// 0ABE=1,  vehicle %1d% engine_on
static int8 CmdIsVehicleEngineOn(CRunningScript* pScript)
{
    CVehicle* pVehicle = GetVehicle(CleoReadInt(pScript));
    CleoSetCondResult(pScript, pVehicle && pVehicle->m_nVehicleFlags.bEngineOn);
    return 0;
}

// 0ABF=2,set_vehicle %1d% engine_state_to %2d%
static int8 CmdSetVehicleEngineState(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    if (CVehicle* pVehicle = GetVehicle(ScriptParams[0]))
        pVehicle->m_nVehicleFlags.bEngineOn = ScriptParams[1] != 0;
    return 0;
}

// 0AC0=2,loop_audiostream %1d% flag %2d%
static int8 CmdLoopAudioStream(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamSetLooped(ScriptParams[0], ScriptParams[1] != 0);
    return 0;
}

// 0AC2=4,set_3d_audiostream %1d% position %2d% %3d% %4d%
static int8 CmdSet3dAudioStreamPosition(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    ScriptAudioStreamSetPosition(ScriptParams[0], *(CVector*)&ScriptParams[1]);
    return 0;
}

// 0AC3=2,link_3d_audiostream %1d% to_object %2d%
static int8 CmdLink3dAudioStreamToObject(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamLink(ScriptParams[0], GetObject(ScriptParams[1]));
    return 0;
}

// 0AC4=2,link_3d_audiostream %1d% to_actor %2d%
static int8 CmdLink3dAudioStreamToPed(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamLink(ScriptParams[0], GetPed(ScriptParams[1]));
    return 0;
}

// 0AC5=2,link_3d_audiostream %1d% to_vehicle %2d%
static int8 CmdLink3dAudioStreamToVehicle(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    ScriptAudioStreamLink(ScriptParams[0], GetVehicle(ScriptParams[1]));
    return 0;
}

// 0AC6=2,%2d% = label %1p% offset
static int8 CmdGetLabelPointer(CRunningScript* pScript)
{
    int32 label = CleoReadInt(pScript);
    // a main.scm label (positive) has no code here
    CleoWriteInt(pScript, label < 0 ? ScriptMemoryCodeAddress(pScript, pScript->BaseAddressOfThisScript - label) : 0);
    return 0;
}

// 0AC7=2,%2d% = var %1d% offset
static int8 CmdGetVarPointer(CRunningScript* pScript)
{
    // the script's locals are mapped with its struct
    ScriptMemoryScriptAddress(pScript);
    char* pVariable = CleoGetVariable(pScript, NULL);
    CleoWriteInt(pScript, pVariable ? ScriptMemoryAddressOf(pVariable) : 0);
    return 0;
}

// 0AC8=2,%2d% = allocate_memory_size %1d%
static int8 CmdAllocateMemory(CRunningScript* pScript)
{
    int32 size = CleoReadInt(pScript);
    uint32 address = size > 0 ? ScriptMemoryAllocate(size) : 0;
    CleoWriteInt(pScript, address);
    CleoSetCondResult(pScript, address != 0);
    return 0;
}

// 0AC9=1,free_allocated_memory %1d%
static int8 CmdFreeAllocatedMemory(CRunningScript* pScript)
{
    ScriptMemoryFree((uint32)CleoReadInt(pScript));
    return 0;
}

// 0ACA=1,show_text_box %1d%
static int8 CmdShowTextBox(CRunningScript* pScript)
{
    PrintHelp(CleoReadString(pScript));
    return 0;
}

// 0ACB=3,show_styled_text %1d% time %2d% style %3d%
static int8 CmdShowStyledText(CRunningScript* pScript)
{
    const char* pText = CleoReadString(pScript);
    pScript->CollectParameters(2);
    PrintBig(pText, ScriptParams[0], ScriptParams[1]);
    return 0;
}

// 0ACC=2,show_text_lowpriority %1d% time %2d%
static int8 CmdShowTextLowPriority(CRunningScript* pScript)
{
    const char* pText = CleoReadString(pScript);
    Print(pText, CleoReadInt(pScript));
    return 0;
}

// 0ACD=2,show_text_highpriority %1d% time %2d%
static int8 CmdShowTextHighPriority(CRunningScript* pScript)
{
    const char* pText = CleoReadString(pScript);
    PrintNow(pText, CleoReadInt(pScript));
    return 0;
}

// 0ACE=-1,show_formatted_text_box %1d%
static int8 CmdShowFormattedTextBox(CRunningScript* pScript)
{
    char format[CLEO_MAX_STRING + 1];
    char text[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    FormatOrTruncate(pScript, text, sizeof(text), format);
    PrintHelp(text);
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0ACF=-1,show_formatted_styled_text %1d% time %2d% style %3d%
static int8 CmdShowFormattedStyledText(CRunningScript* pScript)
{
    char format[CLEO_MAX_STRING + 1];
    char text[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    pScript->CollectParameters(2);
    int32 time = ScriptParams[0];
    int32 style = ScriptParams[1];
    FormatOrTruncate(pScript, text, sizeof(text), format);
    PrintBig(text, time, style);
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0AD0=-1,show_formatted_text_lowpriority %1d% time %2d%
static int8 CmdShowFormattedTextLowPriority(CRunningScript* pScript)
{
    char format[CLEO_MAX_STRING + 1];
    char text[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    int32 time = CleoReadInt(pScript);
    FormatOrTruncate(pScript, text, sizeof(text), format);
    Print(text, time);
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0AD1=-1,show_formatted_text_highpriority %1d% time %2d%
static int8 CmdShowFormattedTextHighPriority(CRunningScript* pScript)
{
    char format[CLEO_MAX_STRING + 1];
    char text[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    int32 time = CleoReadInt(pScript);
    FormatOrTruncate(pScript, text, sizeof(text), format);
    PrintNow(text, time);
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0AD2=2,  %2d% = player %1d% targeted_actor //IF and SET
static int8 CmdGetPlayerTargetedPed(CRunningScript* pScript)
{
    int32 player = CleoReadInt(pScript);
    CPed* pPlayerPed = (uint32)player < WORLD_MAX_PLAYERS ? CWorld::Players[player].pPed : NULL;
    CEntity* pTarget = pPlayerPed ? pPlayerPed->GetWeaponLockOnTarget() : NULL;
    if (pTarget && pTarget->GetIsTypePed())
    {
        CleoWriteInt(pScript, CPools::GetPedPool().GetIndex((CPed*)pTarget));
        CleoSetCondResult(pScript, true);
    }
    else
    {
        CleoWriteInt(pScript, -1);
        CleoSetCondResult(pScript, false);
    }
    return 0;
}

// 0AD3=-1,string %1d% format %2d% ...
static int8 CmdStringFormat(CRunningScript* pScript)
{
    size_t size;
    char* pDestination = GetStringDestination(pScript, &size);
    char format[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    if (pDestination && size > 0)
        FormatOrTruncate(pScript, pDestination, size, format);
    else
    {
        CleoNotSupported(pScript, CRunningScript::LastCommand);
        char discard[CLEO_MAX_STRING + 1];
        FormatOrTruncate(pScript, discard, sizeof(discard), format);
    }
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// sscanf's and fscanf's variables to the terminator; a literal gets a scratch slot
static int32 CollectScanTargets(CRunningScript* pScript, void** ppTargets, int32* pScratch)
{
    int32 count = 0;
    while (CleoGetArgType(pScript) != ARGLIST_END)
    {
        char* pVariable = CleoGetVariable(pScript, NULL);
        if (count < MAX_SCAN_ARGS)
        {
            ppTargets[count] = pVariable ? (void*)pVariable : (void*)&pScratch[count];
            count++;
        }
    }
    pScript->PCPointer++;
    for (int32 i = count; i < MAX_SCAN_ARGS; i++)
        ppTargets[i] = &pScratch[i];
    return count;
}

#define SCAN_ARGS(p)                                                                                                                                                               \
    p[0], p[1], p[2], p[3], p[4], p[5], p[6], p[7], p[8], p[9], p[10], p[11], p[12], p[13], p[14], p[15], p[16], p[17], p[18], p[19], p[20], p[21], p[22], p[23], p[24], p[25],    \
        p[26], p[27], p[28], p[29], p[30], p[31], p[32], p[33], p[34]

// 0AD4=-1,%3d% = scan_string %1d% format %2d%  //IF and SET
static int8 CmdScanString(CRunningScript* pScript)
{
    char source[CLEO_MAX_STRING + 1];
    char format[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, source, sizeof(source));
    CleoReadString(pScript, format, sizeof(format));
    int32 resultScratch;
    char* pResult = CleoGetVariable(pScript, NULL);
    if (!pResult)
        pResult = (char*)&resultScratch;

    void* apTargets[MAX_SCAN_ARGS];
    int32 aScratch[MAX_SCAN_ARGS * 4];
    int32 count = CollectScanTargets(pScript, apTargets, aScratch);
    int32 result = sscanf(source, format, SCAN_ARGS(apTargets));
    memcpy(pResult, &result, sizeof(result));
    CleoSetCondResult(pScript, count == result);
    return 0;
}

// 0AD5=3,file %1d% seek %2d% from_origin %3d% //IF and SET
static int8 CmdFileSeek(CRunningScript* pScript)
{
    pScript->CollectParameters(3);
    FILE* fp = GetFile(ScriptParams[0]);
    CleoSetCondResult(pScript, fp && fseek(fp, ScriptParams[1], ScriptParams[2]) == 0);
    return 0;
}

// 0AD6=1,end_of_file %1d% reached
static int8 CmdIsEndOfFileReached(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    CleoSetCondResult(pScript, !fp || ferror(fp) || feof(fp));
    return 0;
}

// 0AD7=3,read_string_from_file %1d% to %2d% size %3d% //IF and SET
static int8 CmdReadStringFromFile(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    size_t capacity;
    char* pDestination = GetStringDestination(pScript, &capacity);
    int32 size = CleoReadInt(pScript);
    if (size > (int32)capacity)
        size = (int32)capacity;
    CleoSetCondResult(pScript, fp && pDestination && size > 0 && fgets(pDestination, size, fp) == pDestination);
    return 0;
}

// 0AD8=2,write_string_to_file %1d% from %2d% //IF and SET
static int8 CmdWriteStringToFile(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    const char* pText = CleoReadString(pScript);
    if (fp)
    {
        CleoSetCondResult(pScript, pText && fputs(pText, fp) > 0);
        fflush(fp);
    }
    else
        CleoSetCondResult(pScript, false);
    return 0;
}

// 0AD9=-1,write_formated_text %2d% to_file %1d%
static int8 CmdWriteFormattedText(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    char format[CLEO_MAX_STRING + 1];
    char text[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    FormatOrTruncate(pScript, text, sizeof(text), format);
    if (fp)
    {
        fputs(text, fp);
        fflush(fp);
    }
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// 0ADA=-1,%3d% = scan_file %1d% format %2d% //IF and SET
static int8 CmdScanFile(CRunningScript* pScript)
{
    FILE* fp = GetFile(CleoReadInt(pScript));
    char format[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    int32 resultScratch;
    char* pResult = CleoGetVariable(pScript, NULL);
    if (!pResult)
        pResult = (char*)&resultScratch;

    void* apTargets[MAX_SCAN_ARGS];
    int32 aScratch[MAX_SCAN_ARGS * 4];
    int32 count = CollectScanTargets(pScript, apTargets, aScratch);
    int32 result = 0;
    if (fp)
    {
        result = fscanf(fp, format, SCAN_ARGS(apTargets));
        memcpy(pResult, &result, sizeof(result));
    }
    CleoSetCondResult(pScript, count == result);
    return 0;
}

// 0ADB=2,%2d% = car_model %1o% name
static int8 CmdGetCarModelName(CRunningScript* pScript)
{
    int32 model = CleoReadInt(pScript);
    CBaseModelInfo* pModelInfo = (uint32)model < NUM_MODEL_INFOS ? CModelInfo::GetModelInfo(model) : NULL;
    char name[SCRIPT_TEXT_LABEL_LENGTH] = {};
    if (pModelInfo && pModelInfo->GetModelType() == MI_TYPE_VEHICLE)
        strncpy(name, ((CVehicleModelInfo*)pModelInfo)->GetGameName(), sizeof(name) - 1);
    CleoWriteString(pScript, name);
    return 0;
}

// 0ADC=1, test_cheat %1d%
static int8 CmdTestCheat(CRunningScript* pScript)
{
    const char* pCheat = CleoReadString(pScript);
    CleoSetCondResult(pScript, pCheat && CCustomScripts::TestCheat(pCheat));
    return 0;
}

// 0ADD=1,spawn_car_with_model %1o% at_player_location
static int8 CmdSpawnCar(CRunningScript* pScript)
{
    // the vehicle cheat, gone with the cheats
    return NotSupported(pScript, 1, 0, 0);
}

// 0ADE=2,%2d% = text_by_GXT_entry %1d%
static int8 CmdGetTextByGxtEntry(CRunningScript* pScript)
{
    char key[SCRIPT_TEXT_LABEL16_LENGTH];
    CleoReadString(pScript, key, sizeof(key));
    const char* pText = TheText.Get(key);
    if (IsNumberType(CleoGetArgType(pScript)))
    {
        // cleo stored the text's pointer
        NotSupported(pScript, 0, 1, 0);
        return 0;
    }
    size_t capacity;
    char* pDestination = CleoGetVariable(pScript, &capacity);
    if (pDestination && capacity > 0)
        SDL_strlcpy(pDestination, pText, capacity);
    return 0;
}

// 0ADF=2,add_dynamic_GXT_entry %1d% text %2d%
static int8 CmdAddDynamicGxtEntry(CRunningScript* pScript)
{
    char key[SCRIPT_TEXT_LABEL_LENGTH];
    CleoReadString(pScript, key, sizeof(key));
    const char* pText = CleoReadString(pScript);
    CCustomScripts::AddText(key, pText ? pText : "");
    return 0;
}

// 0AE0=1,remove_dynamic_GXT_entry %1d%
static int8 CmdRemoveDynamicGxtEntry(CRunningScript* pScript)
{
    char key[SCRIPT_TEXT_LABEL_LENGTH];
    CleoReadString(pScript, key, sizeof(key));
    CCustomScripts::RemoveText(key);
    return 0;
}

static uint32 s_nLastSearchPed;
static uint32 s_nLastSearchVehicle;
static uint32 s_nLastSearchObject;

// 0AE1=7,%7d% = find_actor_near_point %1d% %2d% %3d% in_radius %4d% find_next %5h% pass_deads %6h% //IF and SET
static int8 CmdFindPedNearPoint(CRunningScript* pScript)
{
    pScript->CollectParameters(6);
    CVector centre = *(CVector*)&ScriptParams[0];
    float radius = *(float*)&ScriptParams[3];
    bool bNext = ScriptParams[4] != 0;
    int32 passDeads = ScriptParams[5];
    CCustomScript* pCustom = CCustomScripts::AsCustom(pScript);
    uint32& lastFound = pCustom ? pCustom->LastSearchPed : s_nLastSearchPed;
    if (!bNext)
        lastFound = 0;

    auto& pool = CPools::GetPedPool();
    for (int32 index = lastFound; index < pool.GetSize(); index++)
    {
        CPed* pPed = pool.GetSlot(index);
        if (!pPed)
            continue;
        if (passDeads != -1 && (pPed->IsPlayer() || (passDeads && !pPed->IsAlive()) || pPed->m_nPedFlags.bFadeOut))
            continue;
        if (radius >= 1000.0f || (pPed->GetPosition() - centre).MagnitudeSqr() <= radius * radius)
        {
            lastFound = index + 1;
            CleoWriteInt(pScript, pool.GetIndex(pPed));
            CleoSetCondResult(pScript, true);
            return 0;
        }
    }
    CleoWriteInt(pScript, -1);
    lastFound = 0;
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AE2=7,%7d% = find_vehicle_near_point %1d% %2d% %3d% in_radius %4d% find_next %5h% pass_wrecked %6h% //IF and SET
static int8 CmdFindVehicleNearPoint(CRunningScript* pScript)
{
    pScript->CollectParameters(6);
    CVector centre = *(CVector*)&ScriptParams[0];
    float radius = *(float*)&ScriptParams[3];
    bool bNext = ScriptParams[4] != 0;
    bool bPassWrecked = ScriptParams[5] != 0;
    CCustomScript* pCustom = CCustomScripts::AsCustom(pScript);
    uint32& lastFound = pCustom ? pCustom->LastSearchVehicle : s_nLastSearchVehicle;
    if (!bNext)
        lastFound = 0;

    auto& pool = CPools::GetVehiclePool();
    for (int32 index = lastFound; index < pool.GetSize(); index++)
    {
        CVehicle* pVehicle = pool.GetSlot(index);
        if (!pVehicle)
            continue;
        if ((bPassWrecked && pVehicle->GetStatus() == STATUS_WRECKED) || pVehicle->m_nVehicleFlags.bFadeOut)
            continue;
        if (radius >= 1000.0f || (pVehicle->GetPosition() - centre).MagnitudeSqr() <= radius * radius)
        {
            lastFound = index + 1;
            CleoWriteInt(pScript, pool.GetIndex(pVehicle));
            CleoSetCondResult(pScript, true);
            return 0;
        }
    }
    CleoWriteInt(pScript, -1);
    lastFound = 0;
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AE3=6,%6d% = find_object_near_point %1d% %2d% %3d% in_radius %4d% find_next %5h% //IF and SET
static int8 CmdFindObjectNearPoint(CRunningScript* pScript)
{
    pScript->CollectParameters(5);
    CVector centre = *(CVector*)&ScriptParams[0];
    float radius = *(float*)&ScriptParams[3];
    bool bNext = ScriptParams[4] != 0;
    CCustomScript* pCustom = CCustomScripts::AsCustom(pScript);
    uint32& lastFound = pCustom ? pCustom->LastSearchObject : s_nLastSearchObject;
    if (!bNext)
        lastFound = 0;

    auto& pool = CPools::GetObjectPool();
    for (int32 index = lastFound; index < pool.GetSize(); index++)
    {
        CObject* pObject = pool.GetSlot(index);
        if (!pObject || pObject->m_nObjectFlags.bFadeOut)
            continue;
        if (radius >= 1000.0f || (pObject->GetPosition() - centre).MagnitudeSqr() <= radius * radius)
        {
            lastFound = index + 1;
            CleoWriteInt(pScript, pool.GetIndex(pObject));
            CleoSetCondResult(pScript, true);
            return 0;
        }
    }
    lastFound = 0;
    CleoWriteInt(pScript, -1);
    CleoSetCondResult(pScript, false);
    return 0;
}

// 0AE4=1,  directory_exist %1d%
static int8 CmdDirectoryExists(CRunningScript* pScript)
{
    char resolved[MAX_RESOLVED_PATH];
    const char* pPath = CleoReadString(pScript);
    CleoSetCondResult(pScript, pPath && GetPathType(CCustomScripts::ResolvePath(pPath, resolved, sizeof(resolved))) == PATH_DIRECTORY);
    return 0;
}

// 0AE5=1,create_directory %1d% //IF and SET
static int8 CmdCreateDirectory(CRunningScript* pScript)
{
    char resolved[MAX_RESOLVED_PATH];
    const char* pPath = CleoReadString(pScript);
    const char* pFull = CCustomScripts::ResolvePath(pPath ? pPath : "", resolved, sizeof(resolved));
    // CreateDirectory fails on one that's there already
    bool bResult = GetPathType(pFull) == PATH_NONE && MakeDirectory(pFull);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0AE6=3,%2d% = find_first_file %1d% get_filename_to %3d% //IF and SET
static int8 CmdFindFirstFile(CRunningScript* pScript)
{
    char pattern[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, pattern, sizeof(pattern));
    // the folder and the mask after its last separator
    char* pMask = pattern;
    for (char* p = pattern; *p; p++)
    {
        if (*p == '\\' || *p == '/')
            pMask = p + 1;
    }
    std::string mask = pMask;
    *pMask = '\0';
    char resolved[MAX_RESOLVED_PATH];
    Directory* pDirectory = OpenDirectory(CCustomScripts::ResolvePath(pattern[0] ? pattern : ".", resolved, sizeof(resolved)));

    DirectoryEntry entry;
    tFileSearch search = {pDirectory, mask};
    if (pDirectory && NextSearchMatch(search, entry))
    {
        int32 handle = NextHandle(s_nNextSearch);
        s_Searches[handle] = search;
        CleoWriteInt(pScript, handle);
        StoreFoundName(pScript, entry.name);
        CleoSetCondResult(pScript, true);
    }
    else
    {
        if (pDirectory)
            CloseDirectory(pDirectory);
        // windows' INVALID_HANDLE_VALUE
        CleoWriteInt(pScript, -1);
        CleoSkipArgs(pScript, 1);
        CleoSetCondResult(pScript, false);
    }
    return 0;
}

// 0AE7=2,%2d% = find_next_file %1d% //IF and SET
static int8 CmdFindNextFile(CRunningScript* pScript)
{
    auto it = s_Searches.find(CleoReadInt(pScript));
    DirectoryEntry entry;
    if (it != s_Searches.end() && NextSearchMatch(it->second, entry))
    {
        StoreFoundName(pScript, entry.name);
        CleoSetCondResult(pScript, true);
    }
    else
    {
        CleoSkipArgs(pScript, 1);
        CleoSetCondResult(pScript, false);
    }
    return 0;
}

// 0AE8=1,find_close %1d%
static int8 CmdFindClose(CRunningScript* pScript)
{
    auto it = s_Searches.find(CleoReadInt(pScript));
    if (it != s_Searches.end())
    {
        CloseDirectory(it->second.pDirectory);
        s_Searches.erase(it);
    }
    return 0;
}

// 0AE9=0,pop_float
static int8 CmdPopFloat(CRunningScript* pScript)
{
    // the x87 stack after a call, and the calls aren't there
    CleoNotSupported(pScript, CRunningScript::LastCommand);
    CleoWriteFloat(pScript, 0.0f);
    return 0;
}

// 0AEA=2,%2d% = actor_struct %1d% handle (0AEB car, 0AEC object): only 0A96-0A98's pointers
static int8 CmdStructHandle(CRunningScript* pScript)
{
    uint32 pointer = (uint32)CleoReadInt(pScript);
    uint32 base = CRunningScript::LastCommand == 0x0AEA ? PED_STRUCT_BASE : CRunningScript::LastCommand == 0x0AEB ? VEHICLE_STRUCT_BASE : OBJECT_STRUCT_BASE;
    CleoWriteInt(pScript, pointer >= base && pointer - base < ENTITY_STRUCT_RANGE ? (int32)(pointer - base) : -1);
    return 0;
}

// 0AED=3,%3d% = float %1d% to_string_format %2d%
static int8 CmdFloatToString(CRunningScript* pScript)
{
    float value = CleoReadFloat(pScript);
    char format[CLEO_MAX_STRING + 1];
    CleoReadString(pScript, format, sizeof(format));
    size_t size;
    char* pDestination = GetStringDestination(pScript, &size);
    if (pDestination && size > 0)
        snprintf(pDestination, size, format, (double)value);
    else
        CleoNotSupported(pScript, CRunningScript::LastCommand);
    return 0;
}

// 0AEE=3,%3d% = %1d% exp %2d% //all floats
static int8 CmdExp(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteFloat(pScript, powf(*(float*)&ScriptParams[0], *(float*)&ScriptParams[1]));
    return 0;
}

// 0AEF=3,%3d% = log %1d% base %2d% //all floats
static int8 CmdLog(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    CleoWriteFloat(pScript, logf(*(float*)&ScriptParams[0]) / logf(*(float*)&ScriptParams[1]));
    return 0;
}

void CleoRegisterCommand(uint16 command, CleoCommandHandler handler)
{
    if (command >= CLEO_FIRST_COMMAND && command < 0x8000)
        s_aHandlers[command - CLEO_FIRST_COMMAND] = handler;
}

int8 CleoProcessCommand(CRunningScript* pScript, int32 command)
{
    if (command < CLEO_FIRST_COMMAND || command >= 0x8000)
        return -1;
    CleoCommandHandler handler = s_aHandlers[command - CLEO_FIRST_COMMAND];
    return handler ? handler(pScript) : -1;
}

void CleoInit()
{
    static bool s_bRegistered;
    if (s_bRegistered)
        return;
    s_bRegistered = true;

    static const struct
    {
        uint16 command;
        CleoCommandHandler handler;
    } s_aCommands[] = {
        {0x0A8C, CmdWriteMemory},
        {0x0A8D, CmdReadMemory},
        {0x0A8E, CmdIntAdd},
        {0x0A8F, CmdIntSub},
        {0x0A90, CmdIntMul},
        {0x0A91, CmdIntDiv},
        {0x0A92, CmdCreateCustomThread},
        {0x0A93, CmdEndCustomThread},
        {0x0A94, CmdCreateCustomMission},
        {0x0A95, CmdEnableThreadSaving},
        {0x0A96, CmdEntityStruct},
        {0x0A97, CmdEntityStruct},
        {0x0A98, CmdEntityStruct},
        {0x0A99, CmdChangeDirectory},
        {0x0A9A, CmdOpenFile},
        {0x0A9B, CmdCloseFile},
        {0x0A9C, CmdGetFileSize},
        {0x0A9D, CmdReadFile},
        {0x0A9E, CmdWriteFile},
        {0x0A9F, CmdCurrentThreadPointer},
        {0x0AA0, CmdGosubIfFalse},
        {0x0AA1, CmdReturnIfFalse},
        {0x0AA2, CmdLoadLibrary},
        {0x0AA3, CmdFreeLibrary},
        {0x0AA4, CmdGetProcAddress},
        {0x0AA5, CmdCallFunction},
        {0x0AA6, CmdCallFunction},
        {0x0AA7, CmdCallFunction},
        {0x0AA8, CmdCallFunction},
        {0x0AA9, CmdIsGameVersionOriginal},
        {0x0AAA, CmdThreadPointer},
        {0x0AAB, CmdFileExists},
        {0x0AAC, CmdLoadAudioStream},
        {0x0AAD, CmdSetAudioStreamAction},
        {0x0AAE, CmdReleaseAudioStream},
        {0x0AAF, CmdGetAudioStreamLength},
        {0x0AB0, CmdKeyPressed},
        {0x0AB1, CmdCallScmFunction},
        {0x0AB2, CmdReturnFromScmFunction},
        {0x0AB3, CmdSetCleoVariable},
        {0x0AB4, CmdGetCleoVariable},
        {0x0AB5, CmdStoreClosestEntities},
        {0x0AB6, CmdStoreTargetMarkerCoords},
        {0x0AB7, CmdGetVehicleNumberOfGears},
        {0x0AB8, CmdGetVehicleCurrentGear},
        {0x0AB9, CmdGetAudioStreamState},
        {0x0ABA, CmdEndCustomThreadNamed},
        {0x0ABB, CmdGetAudioStreamVolume},
        {0x0ABC, CmdSetAudioStreamVolume},
        {0x0ABD, CmdIsVehicleSirenOn},
        {0x0ABE, CmdIsVehicleEngineOn},
        {0x0ABF, CmdSetVehicleEngineState},
        {0x0AC0, CmdLoopAudioStream},
        {0x0AC1, CmdLoad3dAudioStream},
        {0x0AC2, CmdSet3dAudioStreamPosition},
        {0x0AC3, CmdLink3dAudioStreamToObject},
        {0x0AC4, CmdLink3dAudioStreamToPed},
        {0x0AC5, CmdLink3dAudioStreamToVehicle},
        {0x0AC6, CmdGetLabelPointer},
        {0x0AC7, CmdGetVarPointer},
        {0x0AC8, CmdAllocateMemory},
        {0x0AC9, CmdFreeAllocatedMemory},
        {0x0ACA, CmdShowTextBox},
        {0x0ACB, CmdShowStyledText},
        {0x0ACC, CmdShowTextLowPriority},
        {0x0ACD, CmdShowTextHighPriority},
        {0x0ACE, CmdShowFormattedTextBox},
        {0x0ACF, CmdShowFormattedStyledText},
        {0x0AD0, CmdShowFormattedTextLowPriority},
        {0x0AD1, CmdShowFormattedTextHighPriority},
        {0x0AD2, CmdGetPlayerTargetedPed},
        {0x0AD3, CmdStringFormat},
        {0x0AD4, CmdScanString},
        {0x0AD5, CmdFileSeek},
        {0x0AD6, CmdIsEndOfFileReached},
        {0x0AD7, CmdReadStringFromFile},
        {0x0AD8, CmdWriteStringToFile},
        {0x0AD9, CmdWriteFormattedText},
        {0x0ADA, CmdScanFile},
        {0x0ADB, CmdGetCarModelName},
        {0x0ADC, CmdTestCheat},
        {0x0ADD, CmdSpawnCar},
        {0x0ADE, CmdGetTextByGxtEntry},
        {0x0ADF, CmdAddDynamicGxtEntry},
        {0x0AE0, CmdRemoveDynamicGxtEntry},
        {0x0AE1, CmdFindPedNearPoint},
        {0x0AE2, CmdFindVehicleNearPoint},
        {0x0AE3, CmdFindObjectNearPoint},
        {0x0AE4, CmdDirectoryExists},
        {0x0AE5, CmdCreateDirectory},
        {0x0AE6, CmdFindFirstFile},
        {0x0AE7, CmdFindNextFile},
        {0x0AE8, CmdFindClose},
        {0x0AE9, CmdPopFloat},
        {0x0AEA, CmdStructHandle},
        {0x0AEB, CmdStructHandle},
        {0x0AEC, CmdStructHandle},
        {0x0AED, CmdFloatToString},
        {0x0AEE, CmdExp},
        {0x0AEF, CmdLog},
    };
    for (const auto& command : s_aCommands)
        CleoRegisterCommand(command.command, command.handler);

    RegisterIniFilesCommands();
    RegisterFileSystemOperationsCommands();
    RegisterIntOperationsCommands();
    RegisterSampFuncsCommands();
}

void CleoShutdown()
{
    for (auto& it : s_Files)
        fclose(it.second);
    s_Files.clear();
    for (auto& it : s_Searches)
        CloseDirectory(it.second.pDirectory);
    s_Searches.clear();
    s_ScmFunctions.clear();
    ScriptAudioStreamsReleaseAll();
    SampFuncsShutdown();
}

void CleoScriptEnded(CRunningScript* pScript)
{
    auto it = s_ScmFunctions.find(pScript);
    if (it != s_ScmFunctions.end())
    {
        for (auto& pFunction : it->second)
        {
            for (uint32 address : pFunction->mapped)
                ScriptMemoryUnmap(address);
        }
        s_ScmFunctions.erase(it);
    }
    SampFuncsScriptEnded(pScript);
    ScriptMemoryRemoveScript(pScript);
}
