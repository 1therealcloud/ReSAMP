// cleo's custom scripts (CustomScript.h): cleo's CScriptEngine and CTextManager, without the saving and the
// version checks
#include "CustomScript.h"

#include "../Core/FileMgr.h"
#include "../Core/Pad.h"
#include "../GUI/console.h"
#include "../app/app.h"
#include "../platform/platform.h"
#include "Plugins/Cleo.h"
#include "ScriptMemory.h"

#include <SDL3/SDL_stdinc.h>
#include <unordered_map>

#include <algorithm>
#include <ctype.h>
#include <stdio.h>
#include <string.h>
#include <string>

// the last keys typed, as the cheat string kept them
#define CHEAT_STRING_LENGTH 30

int32 CCustomScripts::Variables[NUM_CLEO_VARIABLES];

static std::vector<CCustomScript*> s_Scripts;
static std::vector<CCustomScript*> s_Ended;
static CCustomScript* s_pMission;
static std::unordered_map<std::string, std::string> s_Texts;
static char s_szCheat[CHEAT_STRING_LENGTH + 1];
static std::string s_Directory;

static std::string TextKey(const char* pKey)
{
    std::string key;
    for (const char* p = pKey; *p && key.size() < SCRIPT_TEXT_LABEL_LENGTH - 1; p++)
        key.push_back((char)toupper((uint8)*p));
    return key;
}

static std::string JoinPath(const std::string& dir, const char* pName)
{
    if (dir.empty())
        return pName;
    char last = dir.back();
    if (last == '\\' || last == '/')
        return dir + pName;
    return dir + PATH_SEPARATOR_STRING + pName;
}

static bool IsAbsolutePath(const char* pPath)
{
    return pPath[0] == '\\' || pPath[0] == '/' || (pPath[0] && pPath[1] == ':');
}

static bool HasExtension(const char* pName, const char* pExtension)
{
    const char* pDot = strrchr(pName, '.');
    return pDot && SDL_strcasecmp(pDot + 1, pExtension) == 0;
}

// the folder's files with one of the extensions, sorted as windows lists them
static std::vector<std::string> ListFiles(const std::string& dir, const char* const* ppExtensions, int numExtensions)
{
    std::vector<std::string> names;
    char resolved[MAX_RESOLVED_PATH];
    Directory* pDir = OpenDirectory(ResolveGamePath(dir.c_str(), resolved, sizeof(resolved)));
    if (!pDir)
        return names;
    DirectoryEntry entry;
    while (ReadDirectory(pDir, &entry))
    {
        if (entry.isDirectory)
            continue;
        for (int i = 0; i < numExtensions; i++)
        {
            if (HasExtension(entry.name, ppExtensions[i]))
            {
                names.push_back(entry.name);
                break;
            }
        }
    }
    CloseDirectory(pDir);
    std::sort(names.begin(), names.end(), [](const std::string& a, const std::string& b) { return SDL_strcasecmp(a.c_str(), b.c_str()) < 0; });
    return names;
}

// fxt: "KEY text" lines, '#' starts a comment
static void LoadFxt(const std::string& path)
{
    FILE* fp = GameFOpen(path.c_str(), "r");
    if (!fp)
        return;
    char line[1024];
    while (fgets(line, sizeof(line), fp))
    {
        char* pComment = strchr(line, '#');
        if (pComment)
            *pComment = '\0';
        char* pKey = line;
        while (*pKey && isspace((uint8)*pKey))
            pKey++;
        char* pText = pKey;
        while (*pText && !isspace((uint8)*pText))
            pText++;
        if (*pText == '\0' || pText == pKey)
            continue;
        *pText++ = '\0';
        while (*pText && isspace((uint8)*pText))
            pText++;
        char* pEnd = pText + strlen(pText);
        while (pEnd > pText && isspace((uint8)pEnd[-1]))
            pEnd--;
        *pEnd = '\0';
        s_Texts[TextKey(pKey)] = pText;
    }
    fclose(fp);
}

