#include "Cleo.h"

#include "../CustomScript.h"
#include "../ScriptMemory.h"
#include "../commands.h"

#include <SDL3/SDL_stdinc.h>

#include <ctype.h>
#include <stdio.h>
#include <string.h>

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

int CleoFormat(CRunningScript* pScript, char* pOut, size_t size, const char* pFormat)
{
    int written = Format(pScript, pOut, size, pFormat);
    if (written < 0)
        pOut[size - 1] = '\0';
    return written;
}
