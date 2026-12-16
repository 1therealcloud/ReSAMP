#pragma once

// cleo's custom scripts: compiled .cs files from the game's cleo folder, each in its own buffer with its labels
// negative as a mission's are, run in the active list with the rest. Also what cleo's opcodes keep about them: the
// shared variables, the texts, the typed cheat and the file opcodes' folder

#include "script.h"

#include <stddef.h>
#include <string>
#include <vector>

#define CLEO_DIRECTORY "cleo"
#define NUM_CLEO_VARIABLES 0x400
// cleo's script names: the file name cut to the text label
#define CUSTOM_SCRIPT_NAME_LENGTH (SCRIPT_TEXT_LABEL_LENGTH - 1)

class CCustomScript : public CRunningScript
{
public:
    std::vector<uint8> Code;
    // the whole file name, ScriptName is cut to 7
    std::string FileName;
    // find_*_near_point's next index
    uint32 LastSearchPed;
    uint32 LastSearchVehicle;
    uint32 LastSearchObject;
};

class CCustomScripts
{
public:
    static int32 Variables[NUM_CLEO_VARIABLES];

    // loads the scripts and the texts
    static void Init();
    static void Shutdown();
    // after the scripts ran: frees the ended ones, takes the typed keys
    static void Process();

    // pFileName is under the cleo folder, NULL if it doesn't load (or a custom mission already runs)
    static CCustomScript* Start(const char* pFileName, bool bMission);
    // a copy of the code run from start, a script of its own (sampfuncs' 0C6A, 0C6B)
    static CCustomScript* StartCode(const uint8* pCode, size_t size, size_t start, const char* pName);
    // takes it out of the active list, it's freed after this frame's scripts ran
    static void Terminate(CCustomScript* pScript);
    static CCustomScript* FindNamed(const char* pName);
    static CCustomScript* AsCustom(CRunningScript* pScript)
    {
        return pScript->IsCustomScript ? (CCustomScript*)pScript : NULL;
    }

    // the cleo_text folder's fxt and the scripts' own, ahead of the gxt; NULL if none
    static const char* GetText(const char* pKey);
    static void AddText(const char* pKey, const char* pText);
    static void RemoveText(const char* pKey);

    // whether the last keys typed spell it, which then starts over
    static bool TestCheat(const char* pCheat);

private:
    // into the active list, run from start
    static CCustomScript* Launch(CCustomScript* pScript, const char* pName, size_t start, bool bMission);

public:
    // the file opcodes' folder (cleo's working directory): the game's at first. A relative path is under it
    static const char* ResolvePath(const char* pPath, char* pBuffer, size_t size);
    static void SetDirectory(const char* pPath);
    static void SetDirectoryToGame();
    static void SetDirectoryToUser();
};