static std::string GetCleoDirectory()
{
    return JoinPath(CFileMgr::GetRootDirectory(), CLEO_DIRECTORY);
}

void CCustomScripts::Init()
{
    CleoInit();
    SampFuncsInit();
    ScriptMemoryInit();
    memset(Variables, 0, sizeof(Variables));
    s_szCheat[0] = '\0';
    SetDirectoryToGame();

    std::string cleoDir = GetCleoDirectory();
    static const char* const s_apTextExtensions[] = {"fxt"};
    std::string textDir = JoinPath(cleoDir, "cleo_text");
    for (const std::string& name : ListFiles(textDir, s_apTextExtensions, 1))
        LoadFxt(JoinPath(textDir, name.c_str()));

    // cs4 and cs3 are cleo 4's and 3's compatibility modes, which only differ in what this port leaves out
    static const char* const s_apScriptExtensions[] = {"cs", "cs4", "cs3"};
    std::vector<std::string> names = ListFiles(cleoDir, s_apScriptExtensions, 3);
    for (const std::string& name : names)
    {
        if (!Start(name.c_str(), false))
            CConsole::Print("! cleo: %s didn't load", name.c_str());
    }
    if (!names.empty())
        CConsole::Print("* cleo: %d scripts loaded", (int)s_Scripts.size());
}

void CCustomScripts::Shutdown()
{
    while (!s_Scripts.empty())
        Terminate(s_Scripts.back());
    if (s_pMission)
        Terminate(s_pMission);
    for (CCustomScript* pScript : s_Ended)
        delete pScript;
    s_Ended.clear();
    s_Texts.clear();
    CleoShutdown();
    ScriptMemoryShutdown();
}

void CCustomScripts::Process()
{
    for (CCustomScript* pScript : s_Ended)
        delete pScript;
    s_Ended.clear();

    // cheat string: keys just pressed, the newest last
    for (int32 key = 0; key < PAD_NUM_ASCII_KEYS; key++)
    {
        if (!isalnum(key) || !CPad::NewKeyState.kAscii[key] || CPad::OldKeyState.kAscii[key])
            continue;
        size_t len = strlen(s_szCheat);
        if (len == CHEAT_STRING_LENGTH)
        {
            memmove(s_szCheat, s_szCheat + 1, CHEAT_STRING_LENGTH - 1);
            len--;
        }
        s_szCheat[len] = (char)toupper(key);
        s_szCheat[len + 1] = '\0';
    }

    SampFuncsProcess();
}

CCustomScript* CCustomScripts::Start(const char* pFileName, bool bMission)
{
    if (bMission && s_pMission)
        return NULL;

    std::string path = IsAbsolutePath(pFileName) ? std::string(pFileName) : JoinPath(GetCleoDirectory(), pFileName);
    FILE* fp = GameFOpen(path.c_str(), "rb");
    if (!fp)
        return NULL;
    fseek(fp, 0, SEEK_END);
    long size = ftell(fp);
    fseek(fp, 0, SEEK_SET);
    if (size <= 0)
    {
        fclose(fp);
        return NULL;
    }

    CCustomScript* pScript = new CCustomScript;
    pScript->Init();
    pScript->Code.resize(size);
    bool bRead = fread(pScript->Code.data(), 1, size, fp) == (size_t)size;
    fclose(fp);
    if (!bRead)
    {
        delete pScript;
        return NULL;
    }

    // the file's name, cut as cleo's memcpy into the name did
    const char* pName = pFileName;
    for (const char* p = pFileName; *p; p++)
    {
        if (*p == '\\' || *p == '/')
            pName = p + 1;
    }
    return Launch(pScript, pName, 0, bMission);
}

CCustomScript* CCustomScripts::StartCode(const uint8* pCode, size_t size, size_t start, const char* pName)
{
    if (!size || start >= size)
        return NULL;
    CCustomScript* pScript = new CCustomScript;
    pScript->Init();
    pScript->Code.assign(pCode, pCode + size);
    return Launch(pScript, pName, start, false);
}

CCustomScript* CCustomScripts::Launch(CCustomScript* pScript, const char* pName, size_t start, bool bMission)
{
    pScript->IsCustomScript = true;
    pScript->LastSearchPed = pScript->LastSearchVehicle = pScript->LastSearchObject = 0;
    pScript->BaseAddressOfThisScript = pScript->Code.data();
    pScript->PCPointer = pScript->Code.data() + start;
    memset(pScript->ScriptName, 0, sizeof(pScript->ScriptName));
    strncpy(pScript->ScriptName, pName, CUSTOM_SCRIPT_NAME_LENGTH);
    pScript->FileName = pName;

    if (bMission)
    {
        pScript->IsThisAMissionScript = true;
        pScript->ThisMustBeTheOnlyMissionRunning = true;
        CTheScripts::WipeLocalVariableMemoryForMissionScript();
        s_pMission = pScript;
    }
    else
        s_Scripts.push_back(pScript);

    ScriptMemoryAddScript(pScript, pScript->Code.data(), pScript->Code.size());
    pScript->AddScriptToList(&CTheScripts::pActiveScripts);
    pScript->bActive = true;
    return pScript;
}

void CCustomScripts::Terminate(CCustomScript* pScript)
{
    if (pScript == s_pMission)
        s_pMission = NULL;
    else
    {
        auto it = std::find(s_Scripts.begin(), s_Scripts.end(), pScript);
        if (it == s_Scripts.end())
            return;
        s_Scripts.erase(it);
    }
    pScript->RemoveScriptFromList(&CTheScripts::pActiveScripts);
    pScript->bActive = false;
    CleoScriptEnded(pScript);
    s_Ended.push_back(pScript);
}

CCustomScript* CCustomScripts::FindNamed(const char* pName)
{
    if (s_pMission && SDL_strncasecmp(s_pMission->ScriptName, pName, SCRIPT_TEXT_LABEL_LENGTH) == 0)
        return s_pMission;
    for (CCustomScript* pScript : s_Scripts)
    {
        if (SDL_strncasecmp(pScript->ScriptName, pName, SCRIPT_TEXT_LABEL_LENGTH) == 0)
            return pScript;
    }
    return NULL;
}

const char* CCustomScripts::GetText(const char* pKey)
{
    if (s_Texts.empty())
        return NULL;
    auto it = s_Texts.find(TextKey(pKey));
    return it != s_Texts.end() ? it->second.c_str() : NULL;
}

void CCustomScripts::AddText(const char* pKey, const char* pText)
{
    s_Texts[TextKey(pKey)] = pText;
}

void CCustomScripts::RemoveText(const char* pKey)
{
    s_Texts.erase(TextKey(pKey));
}

bool CCustomScripts::TestCheat(const char* pCheat)
{
    size_t len = strlen(pCheat);
    size_t typed = strlen(s_szCheat);
    if (len == 0 || len > typed || SDL_strcasecmp(s_szCheat + typed - len, pCheat) != 0)
        return false;
    s_szCheat[0] = '\0';
    return true;
}

const char* CCustomScripts::ResolvePath(const char* pPath, char* pBuffer, size_t size)
{
    std::string path = IsAbsolutePath(pPath) ? std::string(pPath) : JoinPath(s_Directory, pPath);
    const char* pResolved = ResolveGamePath(path.c_str(), pBuffer, size);
    if (pResolved != pBuffer)
        SDL_strlcpy(pBuffer, pResolved, size);
    return pBuffer;
}

void CCustomScripts::SetDirectory(const char* pPath)
{
    s_Directory = IsAbsolutePath(pPath) ? std::string(pPath) : JoinPath(s_Directory, pPath);
}

void CCustomScripts::SetDirectoryToGame()
{
    s_Directory = CFileMgr::GetRootDirectory();
}

void CCustomScripts::SetDirectoryToUser()
{
    s_Directory = InitUserDirectories();
}
