// sampfuncs 5.7.1's opcodes on our sa-mp client, after its 0.3.DL build.
// callbacks run the script from their label until the return command
// opcodes handing out samp's or game memory store 0 and say once they aren't supported
#include "../../Animation/PedAnims.h"
#include "../../Collision/ColPoint.h"
#include "../../Core/Log.h"
#include "../../Core/Timer.h"
#include "../../GUI/DXUT/dxutgui.h"
#include "../../GUI/DXUT/fontrender.h"
#include "../../GUI/DXUT/guibase.h"
#include "../../GUI/chatwindow.h"
#include "../../GUI/cmdwindow.h"
#include "../../GUI/console.h"
#include "../../GUI/dialog.h"
#include "../../GUI/gui.h"
#include "../../GUI/label.h"
#include "../../GUI/scoreboard.h"
#include "../../GUI/textdraw.h"
#include "../../Network/labelpool.h"
#include "../../Network/localplayer.h"
#include "../../Network/netgame.h"
#include "../../Network/objectpool.h"
#include "../../Network/pickuppool.h"
#include "../../Network/playerpool.h"
#include "../../Network/rakhook.h"
#include "../../Network/remoteplayer.h"
#include "../../Network/rpcids.h"
#include "../../Network/synchronization.h"
#include "../../Network/textdrawpool.h"
#include "../../Network/vehiclepool.h"
#include "../../Objects/Object.h"
#include "../../Peds/PlayerPed.h"
#include "../../Renderer/Camera.h"
#include "../../Renderer/Sprite.h"
#include "../../Vehicles/Vehicle.h"
#include "../../World/Pools.h"
#include "../../World/World.h"
#include "../../app/Pad.h"
#include "../../app/keyboard.h"
#include "../../app/skeleton.h"
#include "../../platform/charset.h"
#include "../../platform/platform.h"
#include "../CustomScript.h"
#include "../ScriptMemory.h"
#include "../commands.h"
#include "Cleo.h"

#include <BitStream.h>
#include <RakClientInterface.h>
#include <SDL3/SDL_clipboard.h>
#include <SDL3/SDL_keyboard.h>
#include <SDL3/SDL_stdinc.h>
#include <SDL3/SDL_timer.h>
#include <StringCompressor.h>
#include <atomic>

#include <algorithm>
#ifdef PLATFORM_WINDOWS
// curl.h skips winsock2 under the project's _WINSOCKAPI_
#include <winsock2.h>
#include <ws2tcpip.h>
#endif
#include <curl/curl.h>
#include <deque>
#include <filesystem>
#include <thread>
#include <unordered_map>

#include <ctype.h>
#include <map>
#include <math.h>
#include <memory>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <string>
#include <vector>

// sampfuncs' cleo library version (0C92), 5.7.1
#define SAMPFUNCS_VERSION 0x050701
#define MAX_CALLBACK_DEPTH 8
// a callback that doesn't come back by then is cut off
#define MAX_CALLBACK_COMMANDS 1000000
// strings handed out as pointers: the last ones stay readable
#define NUM_STRING_SLOTS 16
#define STRING_SLOT_SIZE 4096
#define MAX_TEXT 4096
// samp's limits sampfuncs checks against
#define SAMP_MAX_PLAYERS 1004
#define SAMP_MAX_LABELS 2048
#define SAMP_MAX_CHAT_LINES 100
// textdraws 0C48-0C5E take ids below this, ours go from the top of the pool down
#define SAMP_MAX_TEXTDRAWS 2048

// the callbacks' return codes (0B43, 0BE0)
#define CALLBACK_COMMAND_RETURN 2
#define CALLBACK_HOOK_FALSE 3
#define CALLBACK_HOOK_TRUE 4

struct tOpcodeInfo
{
    uint16 command;
    uint8 numIn;
    uint8 numOut;
    bool bVariadic;
    const char* pName;
};

// every opcode's arguments, after sanny builder's library: those not done here still read theirs
static const tOpcodeInfo s_aOpcodes[] = {
#include "SAMPFUNCS.inc"
};

static const tOpcodeInfo* FindOpcode(int32 command)
{
    for (const tOpcodeInfo& info : s_aOpcodes)
    {
        if (info.command == command)
            return &info;
    }
    return NULL;
}

// arguments

static bool IsTextLabelVariable(uint8 type)
{
    return type >= ARGLIST_GLOBAL_TEXT_LABEL_VARIABLE && type <= ARGLIST_LOCAL_TEXT_LABEL16_ARRAY;
}

// an output of no known type: a string variable gets text, anything else the number
static void WriteAny(CRunningScript* pScript, int32 value, const char* pText = "")
{
    if (IsTextLabelVariable(CleoGetArgType(pScript)))
        CleoWriteString(pScript, pText);
    else
        CleoWriteInt(pScript, value);
}

static void CleoRegisterCommand(uint16 command, CustomCommandProc pProc)
{
    const tOpcodeInfo* pInfo = FindOpcode(command);
    CCustomScripts::RegisterCommand(command, pProc, pInfo && pInfo->bVariadic);
}

static int8 NotSupported(CRunningScript* pScript)
{
    int32 command = CRunningScript::LastCommand;
    static std::vector<int32> s_Told;
    const tOpcodeInfo* pInfo = FindOpcode(command);
    if (std::find(s_Told.begin(), s_Told.end(), command) == s_Told.end())
    {
        s_Told.push_back(command);
        CLog::Print("! sampfuncs: %04X %s isn't supported (%.8s)", command, pInfo ? pInfo->pName : "", pScript->ScriptName);
    }
    if (!pInfo)
    {
        CleoSkipUnusedArgs(pScript);
        return 0;
    }
    CleoSkipArgs(pScript, pInfo->numIn);
    if (pInfo->bVariadic)
        CleoSkipUnusedArgs(pScript);
    for (int32 i = 0; i < pInfo->numOut; i++)
        WriteAny(pScript, 0);
    CleoSetCondResult(pScript, false);
    return 0;
}

static std::string ReadString(CRunningScript* pScript)
{
    char buffer[MAX_TEXT];
    const char* pText = CleoReadString(pScript, buffer, sizeof(buffer));
    return pText ? pText : "";
}

// the scripts' text is in the server's charset, the gui's utf-8
static std::string ToUtf8(const char* pText)
{
    std::string out(strlen(pText) * UTF8_MAX_CHAR + 1, '\0');
    ServerToUtf8(pText, &out[0], out.size());
    out.resize(strlen(out.c_str()));
    return out;
}

static std::string FromUtf8(const char* pText)
{
    std::string out(strlen(pText) + 1, '\0');
    Utf8ToServer(pText, &out[0], out.size());
    out.resize(strlen(out.c_str()));
    return out;
}

static void WriteUtf8String(CRunningScript* pScript, const char* pText)
{
    CleoWriteString(pScript, FromUtf8(pText).c_str());
}

// a format string and its arguments, as 0AD3's
static std::string ReadFormatted(CRunningScript* pScript)
{
    char format[MAX_TEXT];
    char out[MAX_TEXT];
    CleoReadString(pScript, format, sizeof(format));
    CleoFormat(pScript, out, sizeof(out), format);
    CleoSkipUnusedArgs(pScript);
    return out;
}

// a string handed out by its address: a copy in one of the slots, good until it comes round again
static char s_aStringSlots[NUM_STRING_SLOTS][STRING_SLOT_SIZE];
static uint32 s_aStringSlotAddresses[NUM_STRING_SLOTS];
static int32 s_nNextStringSlot;

static uint32 StringPointer(const char* pText)
{
    int32 slot = s_nNextStringSlot;
    s_nNextStringSlot = (s_nNextStringSlot + 1) % NUM_STRING_SLOTS;
    if (!s_aStringSlotAddresses[slot])
        s_aStringSlotAddresses[slot] = ScriptMemoryMap(s_aStringSlots[slot], STRING_SLOT_SIZE, true);
    SDL_strlcpy(s_aStringSlots[slot], pText, STRING_SLOT_SIZE);
    return s_aStringSlotAddresses[slot];
}

// the game

static CPlayerPool* GetPlayerPool()
{
    return pNetGame ? pNetGame->GetPlayerPool() : NULL;
}

static CLocalPlayer* GetLocalPlayer()
{
    CPlayerPool* pPool = GetPlayerPool();
    return pPool ? pPool->GetLocalPlayer() : NULL;
}

static RakClientInterface* GetRakClient()
{
    return pNetGame ? pNetGame->GetRakClient() : NULL;
}

static bool IsLocalPlayerId(int32 id)
{
    CPlayerPool* pPool = GetPlayerPool();
    return pPool && id == pPool->GetLocalPlayerID();
}

static CRemotePlayer* GetRemotePlayer(int32 id)
{
    CPlayerPool* pPool = GetPlayerPool();
    if (!pPool || id < 0 || id >= MAX_PLAYERS || id == pPool->GetLocalPlayerID() || !pPool->GetSlotState((uint16)id))
        return NULL;
    return pPool->GetAt((uint16)id);
}

// samp's IsPlayerDefined: the local player, or a remote one in the pool (with bStreamed, one streamed in)
static bool IsPlayerDefined(int32 id, bool bStreamed)
{
    CPlayerPool* pPool = GetPlayerPool();
    if (!pPool || id < 0 || id >= MAX_PLAYERS)
        return false;
    if (id == pPool->GetLocalPlayerID())
        return true;
    if (!pPool->GetSlotState((uint16)id))
        return false;
    if (!bStreamed)
        return true;
    CRemotePlayer* pRemote = pPool->GetAt((uint16)id);
    return pRemote && pRemote->GetPlayerPed();
}

static CPed* GetPlayerPed(int32 id)
{
    if (IsLocalPlayerId(id))
        return FindPlayerPed();
    CRemotePlayer* pRemote = GetRemotePlayer(id);
    return pRemote ? (CPed*)pRemote->GetPlayerPed() : NULL;
}

static int32 GetPlayerId(CPed* pPed)
{
    CPlayerPool* pPool = GetPlayerPool();
    if (!pPool || !pPed)
        return -1;
    if (pPed == FindPlayerPed())
        return pPool->GetLocalPlayerID();
    uint16 id = pPool->FindRemotePlayerIDFromPed(pPed);
    return id == 0xffff ? -1 : id;
}

static void SendRpc(int32 id, RakNet::BitStream* pBitStream, PacketPriority priority = HIGH_PRIORITY, PacketReliability reliability = RELIABLE_ORDERED, char channel = 0,
                    bool bShiftTimestamp = false)
{
    if (RakClientInterface* pRak = GetRakClient())
        pRak->RPC(&id, pBitStream, priority, reliability, channel, bShiftTimestamp);
}

static void SendPacket(RakNet::BitStream* pBitStream, PacketPriority priority = HIGH_PRIORITY, PacketReliability reliability = UNRELIABLE_SEQUENCED, char channel = 1)
{
    if (RakClientInterface* pRak = GetRakClient())
        pRak->Send(pBitStream, priority, reliability, channel);
}

// callbacks

struct tCallback
{
    CRunningScript* pScript;
    int8 result;
    bool bDone;
};

// running callbacks, the innermost last
static std::vector<tCallback*> s_Callbacks;

static void RunCallbackCommands(void* pData)
{
    tCallback* pCallback = (tCallback*)pData;
    for (int32 i = 0; !pCallback->bDone; i++)
    {
        if (i == MAX_CALLBACK_COMMANDS)
        {
            CLog::Print("! sampfuncs: %.8s's callback didn't return, cut off", pCallback->pScript->ScriptName);
            return;
        }
        // a wait, or the script's end
        if (pCallback->pScript->ProcessOneCommand())
        {
            if (!pCallback->bDone && pCallback->pScript->bActive)
                CLog::Print("! sampfuncs: %.8s waited in a callback, cut off", pCallback->pScript->ScriptName);
            return;
        }
    }
}

// the script from label until a callback return (0B43, 0BE0, 0C36), its place and condition back after: that's
// what the return gave, -1 if it didn't
static int8 RunCallback(CRunningScript* pScript, int32 label)
{
    if (!pScript->bActive || s_Callbacks.size() >= MAX_CALLBACK_DEPTH)
        return -1;
    uint8* pSavedPC = pScript->PCPointer;
    uint8* aSavedStack[MAX_STACK_DEPTH];
    memcpy(aSavedStack, pScript->PCStack, sizeof(aSavedStack));
    uint16 savedDepth = pScript->StackDepth;
    bool bSavedCmpFlag = pScript->CmpFlag;
    uint16 savedAndOr = pScript->AndOrState;
    bool bSavedNot = pScript->NotForLatestExpression;
    uint32 savedActivateTime = pScript->ActivateTime;
    int16 savedCommand = CRunningScript::LastCommand;

    tCallback callback = {pScript, -1, false};
    s_Callbacks.push_back(&callback);
    pScript->UpdatePC(label);
    pScript->AndOrState = 0;
    pScript->NotForLatestExpression = false;
    if (!RunGuarded(RunCallbackCommands, &callback))
        CLog::Print("! sampfuncs: %.8s's callback crashed in opcode %04X", pScript->ScriptName, CRunningScript::LastCommand);
    s_Callbacks.pop_back();

    pScript->PCPointer = pSavedPC;
    memcpy(pScript->PCStack, aSavedStack, sizeof(aSavedStack));
    pScript->StackDepth = savedDepth;
    pScript->CmpFlag = bSavedCmpFlag;
    pScript->AndOrState = savedAndOr;
    pScript->NotForLatestExpression = bSavedNot;
    pScript->ActivateTime = savedActivateTime;
    CRunningScript::LastCommand = savedCommand;
    return callback.result;
}

static tCallback* GetCallback(CRunningScript* pScript)
{
    for (auto it = s_Callbacks.rbegin(); it != s_Callbacks.rend(); ++it)
    {
        if ((*it)->pScript == pScript)
            return *it;
    }
    return NULL;
}

static void EndCallback(CRunningScript* pScript, int8 result)
{
    if (tCallback* pCallback = GetCallback(pScript))
    {
        pCallback->result = result;
        pCallback->bDone = true;
    }
}

// what sampfuncs keeps per script

enum
{
    HOOK_OUTGOING_RPC,
    HOOK_OUTGOING_PACKET,
    HOOK_INCOMING_RPC,
    HOOK_INCOMING_PACKET,
    NUM_HOOKS
};

struct tScriptData
{
    int32 aHookLabels[NUM_HOOKS];
    bool abHooks[NUM_HOOKS];
    // 0BFA's locals
    int32 aSavedLocals[32];
    // 0BDE's, with what its wait was
    bool bPaused;
    uint32 savedActivateTime;
    bool bPrivate;
};

static std::unordered_map<CRunningScript*, tScriptData> s_ScriptData;

static tScriptData& GetScriptData(CRunningScript* pScript)
{
    auto it = s_ScriptData.find(pScript);
    if (it != s_ScriptData.end())
        return it->second;
    tScriptData& data = s_ScriptData[pScript];
    memset(data.aHookLabels, 0, sizeof(data.aHookLabels));
    memset(data.abHooks, 0, sizeof(data.abHooks));
    memset(data.aSavedLocals, 0, sizeof(data.aSavedLocals));
    data.bPaused = false;
    data.savedActivateTime = 0;
    data.bPrivate = false;
    return data;
}

static int32* GetLocals(CRunningScript* pScript)
{
    return pScript->ThisMustBeTheOnlyMissionRunning ? CTheScripts::LocalVariablesForCurrentMission : pScript->Locals;
}

// a script argument: 0 for this one, else its address (0A9F's)
static CRunningScript* GetScriptArg(CRunningScript* pScript, int32 address)
{
    return address ? ScriptMemoryScriptAt((uint32)address) : pScript;
}

// a name the commands, variables and functions are kept under
static std::string Lower(const char* pText)
{
    std::string out = pText;
    for (char& c : out)
        c = (char)tolower((uint8)c);
    return out;
}

// samp

// 0AF6=0,samp spawn_player
static int8 CmdForceSpawn(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->Spawn();
    return 0;
}

// 0AF8=-1,samp add_message_to_chat %1s% color %2d%
static int8 CmdAddMessageToChat(CRunningScript* pScript)
{
    char format[MAX_TEXT];
    char text[MAX_TEXT];
    CleoReadString(pScript, format, sizeof(format));
    uint32 color = (uint32)CleoReadInt(pScript);
    CleoFormat(pScript, text, sizeof(text), format);
    CleoSkipUnusedArgs(pScript);
    // samp's AddMessage takes 0xRRGGBB, our chat the rpc's rgba
    if (pChatWindow)
        pChatWindow->AddClientMessage(color << 8, ToUtf8(text).c_str());
    return 0;
}

// 0AF9=-1,samp say_msg %1s%
static int8 CmdSendChat(CRunningScript* pScript)
{
    std::string text = ReadFormatted(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->Say(ToUtf8(text.c_str()).c_str());
    return 0;
}

// 0AFA=0,  is_samp_available
static int8 CmdIsSampAvailable(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, pNetGame != NULL && GetLocalPlayer() != NULL);
    return 0;
}

// 0AFB=1,samp request_class %1d%
static int8 CmdRequestClass(CRunningScript* pScript)
{
    int32 classId = CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->RequestClass(classId);
    return 0;
}

// 0AFC=4,samp send_scm_event %3d% car %1d% param1 %2d% param2 %4d%
static int8 CmdSendScmEvent(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    RakNet::BitStream bs;
    bs.Write((uint32)ScriptParams[0]);
    bs.Write((uint32)ScriptParams[2]);
    bs.Write((uint32)ScriptParams[3]);
    bs.Write((uint32)ScriptParams[1]);
    SendRpc(RPC_ScmEvent, &bs, HIGH_PRIORITY, RELIABLE_SEQUENCED);
    return 0;
}

// 0AFD=1,samp set_special_action %1d%
static int8 CmdSetSpecialAction(CRunningScript* pScript)
{
    int32 action = CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->ApplySpecialAction((uint8)action);
    return 0;
}

// 0AFE=2,samp send_death_by_player %1d% reason %2d%
static int8 CmdSendDeathByPlayer(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    RakNet::BitStream bs;
    bs.Write((uint8)ScriptParams[1]);
    bs.Write((uint16)ScriptParams[0]);
    SendRpc(RPC_Death, &bs);
    return 0;
}

// 0AFF=2,  %2d% = samp get_car_handle_by_id %1d%
static int8 CmdGetCarById(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 handle = -1;
    CNetVehiclePool* pPool = pNetGame ? pNetGame->GetVehiclePool() : NULL;
    if (pPool && id >= 0 && id < MAX_VEHICLES && pPool->GetSlotState((uint16)id))
    {
        if (CVehicle* pVehicle = pPool->GetAt((uint16)id))
            handle = CPools::GetVehiclePool().GetIndex(pVehicle);
    }
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != -1);
    return 0;
}

// 0B20=2,  %2d% = samp get_actor_handle_by_samp_player_id %1d%
static int8 CmdGetPlayerCharById(CRunningScript* pScript)
{
    CPed* pPed = GetPlayerPed(CleoReadInt(pScript));
    int32 handle = pPed ? CPools::GetPedPool().GetIndex(pPed) : -1;
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != -1);
    return 0;
}

// 0B21=0,  samp is_chat_opened
static int8 CmdIsChatInputVisible(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, pCmdWindow && pCmdWindow->IsActive());
    return 0;
}

// 0B22=2,samp set_send_rate %1d% to %2d%
static int8 CmdSetSendRate(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    // samp's on foot, in car and firing rates
    if (ScriptParams[1] >= 0)
    {
        if (ScriptParams[0] == 1)
            iNetModeNormalOnfootSendRate = ScriptParams[1];
        else if (ScriptParams[0] == 2)
            iNetModeNormalIncarSendRate = ScriptParams[1];
        else if (ScriptParams[0] == 3)
            iNetModeFiringSendRate = ScriptParams[1];
    }
    return 0;
}

// 0B23=1,  samp is_player_connected %1d%
static int8 CmdIsPlayerConnected(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, GetRemotePlayer(CleoReadInt(pScript)) != NULL);
    return 0;
}

// 0B25=2,%2d% = samp get_player_health %1d%
static int8 CmdGetPlayerHealth(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 health = 0;
    if (IsLocalPlayerId(id))
    {
        if (CPed* pPed = FindPlayerPed())
            health = (int32)pPed->m_nHealth;
    }
    else if (IsPlayerDefined(id, true))
        health = (int32)GetRemotePlayer(id)->GetReportedHealth();
    CleoWriteInt(pScript, health);
    return 0;
}

// 0B26=2,%2d% = samp get_player_armour %1d%
static int8 CmdGetPlayerArmour(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 armour = 0;
    if (IsLocalPlayerId(id))
    {
        if (CPed* pPed = FindPlayerPed())
            armour = (int32)pPed->m_nArmour;
    }
    else if (IsPlayerDefined(id, true))
        armour = (int32)GetRemotePlayer(id)->GetReportedArmour();
    CleoWriteInt(pScript, armour);
    return 0;
}

// samp's game states as sampfuncs numbers them: 1 wait connect, 2 await join, 3 connected, 4 restarting,
// 5 connecting
static int32 ToSfGameState(int32 state)
{
    switch (state)
    {
        case GAMESTATE_WAIT_CONNECT:
            return 1;
        case GAMESTATE_AWAIT_JOIN:
            return 2;
        case GAMESTATE_CONNECTED:
            return 3;
        case GAMESTATE_RESTARTING:
            return 4;
        case GAMESTATE_CONNECTING:
            return 5;
    }
    return 0;
}

static int32 FromSfGameState(int32 state)
{
    switch (state)
    {
        case 1:
            return GAMESTATE_WAIT_CONNECT;
        case 2:
            return GAMESTATE_AWAIT_JOIN;
        case 3:
            return GAMESTATE_CONNECTED;
        case 4:
            return GAMESTATE_RESTARTING;
        case 5:
            return GAMESTATE_CONNECTING;
    }
    return GAMESTATE_NONE;
}

// 0B27=1,samp set_gamestate %1d%
static int8 CmdSetGameState(CRunningScript* pScript)
{
    int32 state = CleoReadInt(pScript);
    if (!pNetGame)
        return 0;
    // connecting: sampfuncs drops the connection instead, samp connects again
    if (state == 5)
    {
        if (RakClientInterface* pRak = GetRakClient())
            pRak->Disconnect(50, 0);
    }
    else
        pNetGame->SetGameState(FromSfGameState(state));
    return 0;
}

// 0B28=1,samp disconnect_with_reason %1d%
static int8 CmdDisconnect(CRunningScript* pScript)
{
    int32 reason = CleoReadInt(pScript);
    if (!pNetGame)
        return 0;
    pNetGame->ShutdownForGameModeRestart();
    if (RakClientInterface* pRak = GetRakClient())
        pRak->Disconnect(reason ? 0 : 500, 0);
    return 0;
}

// 0B29=1,samp set_player_name %1d%
static int8 CmdSetMyNickname(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    if (CPlayerPool* pPool = GetPlayerPool())
        pPool->SetLocalPlayerName(ToUtf8(name.c_str()).c_str());
    return 0;
}

// 0B2A=2,%2d% = samp get_player_ping %1d%
static int8 CmdGetPlayerPing(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CPlayerPool* pPool = GetPlayerPool();
    uint32 ping = 0;
    bool bResult = false;
    if (pPool && id >= 0 && id < MAX_PLAYERS)
    {
        if (pNetGame->GetGameState() == GAMESTATE_CONNECTED)
            pNetGame->UpdatePlayerScoresAndPings();
        if (IsLocalPlayerId(id))
        {
            ping = pPool->GetLocalPlayerPing();
            bResult = true;
        }
        else if (pPool->GetSlotState((uint16)id))
        {
            ping = pPool->GetPlayerPing((uint16)id);
            bResult = true;
        }
    }
    CleoWriteInt(pScript, (int32)ping);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B2B=2,%2d% = samp get_player_id_by_actor_handle %1d%
static int8 CmdGetPlayerId(CRunningScript* pScript)
{
    int32 id = GetPlayerId(CPools::GetPedPool().GetAt(CleoReadInt(pScript)));
    CleoSetCondResult(pScript, id != -1);
    CleoWriteInt(pScript, id);
    return 0;
}

// 0B2C=2,%2d% = samp get_vehicle_id_by_car_handle %1d%
static int8 CmdGetCarId(CRunningScript* pScript)
{
    CVehicle* pVehicle = CPools::GetVehiclePool().GetAt(CleoReadInt(pScript));
    CNetVehiclePool* pPool = pNetGame ? pNetGame->GetVehiclePool() : NULL;
    int32 id = -1;
    if (pVehicle && pPool)
    {
        uint16 found = pPool->FindIDFromGtaPtr((CEntity*)pVehicle);
        if (found != 0xffff)
            id = found;
    }
    CleoSetCondResult(pScript, id != -1);
    CleoWriteInt(pScript, id);
    return 0;
}

// 0B2F=4,samp get_streamed_out_player_pos %1d% store_to %2d% %3d% %4d%
static int8 CmdGetStreamedOutPlayerCoords(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CVector pos(0.0f, 0.0f, 0.0f);
    bool bResult = false;
    // the markers sync's position, while the player isn't streamed in
    if (CRemotePlayer* pRemote = GetRemotePlayer(id))
        bResult = pRemote->GetGlobalMarkerPos(&pos) && pos.x != 0.0f && pos.y != 0.0f && !pRemote->GetPlayerPed();
    CleoWriteFloat(pScript, pos.x);
    CleoWriteFloat(pScript, pos.y);
    CleoWriteFloat(pScript, pos.z);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B30=2,samp send_enter_vehicle %1d% passenger %2d%
static int8 CmdSendEnterCar(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendEnterVehicleNotification((uint16)ScriptParams[0], ScriptParams[1] != 0);
    return 0;
}

// 0B31=1,samp send_exit_vehicle %1d%
static int8 CmdSendExitCar(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendExitVehicleNotification((uint16)id);
    return 0;
}

// 0B32=0,samp send_spawn
static int8 CmdSendSpawn(CRunningScript* pScript)
{
    RakNet::BitStream bs;
    SendRpc(RPC_Spawn, &bs);
    return 0;
}

// 0B33=5,samp send_vehicle_damage %1d% panel %2d% doors %3d% lights %4d% tires %5d%
static int8 CmdSendDamageCar(CRunningScript* pScript)
{
    pScript->CollectParameters(5);
    RakNet::BitStream bs;
    bs.Write((uint16)ScriptParams[0]);
    bs.Write((uint32)ScriptParams[1]);
    bs.Write((uint32)ScriptParams[2]);
    bs.Write((uint8)ScriptParams[3]);
    bs.Write((uint8)ScriptParams[4]);
    SendRpc(RPC_DamageVehicle, &bs, HIGH_PRIORITY, RELIABLE);
    return 0;
}

// chat commands

struct tChatCommand
{
    CRunningScript* pScript;
    int32 label;
    std::string description;
    // a plugin's instead
    void* pOwner;
    SampFuncsChatCommandProc pProc;
};

static std::map<std::string, tChatCommand> s_ChatCommands;
// the last command's parameters (0B35), at a fixed address
static char s_szCommandParams[MAX_TEXT];
static uint32 s_nCommandParamsAddress;

static bool OnChatCommand(const char* pName, const char* pParams)
{
    auto it = s_ChatCommands.find(Lower(FromUtf8(pName).c_str()));
    if (it == s_ChatCommands.end())
        return false;
    tChatCommand command = it->second;
    if (command.pProc)
    {
        command.pProc(command.pOwner, it->first.c_str(), FromUtf8(pParams).c_str());
        return true;
    }
    SDL_strlcpy(s_szCommandParams, FromUtf8(pParams).c_str(), sizeof(s_szCommandParams));
    RunCallback(command.pScript, command.label);
    return true;
}

bool SampFuncsAddChatCommand(const char* pName, void* pOwner, SampFuncsChatCommandProc pProc)
{
    std::string name = Lower(pName);
    if (name.empty() || name.size() >= MAX_CMD_STRLEN || s_ChatCommands.find(name) != s_ChatCommands.end())
        return false;
    s_ChatCommands[name] = {NULL, 0, "", pOwner, pProc};
    return true;
}

bool SampFuncsRemoveChatCommand(const char* pName, void* pOwner)
{
    auto it = s_ChatCommands.find(Lower(pName));
    if (it == s_ChatCommands.end() || it->second.pOwner != pOwner)
        return false;
    s_ChatCommands.erase(it);
    return true;
}

void SampFuncsRemoveChatCommands(void* pOwner)
{
    for (auto it = s_ChatCommands.begin(); it != s_ChatCommands.end();)
    {
        if (it->second.pOwner == pOwner)
            it = s_ChatCommands.erase(it);
        else
            ++it;
    }
}

// 0B34=2,samp register_client_command %1s% to_label %2p%
static int8 CmdRegisterChatCommand(CRunningScript* pScript)
{
    std::string name = Lower(ReadString(pScript).c_str());
    int32 label = CleoReadInt(pScript);
    bool bResult = !name.empty() && s_ChatCommands.find(name) == s_ChatCommands.end();
    if (bResult)
        s_ChatCommands[name] = {pScript, label, "", NULL, NULL};
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B35=1,samp %1d% = get_last_command_params
static int8 CmdGetCommandParams(CRunningScript* pScript)
{
    if (!s_nCommandParamsAddress)
        s_nCommandParamsAddress = ScriptMemoryMap(s_szCommandParams, sizeof(s_szCommandParams), true);
    CleoWriteInt(pScript, (int32)s_nCommandParamsAddress);
    CleoSetCondResult(pScript, s_szCommandParams[0] != '\0');
    return 0;
}

// 0B43=0,samp cmd_ret
static int8 CmdCommandReturn(CRunningScript* pScript)
{
    EndCallback(pScript, CALLBACK_COMMAND_RETURN);
    return 0;
}

// 0B63=1,samp unregister_client_command %1d%
static int8 CmdUnregisterChatCommand(CRunningScript* pScript)
{
    auto it = s_ChatCommands.find(Lower(ReadString(pScript).c_str()));
    bool bResult = it != s_ChatCommands.end();
    if (bResult)
        s_ChatCommands.erase(it);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C7F=2,samp set_client_command_description %1d% text %2d%
static int8 CmdSetChatCommandDescription(CRunningScript* pScript)
{
    std::string name = Lower(ReadString(pScript).c_str());
    std::string description = ReadString(pScript);
    auto it = s_ChatCommands.find(name);
    if (it != s_ChatCommands.end())
        it->second.description = description;
    return 0;
}

// 0C8F=1,samp process_chat_input %1d%
static int8 CmdProcessChatInput(CRunningScript* pScript)
{
    std::string text = ReadString(pScript);
    if (pCmdWindow)
        pCmdWindow->ProcessText(ToUtf8(text.c_str()).c_str());
    return 0;
}

// 0C90=1,  samp is_client_command_defined %1d%
static int8 CmdIsChatCommandHooked(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, s_ChatCommands.find(Lower(ReadString(pScript).c_str())) != s_ChatCommands.end());
    return 0;
}

// players

// 0B36=2,%2d% = samp get_player_nickname %1d%
static int8 CmdGetPlayerNickname(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CPlayerPool* pPool = GetPlayerPool();
    const char* pName = NULL;
    if (pPool && IsLocalPlayerId(id))
        pName = pPool->GetLocalPlayerName();
    else if (pPool && id >= 0 && id < MAX_PLAYERS && pPool->GetSlotState((uint16)id))
        pName = pPool->GetPlayerName((uint16)id);
    CleoWriteInt(pScript, pName ? (int32)StringPointer(FromUtf8(pName).c_str()) : 0);
    return 0;
}

// 0B37=2,%2d% = samp get_player_color %1d%
static int8 CmdGetPlayerColor(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    // samp's GetPlayerColor: argb, the local player's too
    uint32 color = 0;
    if (IsLocalPlayerId(id))
    {
        if (CLocalPlayer* pLocal = GetLocalPlayer())
            color = pLocal->GetPlayerColorAsARGB();
    }
    else if (id >= 0 && id < MAX_PLAYERS)
        color = ((NetGetPlayerColor((uint32)id) >> 8) | 0xff000000);
    CleoWriteInt(pScript, (int32)color);
    return 0;
}

// 0B57=2,%2d% = samp get_player_anim_id %1d%
static int8 CmdGetPlayerAnimation(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int16 anim = 0;
    if (IsLocalPlayerId(id))
    {
        if (CPed* pPed = FindPlayerPed())
            anim = (int16)pPed->GetPackedAnimation();
    }
    else if (CRemotePlayer* pRemote = GetRemotePlayer(id))
        anim = (int16)pRemote->m_ofSync.iCurrentAnimationID;
    CleoWriteInt(pScript, anim);
    CleoSetCondResult(pScript, anim != 0);
    return 0;
}

// 0B58=3,  samp get_animation_name_and_file_from_id %1d% file %2d% name %3d%
static int8 CmdGetAnimationName(CRunningScript* pScript)
{
    const char* pCombined = GetAnimationName((int16)CleoReadInt(pScript));
    const char* pSeparator = pCombined ? strchr(pCombined, ':') : NULL;
    if (!pSeparator)
    {
        CleoSkipArgs(pScript, 2);
        CleoSetCondResult(pScript, false);
        return 0;
    }
    std::string library(pCombined, pSeparator - pCombined);
    CleoWriteString(pScript, library.c_str());
    CleoWriteString(pScript, pSeparator + 1);
    CleoSetCondResult(pScript, true);
    return 0;
}

// 0B59=3,  %3d% = samp get_animation_id_by_name %2d% file %1d%
static int8 CmdGetAnimationId(CRunningScript* pScript)
{
    std::string library = ReadString(pScript);
    std::string name = ReadString(pScript);
    int16 id = (int16)FindAnimation(library.c_str(), name.c_str());
    CleoWriteInt(pScript, id);
    CleoSetCondResult(pScript, id != -1);
    return 0;
}

// 0B5C=1,  samp is_player_paused %1d%
static int8 CmdIsPlayerPaused(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CleoSetCondResult(pScript, !IsLocalPlayerId(id) && IsPlayerDefined(id, true) && GetRemotePlayer(id)->IsPaused());
    return 0;
}

// 0B61=0,  samp is_local_player_spawned
static int8 CmdIsMyPlayerSpawned(CRunningScript* pScript)
{
    CLocalPlayer* pLocal = GetLocalPlayer();
    CleoSetCondResult(pScript, pLocal && pLocal->IsActive() && !pLocal->IsWasted());
    return 0;
}

// 0B62=2,  %2d% = samp get_player_special_action %1d%
static int8 CmdGetPlayerSpecialAction(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 action = 0;
    bool bResult = IsPlayerDefined(id, true);
    if (bResult)
    {
        if (IsLocalPlayerId(id))
            action = GetLocalPlayer()->GetSpecialAction();
        else
            action = GetRemotePlayer(id)->GetSpecialAction();
    }
    CleoWriteInt(pScript, action);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B64=1,  samp is_player_npc %1d%
static int8 CmdIsPlayerNpc(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CPlayerPool* pPool = GetPlayerPool();
    CleoSetCondResult(pScript, pPool && !IsLocalPlayerId(id) && IsPlayerDefined(id, false) && pPool->IsNPC((uint16)id));
    return 0;
}

// 0B65=2,  %2d% = samp get_player_score %1d%
static int8 CmdGetPlayerScore(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CPlayerPool* pPool = GetPlayerPool();
    int32 score = 0;
    bool bResult = IsPlayerDefined(id, false);
    if (bResult)
    {
        if (pNetGame->GetGameState() == GAMESTATE_CONNECTED)
            pNetGame->UpdatePlayerScoresAndPings();
        score = IsLocalPlayerId(id) ? pPool->GetLocalPlayerScore() : pPool->GetPlayerScore((uint16)id);
    }
    CleoWriteInt(pScript, score);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C8A=2,  %2d% = samp get_max_player_id streamed_only %1d%
static int8 CmdGetMaxPlayerId(CRunningScript* pScript)
{
    bool bStreamed = CleoReadInt(pScript) != 0;
    int32 maxId = -1;
    CPlayerPool* pPool = GetPlayerPool();
    if (pPool)
    {
        for (int32 id = 0; id < MAX_PLAYERS; id++)
        {
            if (!IsLocalPlayerId(id) && IsPlayerDefined(id, bStreamed))
                maxId = id;
        }
    }
    CleoWriteInt(pScript, maxId);
    CleoSetCondResult(pScript, maxId != -1);
    return 0;
}

// 0C8B=2,%2d% = samp get_player_count streamed_only %1d%
static int8 CmdGetPlayerCount(CRunningScript* pScript)
{
    bool bStreamed = CleoReadInt(pScript) != 0;
    int32 count = 0;
    if (GetPlayerPool())
    {
        for (int32 id = 0; id < MAX_PLAYERS; id++)
        {
            if (!IsLocalPlayerId(id) && IsPlayerDefined(id, bStreamed))
                count++;
        }
    }
    CleoWriteInt(pScript, count);
    return 0;
}

// sync data (0BBA-0BBE): a copy of the remote player's last sync into the script's memory

static int8 StorePlayerData(CRunningScript* pScript, int32 which)
{
    int32 id = CleoReadInt(pScript);
    uint32 address = (uint32)CleoReadInt(pScript);
    CRemotePlayer* pRemote = GetRemotePlayer(id);
    bool bResult = false;
    if (pRemote && address)
    {
        const void* pData = NULL;
        size_t size = 0;
        switch (which)
        {
            case 0:
                pData = &pRemote->m_ofSync;
                size = sizeof(ONFOOT_SYNC_DATA);
                break;
            case 1:
                pData = &pRemote->m_icSync;
                size = sizeof(INCAR_SYNC_DATA);
                break;
            case 2:
                pData = &pRemote->m_psSync;
                size = sizeof(PASSENGER_SYNC_DATA);
                break;
            case 3:
                pData = &pRemote->m_trSync;
                size = sizeof(TRAILER_SYNC_DATA);
                break;
            case 4:
                pData = &pRemote->m_aimSync;
                size = sizeof(AIM_SYNC_DATA);
                break;
        }
        size_t available;
        if (uint8* pDest = ScriptMemoryGet(address, size, &available, true))
        {
            if (available >= size)
            {
                memcpy(pDest, pData, size);
                bResult = true;
            }
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BBA=2,  samp store_player_onfoot_data %1d% to %2d%
static int8 CmdStoreOnFootData(CRunningScript* pScript)
{
    return StorePlayerData(pScript, 0);
}

// 0BBB=2,  samp store_player_incar_data %1d% to %2d%
static int8 CmdStoreInCarData(CRunningScript* pScript)
{
    return StorePlayerData(pScript, 1);
}

// 0BBC=2,  samp store_player_passenger_data %1d% to %2d%
static int8 CmdStorePassengerData(CRunningScript* pScript)
{
    return StorePlayerData(pScript, 2);
}

// 0BBD=2,  samp store_player_trailer_data %1d% to %2d%
static int8 CmdStoreTrailerData(CRunningScript* pScript)
{
    return StorePlayerData(pScript, 3);
}

// 0BBE=2,  samp store_player_aim_data %1d% to %2d%
static int8 CmdStoreAimData(CRunningScript* pScript)
{
    return StorePlayerData(pScript, 4);
}

// sends: a packet id and the script's struct as it lies in its memory

static int8 SendSyncData(CRunningScript* pScript, uint8 packetId, size_t size, PacketReliability reliability, char channel)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    size_t available;
    uint8* pData = address ? ScriptMemoryGet(address, size, &available) : NULL;
    if (!pData || available < size)
        return 0;
    RakNet::BitStream bs;
    bs.Write(packetId);
    bs.Write((const char*)pData, (int)size);
    SendPacket(&bs, HIGH_PRIORITY, reliability, channel);
    return 0;
}

// 0BC0=1,samp send_onfoot_data %1d%
static int8 CmdSendOnFootData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_PLAYER_SYNC, sizeof(ONFOOT_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC1=1,samp send_incar_data %1d%
static int8 CmdSendInCarData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_VEHICLE_SYNC, sizeof(INCAR_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC2=1,samp send_passenger_data %1d%
static int8 CmdSendPassengerData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_PASSENGER_SYNC, sizeof(PASSENGER_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC3=1,samp send_aim_data %1d%
static int8 CmdSendAimData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_AIM_SYNC, sizeof(AIM_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC4=1,samp send_bullet_data %1d%
static int8 CmdSendBulletData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_BULLET_SYNC, sizeof(BULLET_SYNC_DATA), UNRELIABLE_SEQUENCED, 0);
}

// 0BC5=1,samp send_trailer_data %1d%
static int8 CmdSendTrailerData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_TRAILER_SYNC, sizeof(TRAILER_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC6=1,samp send_unoccupied_data %1d%
static int8 CmdSendUnoccupiedData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_UNOCCUPIED_SYNC, sizeof(UNOCCUPIED_SYNC_DATA), UNRELIABLE_SEQUENCED, 1);
}

// 0BC7=1,samp send_spectator_data %1d%
static int8 CmdSendSpectatorData(CRunningScript* pScript)
{
    return SendSyncData(pScript, ID_NET_SPECTATOR_SYNC, sizeof(SPECTATOR_SYNC_DATA), UNRELIABLE, 1);
}

// 0BBF=1,samp send_rcon_command %1d%
static int8 CmdSendRconCommand(CRunningScript* pScript)
{
    std::string command = ReadString(pScript);
    RakNet::BitStream bs;
    bs.Write((uint8)ID_NET_RCON_COMMAND);
    bs.Write((uint32)command.size());
    bs.Write(command.c_str(), (int)command.size());
    SendPacket(&bs, HIGH_PRIORITY, RELIABLE, 0);
    return 0;
}

// 0BC8=2,samp send_click_player %1d% source %2d%
static int8 CmdSendClickPlayer(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    RakNet::BitStream bs;
    bs.Write((uint16)ScriptParams[0]);
    bs.Write((uint8)ScriptParams[1]);
    SendRpc(RPC_ClickPlayer, &bs);
    return 0;
}

// 0BC9=4,samp send_dialog_response id %1d% button %2d% listitem %3d% input %4d%
static int8 CmdSendDialogResponse(CRunningScript* pScript)
{
    pScript->CollectParameters(3);
    int32 dialogId = ScriptParams[0];
    int32 button = ScriptParams[1];
    int32 listItem = ScriptParams[2];
    std::string input = ReadString(pScript);
    uint8 length = (uint8)SDL_min(input.size(), (size_t)255);
    RakNet::BitStream bs;
    bs.Write((uint16)dialogId);
    bs.Write((uint8)button);
    bs.Write((uint16)listItem);
    bs.Write(length);
    bs.Write(input.c_str(), length);
    SendRpc(RPC_DialogResponse, &bs);
    return 0;
}

// 0BCA=1,samp send_click_textdraw %1d%
static int8 CmdSendClickTextDraw(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream bs;
    bs.Write((uint16)id);
    SendRpc(RPC_ClickTextDraw, &bs);
    return 0;
}

// 0BCB=4,samp send_give_damage_to_player %1d% damage %2d% weapon %3d% bodypart %4d%
static int8 CmdSendGiveDamage(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendGiveDamage((uint16)ScriptParams[0], *(float*)&ScriptParams[1], ScriptParams[2], ScriptParams[3]);
    return 0;
}

// 0BCC=4,samp send_take_damage_from_player %1d% damage %2d% weapon %3d% bodypart %4d%
static int8 CmdSendTakeDamage(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendTakeDamage((uint16)ScriptParams[0], *(float*)&ScriptParams[1], ScriptParams[2], ScriptParams[3]);
    return 0;
}

// 0BCD=9,samp send_edit_object playerobject %1d% objectid %2d% response %3d% pos %4d% %5d% %6d% rot %7d% %8d% %9d%
static int8 CmdSendEditObject(CRunningScript* pScript)
{
    pScript->CollectParameters(9);
    RakNet::BitStream bs;
    bs.Write(ScriptParams[0] != 0);
    bs.Write((uint16)ScriptParams[1]);
    bs.Write((uint32)ScriptParams[2]);
    for (int32 i = 3; i < 9; i++)
        bs.Write(*(float*)&ScriptParams[i]);
    SendRpc(RPC_EditObject, &bs);
    return 0;
}

// 0BCE=13,samp send_edit_attached_object response %1d% index %2d% model %3d% bone %4d% offset %5d% %6d% %7d% rot %8d% %9d% %10d% scale %11d% %12d% %13d%
static int8 CmdSendEditAttachedObject(CRunningScript* pScript)
{
    pScript->CollectParameters(13);
    RakNet::BitStream bs;
    bs.Write((uint32)ScriptParams[0]);
    bs.Write((uint32)ScriptParams[1]);
    // samp's attached object: model, bone, offset, rotation, scale, two colours sampfuncs leaves at 0
    bs.Write((uint32)ScriptParams[2]);
    bs.Write((uint32)ScriptParams[3]);
    for (int32 i = 4; i < 13; i++)
        bs.Write(*(float*)&ScriptParams[i]);
    bs.Write((uint32)0);
    bs.Write((uint32)0);
    SendRpc(RPC_EditAttachedObject, &bs);
    return 0;
}

// 0BCF=1,samp send_interior_change %1d%
static int8 CmdSendInteriorChange(CRunningScript* pScript)
{
    int32 interior = CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendInteriorChange((uint8)interior);
    return 0;
}

// 0BD0=0,samp send_request_spawn
static int8 CmdSendRequestSpawn(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->RequestSpawn();
    return 0;
}

// 0BD1=1,samp send_pickedup_pickup %1d%
static int8 CmdSendPickedUpPickup(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream bs;
    bs.Write(id);
    SendRpc(RPC_PickedUpPickup, &bs);
    return 0;
}

// 0BD2=1,samp send_menu_select_row %1d%
static int8 CmdSendMenuSelectRow(CRunningScript* pScript)
{
    int32 row = CleoReadInt(pScript);
    RakNet::BitStream bs;
    bs.Write((uint8)row);
    SendRpc(RPC_MenuSelect, &bs, HIGH_PRIORITY, RELIABLE);
    return 0;
}

// 0BD3=0,samp send_menu_quit
static int8 CmdSendQuitMenu(CRunningScript* pScript)
{
    RakNet::BitStream bs;
    SendRpc(RPC_MenuQuit, &bs, HIGH_PRIORITY, RELIABLE);
    return 0;
}

// 0BD4=1,samp send_vehicle_destroyed %1d%
static int8 CmdSendCarDestroyed(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream bs;
    bs.Write((uint16)id);
    SendRpc(RPC_VehicleDestroyed, &bs, HIGH_PRIORITY, RELIABLE_SEQUENCED);
    return 0;
}

// forced syncs (0C81-0C88): the local player's sends, now

// 0C81=1,samp force_vehicle_sync %1d%
static int8 CmdForceDrivingSync(CRunningScript* pScript)
{
    CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendInCarFullSyncData();
    return 0;
}

// 0C82=2,samp force_unoccupied_sync_id %1d% seat %2d%
static int8 CmdForceUnoccupiedSync(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendUnoccupiedData((uint16)ScriptParams[0], (uint8)ScriptParams[1]);
    return 0;
}

// 0C83=0,samp force_onfoot_sync
static int8 CmdForceOnFootSync(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendOnFootFullSyncData();
    return 0;
}

// 0C84=0,samp force_aim_sync
static int8 CmdForceAimSync(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendAimSyncData();
    return 0;
}

// 0C85=1,samp force_trailer_sync %1d%
static int8 CmdForceTrailerSync(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendTrailerData((uint16)id);
    return 0;
}

// 0C86=2,samp force_passenger_sync_id %1d% seat %2d%
static int8 CmdForcePassengerSync(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendPassengerFullSyncData();
    return 0;
}

// 0C87=0,samp force_stats_sync
static int8 CmdForceStatsSync(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->SendStatsUpdate();
    return 0;
}

// 0C88=0,samp force_weapons_sync
static int8 CmdForceWeaponsSync(CRunningScript* pScript)
{
    if (CLocalPlayer* pLocal = GetLocalPlayer())
        pLocal->UpdateWeapons();
    return 0;
}

// server

// 0B38=2,samp connect_to_server %1d% port %2d%
static int8 CmdConnect(CRunningScript* pScript)
{
    std::string host = ReadString(pScript);
    int32 port = CleoReadInt(pScript);
    if (pNetGame)
        pNetGame->Reconnect(host.c_str(), port);
    return 0;
}

// 0B39=2,samp get_current_server_address %1d% port %2d%
static int8 CmdGetServerAddress(CRunningScript* pScript)
{
    CleoWriteString(pScript, pNetGame ? pNetGame->GetHostOrIp() : "");
    CleoWriteInt(pScript, pNetGame ? pNetGame->GetPort() : 0);
    return 0;
}

// 0B3A=1,samp get_current_server_name %1d%
static int8 CmdGetServerName(CRunningScript* pScript)
{
    WriteUtf8String(pScript, pNetGame ? pNetGame->GetHostName() : "");
    return 0;
}

// 0B4F=1,%1d% = samp get_gamestate
static int8 CmdGetGameState(CRunningScript* pScript)
{
    CleoWriteInt(pScript, pNetGame ? ToSfGameState(pNetGame->GetGameState()) : 0);
    return 0;
}

// dialogs

// the last client side dialog's response (0B3C)
static int32 s_nDialogResponseId = -1;
static int32 s_nDialogResponseButton;
static int32 s_nDialogResponseListItem;
static char s_szDialogResponseInput[MAX_TEXT];
static bool s_bDialogResponded;

static void OnClientDialogResponse(uint16 id, uint8 button, uint16 listItem, const char* pInput)
{
    s_nDialogResponseId = (int16)id;
    s_nDialogResponseButton = button;
    s_nDialogResponseListItem = (int16)listItem;
    SDL_strlcpy(s_szDialogResponseInput, FromUtf8(pInput ? pInput : "").c_str(), sizeof(s_szDialogResponseInput));
    s_bDialogResponded = true;
}

// 0B3B=6,samp show_dialog id %1d% caption %2d% text %3d% button1 %4d% button2 %5d% style %6d%
static int8 CmdShowDialog(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    std::string caption = ReadString(pScript);
    std::string text = ReadString(pScript);
    std::string button1 = ReadString(pScript);
    std::string button2 = ReadString(pScript);
    int32 style = CleoReadInt(pScript);
    if (pDialog)
        pDialog->Show(id, style, ToUtf8(caption.c_str()).c_str(), ToUtf8(text.c_str()).c_str(), ToUtf8(button1.c_str()).c_str(), ToUtf8(button2.c_str()).c_str(), false);
    return 0;
}

// 0B3C=4,  samp is_dialog_responded %1d% button %2d% list_item %3d% input %4d%
static int8 CmdHasDialogResponded(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    bool bResult = id == s_nDialogResponseId && s_bDialogResponded;
    CleoWriteInt(pScript, s_nDialogResponseButton);
    CleoWriteInt(pScript, s_nDialogResponseListItem);
    CleoWriteString(pScript, s_szDialogResponseInput);
    if (bResult)
        s_bDialogResponded = false;
    CleoSetCondResult(pScript, bResult);
    return 0;
}

static bool IsListDialog()
{
    return pDialog && pDialog->m_pList && (pDialog->m_nType == DIALOG_STYLE_LIST || pDialog->m_nType == DIALOG_STYLE_TABLIST || pDialog->m_nType == DIALOG_STYLE_TABLIST_HEADERS);
}

static bool IsInputDialog()
{
    return pDialog && pDialog->m_pInput && (pDialog->m_nType == DIALOG_STYLE_INPUT || pDialog->m_nType == DIALOG_STYLE_PASSWORD);
}

// 0B47=1,  samp close_current_dialog_with_button %1d%
static int8 CmdCloseDialogWithButton(CRunningScript* pScript)
{
    int32 button = CleoReadInt(pScript);
    if (pDialog)
        pDialog->Close((char)button);
    CleoSetCondResult(pScript, pDialog != NULL);
    return 0;
}

// 0B48=1,  %1d% = samp get_current_dialog_list_item
static int8 CmdGetDialogListItem(CRunningScript* pScript)
{
    int32 item = -1;
    if (IsListDialog())
        item = pDialog->m_pList->GetSelectedIndex(-1);
    CleoWriteInt(pScript, item);
    CleoSetCondResult(pScript, item != -1);
    return 0;
}

// 0B49=1,  samp set_current_dialog_list_item %1d%
static int8 CmdSelectDialogListItem(CRunningScript* pScript)
{
    int32 item = CleoReadInt(pScript);
    bool bResult = IsListDialog();
    if (bResult)
        pDialog->m_pList->SelectItem(item);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B4A=1,  %1d% = samp get_current_dialog_input_text
static int8 CmdGetDialogEditboxText(CRunningScript* pScript)
{
    bool bResult = IsInputDialog();
    CleoWriteString(pScript, bResult ? FromUtf8(pDialog->m_pInput->GetText()).c_str() : "");
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B4B=1,  samp set_current_dialog_input_text %1d%
static int8 CmdSetDialogEditboxText(CRunningScript* pScript)
{
    std::string text = ReadString(pScript);
    bool bResult = IsInputDialog();
    if (bResult)
        pDialog->m_pInput->SetText(ToUtf8(text.c_str()).c_str(), false);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B4C=1,  samp is_dialog_active %1d%
static int8 CmdIsDialogActive(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CleoSetCondResult(pScript, pDialog && pDialog->IsActive() && (id == -1 || pDialog->m_nId == id));
    return 0;
}

// 0B4D=1,  %1d% = samp get_current_dialog_type
static int8 CmdGetDialogStyle(CRunningScript* pScript)
{
    CleoWriteInt(pScript, pDialog ? pDialog->m_nType : -1);
    CleoSetCondResult(pScript, pDialog != NULL);
    return 0;
}

// 0B4E=1,  %1d% = samp get_current_dialog_id
static int8 CmdGetDialogId(CRunningScript* pScript)
{
    CleoWriteInt(pScript, pDialog ? pDialog->m_nId : -1);
    CleoSetCondResult(pScript, pDialog != NULL);
    return 0;
}

// 0B54=1,  %1d% = samp get_current_dialog_list_items_count
static int8 CmdGetDialogListItemsCount(CRunningScript* pScript)
{
    int32 count = IsListDialog() ? pDialog->m_pList->items.GetSize() : -1;
    CleoWriteInt(pScript, count);
    CleoSetCondResult(pScript, count != -1);
    return 0;
}

// 0B5B=2,  %2d% = samp get_current_dialog_list_item_text %1d%
static int8 CmdGetDialogListItemText(CRunningScript* pScript)
{
    int32 item = CleoReadInt(pScript);
    DXUTListBoxItemDL* pItem = IsListDialog() ? pDialog->m_pList->GetItem(item) : NULL;
    if (pItem)
        CleoWriteString(pScript, FromUtf8(pItem->text).c_str());
    else
        CleoSkipArgs(pScript, 1);
    CleoSetCondResult(pScript, pItem != NULL);
    return 0;
}

// 0BD7=1,samp get_dialog_text %1d%
static int8 CmdGetDialogContent(CRunningScript* pScript)
{
    if (pDialog && pDialog->m_szText)
        WriteUtf8String(pScript, pDialog->m_szText);
    else
        CleoSkipArgs(pScript, 1);
    return 0;
}

// 0BD8=1,samp get_dialog_caption %1d%
static int8 CmdGetDialogTitle(CRunningScript* pScript)
{
    if (pDialog)
        WriteUtf8String(pScript, pDialog->m_szTitle);
    else
        CleoSkipArgs(pScript, 1);
    return 0;
}

// 0BD9=1,samp set_dialog_clientside %1d%
static int8 CmdSetDialogClientside(CRunningScript* pScript)
{
    int32 bClientside = CleoReadInt(pScript);
    if (pDialog)
        pDialog->m_bServerSide = bClientside == 0;
    return 0;
}

// 0BDA=0,  samp is_dialog_clientside
static int8 CmdIsDialogClientside(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, pDialog && !pDialog->m_bServerSide);
    return 0;
}

// objects and pickups

// 0B50=2,  %2d% = samp get_object_handle_by_id %1d%
static int8 CmdGetObjectById(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CNetObjectPool* pPool = pNetGame ? pNetGame->GetObjectPool() : NULL;
    int32 handle = 0;
    if (pPool && id >= 0 && id < MAX_OBJECTS && pPool->GetSlotState((uint16)id))
    {
        if (CObject* pObject = pPool->GetAt((uint16)id))
            handle = CPools::GetObjectPool().GetIndex(pObject);
    }
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

// 0B51=2,  %2d% = samp get_pickup_handle_by_id %1d%
static int8 CmdGetPickupById(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CPickupPool* pPool = pNetGame ? pNetGame->GetPickupPool() : NULL;
    int32 handle = pPool && id >= 0 && id < MAX_PICKUPS ? pPool->GetHandle(id) : 0;
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

// 0B52=2,  %2d% = samp get_object_id_by_handle %1d%
static int8 CmdGetObjectId(CRunningScript* pScript)
{
    CObject* pObject = CPools::GetObjectPool().GetAt(CleoReadInt(pScript));
    CNetObjectPool* pPool = pNetGame ? pNetGame->GetObjectPool() : NULL;
    int32 id = -1;
    if (pObject && pPool)
    {
        uint16 found = pPool->FindIDFromGtaPtr((CEntity*)pObject);
        if (found != 0xffff)
            id = found;
    }
    CleoWriteInt(pScript, id);
    CleoSetCondResult(pScript, id != -1);
    return 0;
}

// 0B53=2,  %2d% = samp get_pickup_id_by_handle %1d%
static int8 CmdGetPickupId(CRunningScript* pScript)
{
    int32 handle = CleoReadInt(pScript);
    CPickupPool* pPool = pNetGame ? pNetGame->GetPickupPool() : NULL;
    int32 id = -1;
    if (pPool && handle)
    {
        for (int32 i = 0; i < MAX_PICKUPS; i++)
        {
            if (pPool->GetHandle(i) == handle)
            {
                id = i;
                break;
            }
        }
    }
    CleoWriteInt(pScript, id);
    CleoSetCondResult(pScript, id != -1);
    return 0;
}

// screen and cursor

// 0B55=5,  convert_3d_coords %1d% %2d% %3d% to_screen %4d% %5d%
static int8 CmdWorldToScreen(CRunningScript* pScript)
{
    pScript->CollectParameters(3);
    rw::V3d in = {*(float*)&ScriptParams[0], *(float*)&ScriptParams[1], *(float*)&ScriptParams[2]};
    rw::V3d out = {0.0f, 0.0f, 0.0f};
    float scaleX, scaleY;
    bool bResult = CSprite::CalcScreenCoors(in, &out, &scaleX, &scaleY, false, false);
    CleoWriteInt(pScript, (int32)out.x);
    CleoWriteInt(pScript, (int32)out.y);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B56=2,set_game_key %1d% state %2d%
static int8 CmdSetButton(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    // the pad's NewState, as sampfuncs wrote it at 0xB73458
    if (ScriptParams[0] >= 0 && ScriptParams[0] < (int32)(sizeof(CControllerState) / sizeof(int16)))
        ((int16*)&CPad::GetPad(0)->NewState)[ScriptParams[0]] = (int16)ScriptParams[1];
    return 0;
}

// 0B5A=2,get_screen_resolution %1d% %2d%
static int8 CmdGetScreenResolution(CRunningScript* pScript)
{
    CleoWriteInt(pScript, RsGlobal.screenWidth);
    CleoWriteInt(pScript, RsGlobal.screenHeight);
    return 0;
}

// 0B5D=1,samp toggle_cursor %1d%
static int8 CmdSetCursorVisibility(CRunningScript* pScript)
{
    bool bVisible = CleoReadInt(pScript) != 0;
    GuiSetCursorMode(bVisible ? 3 : 0, !bVisible);
    return 0;
}

// 0B5E=2,get_cursor_pos %1d% %2d%
static int8 CmdGetCursorCoords(CRunningScript* pScript)
{
    POINT point;
    GuiGetCursorPos(&point);
    // gui coordinates are the render's
    CleoWriteInt(pScript, (int32)(point.x * RsGlobal.screenWidth / SDL_max(GuiScreenWidth(), 1)));
    CleoWriteInt(pScript, (int32)(point.y * RsGlobal.screenHeight / SDL_max(GuiScreenHeight(), 1)));
    return 0;
}

// 0B5F=4,convert_screen_coords %1d% %2d% to_game_screen %3d% %4d%
static int8 CmdWindowToGameScreen(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    int32 x = ScriptParams[0];
    int32 y = ScriptParams[1];
    CleoWriteFloat(pScript, 640.0f / RsGlobal.screenWidth * x);
    CleoWriteFloat(pScript, 448.0f / RsGlobal.screenHeight * y);
    return 0;
}

// 0B60=4,convert_game_screen_coords %1d% %2d% to_screen %3d% %4d%
static int8 CmdGameToWindowScreen(CRunningScript* pScript)
{
    pScript->CollectParameters(2);
    float x = *(float*)&ScriptParams[0];
    float y = *(float*)&ScriptParams[1];
    CleoWriteInt(pScript, (int32)(RsGlobal.screenWidth / 640.0f * x));
    CleoWriteInt(pScript, (int32)(RsGlobal.screenHeight / 448.0f * y));
    return 0;
}

// 0B8F=6,convert_screen_coords %1d% %2d% depth %3d% to_3d %4d% %5d% %6d%
static int8 CmdScreenToWorld(CRunningScript* pScript)
{
    pScript->CollectParameters(3);
    float x = (float)ScriptParams[0];
    float y = (float)ScriptParams[1];
    float depth = *(float*)&ScriptParams[2];
    // CalcScreenCoors backwards: the view space point, through the inverse view matrix
    CVector view(x * depth / RsGlobal.screenWidth, y * depth / RsGlobal.screenHeight, depth);
    CMatrix inverse;
    Invert(TheCamera.GetViewMatrix(), inverse);
    CVector world = inverse * view;
    CleoWriteFloat(pScript, world.x);
    CleoWriteFloat(pScript, world.y);
    CleoWriteFloat(pScript, world.z);
    return 0;
}

// 0B8C=0,  samp is_cursor_active
static int8 CmdIsCursorActive(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, GuiGetCursorMode() != 0);
    return 0;
}

// 0B8D=1,samp set_cursor_mode %1d%
static int8 CmdSetCursorMode(CRunningScript* pScript)
{
    int32 mode = CleoReadInt(pScript);
    GuiSetCursorMode(mode, mode >= 1 && mode <= 4);
    return 0;
}

// 0B8E=1,  %1d% = samp get_cursor_mode
static int8 CmdGetCursorMode(CRunningScript* pScript)
{
    int32 mode = GuiGetCursorMode();
    CleoWriteInt(pScript, mode);
    CleoSetCondResult(pScript, mode != 0);
    return 0;
}

// colours

// 0B66=5,get_argb %1d% %2d% %3d% %4d% %5d%
static int8 CmdHexToArgb(CRunningScript* pScript)
{
    uint32 color = (uint32)CleoReadInt(pScript);
    CleoWriteInt(pScript, color >> 24);
    CleoWriteInt(pScript, (color >> 16) & 0xff);
    CleoWriteInt(pScript, (color >> 8) & 0xff);
    CleoWriteInt(pScript, color & 0xff);
    return 0;
}

// 0B67=5,%5d% = argb %1d% %2d% %3d% %4d%
static int8 CmdArgbToHex(CRunningScript* pScript)
{
    pScript->CollectParameters(4);
    uint32 color = ((uint32)(uint8)ScriptParams[0] << 24) | ((uint32)(uint8)ScriptParams[1] << 16) | ((uint32)(uint8)ScriptParams[2] << 8) | (uint8)ScriptParams[3];
    CleoWriteInt(pScript, (int32)color);
    return 0;
}

// chat

static CChatWindow::ChatEntry* GetChatEntry(int32 line)
{
    return pChatWindow && line >= 0 && line < SAMP_MAX_CHAT_LINES ? &pChatWindow->m_entry[line] : NULL;
}

// 0B74=5,  samp set_chat_string %1d% text %2d% prefix %3d% color_t %4d% color_p %5d%
static int8 CmdSetChatLine(CRunningScript* pScript)
{
    CChatWindow::ChatEntry* pEntry = GetChatEntry(CleoReadInt(pScript));
    if (!pEntry)
    {
        CleoSkipArgs(pScript, 4);
        CleoSetCondResult(pScript, false);
        return 0;
    }
    std::string text = ToUtf8(ReadString(pScript).c_str());
    std::string prefix = ToUtf8(ReadString(pScript).c_str());
    pEntry->textColor = (uint32)CleoReadInt(pScript);
    pEntry->prefixColor = (uint32)CleoReadInt(pScript);
    Utf8Copy(pEntry->text, sizeof(pEntry->text), text.c_str(), CChatWindow::MAX_MESSAGE_LENGTH);
    Utf8Copy(pEntry->prefix, sizeof(pEntry->prefix), prefix.c_str(), 24);
    pChatWindow->m_nContentVersion++;
    CleoSetCondResult(pScript, true);
    return 0;
}

// 0B75=5,  samp get_chat_string %1d% text %2d% prefix %3d% color_t %4d% color_p %5d%
static int8 CmdGetChatLine(CRunningScript* pScript)
{
    CChatWindow::ChatEntry* pEntry = GetChatEntry(CleoReadInt(pScript));
    if (!pEntry)
    {
        CleoSkipArgs(pScript, 4);
        CleoSetCondResult(pScript, false);
        return 0;
    }
    WriteUtf8String(pScript, pEntry->text);
    WriteUtf8String(pScript, pEntry->prefix);
    CleoWriteInt(pScript, (int32)pEntry->textColor);
    CleoWriteInt(pScript, (int32)pEntry->prefixColor);
    CleoSetCondResult(pScript, true);
    return 0;
}

// 0B76=1,samp set_chat_input_text %1d%
static int8 CmdSetChatInputText(CRunningScript* pScript)
{
    std::string text = ReadString(pScript);
    if (pCmdWindow && pCmdWindow->m_pEditbox)
        pCmdWindow->m_pEditbox->SetText(ToUtf8(text.c_str()).c_str(), false);
    return 0;
}

// 0B77=1,  %1d% = samp get_chat_input_text
static int8 CmdGetChatInputText(CRunningScript* pScript)
{
    bool bResult = pCmdWindow && pCmdWindow->m_pEditbox;
    CleoWriteString(pScript, bResult ? FromUtf8(pCmdWindow->m_pEditbox->GetText()).c_str() : "");
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B78=-1,sampfuncs_log %1d%
static int8 CmdLogToConsole(CRunningScript* pScript)
{
    std::string text = ReadFormatted(pScript);
    CLog::Print("%s", ToUtf8(text.c_str()).c_str());
    return 0;
}

// 0B79=1,samp toggle_chat_input %1d%
static int8 CmdSetChatInputVisibility(CRunningScript* pScript)
{
    bool bVisible = CleoReadInt(pScript) != 0;
    if (pCmdWindow)
    {
        if (bVisible)
            pCmdWindow->Open();
        else
            pCmdWindow->Close();
    }
    return 0;
}

// 0BD5=0,  samp is_scoreboard_open
static int8 CmdIsScoreboardVisible(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, pScoreBoard && pScoreBoard->m_bToggle);
    return 0;
}

// 0BD6=1,samp toggle_scoreboard %1d%
static int8 CmdSetScoreboardVisibility(CRunningScript* pScript)
{
    bool bVisible = CleoReadInt(pScript) != 0;
    if (pScoreBoard)
    {
        if (bVisible)
            pScoreBoard->Enable();
        else
            pScoreBoard->Close(true);
    }
    return 0;
}

// 0BDB=0,  samp is_chat_visible
static int8 CmdIsChatVisible(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, pChatWindow && pChatWindow->GetMode() != CHAT_WINDOW_MODE_OFF);
    return 0;
}

// 0BDC=1,%1d% = samp get_chat_display_mode
static int8 CmdGetChatDisplayMode(CRunningScript* pScript)
{
    CleoWriteInt(pScript, pChatWindow ? pChatWindow->GetMode() : 0);
    return 0;
}

// 0BDD=1,samp set_chat_display_mode %1d%
static int8 CmdSetChatDisplayMode(CRunningScript* pScript)
{
    int32 mode = CleoReadInt(pScript);
    if (pChatWindow && mode >= CHAT_WINDOW_MODE_OFF && mode <= CHAT_WINDOW_MODE_FULL)
    {
        pChatWindow->m_nMode = mode;
        pChatWindow->m_nContentVersion++;
    }
    return 0;
}

// sampfuncs' names of samp's rpcs and packets (0BF8, 0BF9)

struct tNetName
{
    uint8 id;
    const char* pName;
};

static const tNetName s_aRpcNames[] = {
    {23, "ClickPlayer"},
    {25, "ClientJoin"},
    {26, "EnterVehicle"},
    {27, "EnterEditObject"},
    {31, "ScriptCash"},
    {50, "ServerCommand"},
    {52, "Spawn"},
    {53, "Death"},
    {54, "NPCJoin"},
    {62, "DialogResponse"},
    {83, "ClickTextDraw"},
    {96, "ScmEvent"},
    {97, "WeaponPickupDestroy"},
    {101, "Chat"},
    {102, "SrvNetStats"},
    {103, "ClientCheck"},
    {106, "DamageVehicle"},
    {115, "GiveTakeDamage"},
    {116, "EditAttachedObject"},
    {117, "EditObject"},
    {118, "SetInteriorId"},
    {119, "MapMarker"},
    {128, "RequestClass"},
    {129, "RequestSpawn"},
    {131, "PickedUpPickup"},
    {132, "MenuSelect"},
    {136, "VehicleDestroyed"},
    {140, "MenuQuit"},
    {154, "ExitVehicle"},
    {155, "UpdateScoresPingsIPs"},
    {11, "SetPlayerName"},
    {12, "SetPlayerPos"},
    {13, "SetPlayerPosFindZ"},
    {14, "SetPlayerHealth"},
    {15, "TogglePlayerControllable"},
    {16, "PlaySound"},
    {17, "SetPlayerWorldBounds"},
    {18, "GivePlayerMoney"},
    {19, "SetPlayerFacingAngle"},
    {20, "ResetPlayerMoney"},
    {21, "ResetPlayerWeapons"},
    {22, "GivePlayerWeapon"},
    {24, "SetVehicleParamsEx"},
    {28, "CancelEdit"},
    {29, "SetPlayerTime"},
    {30, "ToggleClock"},
    {32, "WorldPlayerAdd"},
    {33, "SetPlayerShopName"},
    {34, "SetPlayerSkillLevel"},
    {35, "SetPlayerDrunkLevel"},
    {36, "Create3DTextLabel"},
    {37, "DisableCheckpoint"},
    {38, "SetRaceCheckpoint"},
    {39, "DisableRaceCheckpoint"},
    {40, "GameModeRestart"},
    {41, "PlayAudioStream"},
    {42, "StopAudioStream"},
    {43, "RemoveBuildingForPlayer"},
    {44, "CreateObject"},
    {45, "SetObjectPos"},
    {46, "SetObjectRot"},
    {47, "DestroyObject"},
    {55, "DeathMessage"},
    {56, "SetPlayerMapIcon"},
    {57, "RemoveVehicleComponent"},
    {58, "Update3DTextLabel"},
    {59, "ChatBubble"},
    {60, "UpdateGameTimer"},
    {61, "ShowDialog"},
    {63, "DestroyPickup"},
    {65, "LinkVehicleToInterior"},
    {66, "SetPlayerArmour"},
    {67, "SetPlayerArmedWeapon"},
    {68, "SetSpawnInfo"},
    {69, "SetPlayerTeam"},
    {70, "PutPlayerInVehicle"},
    {71, "RemovePlayerFromVehicle"},
    {72, "SetPlayerColor"},
    {73, "DisplayGameText"},
    {74, "ForceClassSelection"},
    {75, "AttachObjectToPlayer"},
    {76, "InitMenu"},
    {77, "ShowMenu"},
    {78, "HideMenu"},
    {79, "CreateExplosion"},
    {80, "ShowPlayerNameTagForPlayer"},
    {81, "AttachCameraToObject"},
    {82, "InterpolateCamera"},
    {84, "SetObjectMaterial"},
    {85, "GangZoneStopFlash"},
    {86, "ApplyAnimation"},
    {87, "ClearAnimations"},
    {88, "SetPlayerSpecialAction"},
    {89, "SetPlayerFightingStyle"},
    {90, "SetPlayerVelocity"},
    {91, "SetVehicleVelocity"},
    {93, "ClientMessage"},
    {94, "SetWorldTime"},
    {95, "CreatePickup"},
    {99, "MoveObject"},
    {104, "EnableStuntBonusForPlayer"},
    {105, "TextDrawSetString"},
    {107, "SetCheckpoint"},
    {108, "GangZoneCreate"},
    {112, "PlayCrimeReport"},
    {113, "SetPlayerAttachedObject"},
    {120, "GangZoneDestroy"},
    {121, "GangZoneFlash"},
    {122, "StopObject"},
    {123, "SetNumberPlate"},
    {124, "TogglePlayerSpectating"},
    {126, "PlayerSpectatePlayer"},
    {127, "PlayerSpectateVehicle"},
    {133, "SetPlayerWantedLevel"},
    {134, "ShowTextDraw"},
    {135, "TextDrawHideForPlayer"},
    {137, "ServerJoin"},
    {138, "ServerQuit"},
    {139, "InitGame"},
    {144, "RemovePlayerMapIcon"},
    {145, "SetPlayerAmmo"},
    {146, "SetGravity"},
    {147, "SetVehicleHealth"},
    {148, "AttachTrailerToVehicle"},
    {149, "DetachTrailerFromVehicle"},
    {152, "SetWeather"},
    {153, "SetPlayerSkin"},
    {156, "SetPlayerInterior"},
    {157, "SetPlayerCameraPos"},
    {158, "SetPlayerCameraLookAt"},
    {159, "SetVehiclePos"},
    {160, "SetVehicleZAngle"},
    {161, "SetVehicleParamsForPlayer"},
    {162, "SetCameraBehindPlayer"},
    {163, "WorldPlayerRemove"},
    {164, "WorldVehicleAdd"},
    {165, "WorldVehicleRemove"},
    {166, "WorldPlayerDeath"},
};

static const tNetName s_aPacketNames[] = {
    {6, "INTERNAL_PING"},
    {7, "PING"},
    {8, "PING_OPEN_CONNECTIONS"},
    {9, "CONNECTED_PONG"},
    {10, "REQUEST_STATIC_DATA"},
    {11, "CONNECTION_REQUEST"},
    {12, "AUTH_KEY"},
    {14, "BROADCAST_PINGS"},
    {15, "SECURED_CONNECTION_RESPONSE"},
    {16, "SECURED_CONNECTION_CONFIRMATION"},
    {17, "RPC_MAPPING"},
    {19, "SET_RANDOM_NUMBER_SEED"},
    {20, "RPC"},
    {21, "RPC_REPLY"},
    {23, "DETECT_LOST_CONNECTIONS"},
    {24, "OPEN_CONNECTION_REQUEST"},
    {25, "OPEN_CONNECTION_REPLY"},
    {28, "RSA_PUBLIC_KEY_MISMATCH"},
    {29, "CONNECTION_ATTEMPT_FAILED"},
    {30, "NEW_INCOMING_CONNECTION"},
    {31, "NO_FREE_INCOMING_CONNECTIONS"},
    {32, "DISCONNECTION_NOTIFICATION"},
    {33, "CONNECTION_LOST"},
    {34, "CONNECTION_REQUEST_ACCEPTED"},
    {36, "CONNECTION_BANNED"},
    {37, "INVALPASSWORD"},
    {38, "MODIFIED_PACKET"},
    {39, "PONG"},
    {40, "TIMESTAMP"},
    {41, "RECEIVED_STATIC_DATA"},
    {42, "REMOTE_DISCONNECTION_NOTIFICATION"},
    {43, "REMOTE_CONNECTION_LOST"},
    {44, "REMOTE_NEW_INCOMING_CONNECTION"},
    {45, "REMOTE_EXISTING_CONNECTION"},
    {46, "REMOTE_STATIC_DATA"},
    {56, "ADVERTISE_SYSTEM"},
    {207, "PLAYER_SYNC"},
    {208, "MARKERS_SYNC"},
    {209, "UNOCCUPIED_SYNC"},
    {210, "TRAILER_SYNC"},
    {211, "PASSENGER_SYNC"},
    {212, "SPECTATOR_SYNC"},
    {203, "AIM_SYNC"},
    {200, "VEHICLE_SYNC"},
    {201, "RCON_COMMAND"},
    {202, "RCON_RESPONCE"},
    {204, "WEAPONS_UPDATE"},
    {205, "STATS_UPDATE"},
    {206, "BULLET_SYNC"},
};

// 3d texts

static CLabelPool* GetLabelPool()
{
    return pNetGame ? pNetGame->GetLabelPool() : NULL;
}

// sampfuncs takes argb, samp and the label pool rgba
static uint32 ArgbToRgba(uint32 color)
{
    return (color << 8) | (color >> 24);
}

static uint32 RgbaToArgb(uint32 color)
{
    return (color >> 8) | (color << 24);
}

// samp's colours (textdraws) are abgr: red and blue swapped either way
static uint32 SwapRedBlue(uint32 color)
{
    return (color & 0xff00ff00) | ((color >> 16) & 0xff) | ((color & 0xff) << 16);
}

struct tLabelArgs
{
    std::string text;
    uint32 color;
    CVector pos;
    float distance;
    bool bIgnoreWalls;
    int32 player;
    int32 vehicle;
};

static void ReadLabelArgs(CRunningScript* pScript, tLabelArgs* pArgs)
{
    pArgs->text = ReadString(pScript);
    pArgs->color = (uint32)CleoReadInt(pScript);
    pArgs->pos.x = CleoReadFloat(pScript);
    pArgs->pos.y = CleoReadFloat(pScript);
    pArgs->pos.z = CleoReadFloat(pScript);
    pArgs->distance = CleoReadFloat(pScript);
    pArgs->bIgnoreWalls = CleoReadInt(pScript) != 0;
    pArgs->player = CleoReadInt(pScript);
    pArgs->vehicle = CleoReadInt(pScript);
}

static bool CreateLabel(int32 id, const tLabelArgs& args)
{
    CLabelPool* pPool = GetLabelPool();
    if (!pPool || id < 0 || id >= SAMP_MAX_LABELS)
        return false;
    pPool->New((uint16)id, ToUtf8(args.text.c_str()).c_str(), ArgbToRgba(args.color), args.pos, args.distance, !args.bIgnoreWalls, (uint16)args.player, (uint16)args.vehicle);
    return pPool->GetSlotState((uint16)id);
}

// 0B44=10,samp %10d% = create_3d_text %1s% color %2d% at %3d% %4d% %5d% dist %6d% ignore_walls %7d% player_id %8d% vehicle_id %9d%
static int8 CmdCreateLabel(CRunningScript* pScript)
{
    tLabelArgs args;
    ReadLabelArgs(pScript, &args);
    int32 id = -1;
    // from the top down, away from the server's
    if (CLabelPool* pPool = GetLabelPool())
    {
        for (int32 i = SAMP_MAX_LABELS - 1; i >= 0; i--)
        {
            if (!pPool->GetSlotState((uint16)i))
            {
                id = CreateLabel(i, args) ? i : -1;
                break;
            }
        }
    }
    CleoWriteInt(pScript, id);
    CleoSetCondResult(pScript, id != -1);
    return 0;
}

// 0B45=1,samp destroy_3d_text %1d%
static int8 CmdDeleteLabel(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CLabelPool* pPool = GetLabelPool();
    CleoSetCondResult(pScript, pPool && id >= 0 && id < SAMP_MAX_LABELS && pPool->Delete((uint16)id));
    return 0;
}

// 0B46=1,samp is_3d_text_exists %1d%
static int8 CmdDoesLabelExist(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CLabelPool* pPool = GetLabelPool();
    CleoSetCondResult(pScript, pPool && id >= 0 && id < SAMP_MAX_LABELS && pPool->GetSlotState((uint16)id));
    return 0;
}

// 0C45=10,samp create_3d_text_with_id %1d% text %2d% color %3d% position %4d% %5d% %6d% distance %7d% ignore_walls %8d% player_id %9d% vehicle_id %10d%
static int8 CmdCreateLabelWithId(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    tLabelArgs args;
    ReadLabelArgs(pScript, &args);
    CreateLabel(id, args);
    return 0;
}

// 0C46=10,samp get_3d_text_info_by_id %1d% text %2d% color %3d% position %4d% %5d% %6d% distance %7d% ignore_walls %8d% player_id %9d% vehicle_id %10d%
static int8 CmdGetLabelParams(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    CLabelPool* pPool = GetLabelPool();
    TEXT_LABELS* pLabel = pPool && id >= 0 && id < SAMP_MAX_LABELS ? pPool->GetAt((uint16)id) : NULL;
    if (!pLabel)
    {
        CleoSkipArgs(pScript, 9);
        CleoSetCondResult(pScript, false);
        return 0;
    }
    CleoWriteInt(pScript, (int32)StringPointer(FromUtf8(pLabel->text ? pLabel->text : "").c_str()));
    // as samp keeps it
    CleoWriteInt(pScript, (int32)ArgbToRgba(pLabel->color));
    CleoWriteFloat(pScript, pLabel->pos.x);
    CleoWriteFloat(pScript, pLabel->pos.y);
    CleoWriteFloat(pScript, pLabel->pos.z);
    CleoWriteFloat(pScript, pLabel->drawDistance);
    CleoWriteInt(pScript, !pLabel->useLineOfSight);
    CleoWriteInt(pScript, pLabel->attachedToPlayerID);
    CleoWriteInt(pScript, pLabel->attachedToVehicleID);
    CleoSetCondResult(pScript, true);
    return 0;
}

// 0C47=2,samp set_3d_text_string %1d% text %2d%
static int8 CmdSetLabelText(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    std::string text = ReadString(pScript);
    CLabelPool* pPool = GetLabelPool();
    TEXT_LABELS* pLabel = pPool && id >= 0 && id < SAMP_MAX_LABELS ? pPool->GetAt((uint16)id) : NULL;
    if (pLabel)
    {
        TEXT_LABELS copy = *pLabel;
        pPool->New((uint16)id, ToUtf8(text.c_str()).c_str(), ArgbToRgba(copy.color), copy.pos, copy.drawDistance, copy.useLineOfSight, copy.attachedToPlayerID,
                   copy.attachedToVehicleID);
    }
    CleoSetCondResult(pScript, pLabel != NULL);
    return 0;
}

// textdraws

static CTextDraw* GetTextDraw(int32 id)
{
    CTextDrawPool* pPool = pNetGame ? pNetGame->GetTextDrawPool() : NULL;
    return pPool && id >= 0 && id < MAX_TEXT_DRAWS_TOTAL ? pPool->GetAt((uint16)id) : NULL;
}

// what made it, to make it again with a change
static void GetTextDrawTransmit(const CTextDraw* pTextDraw, TextDrawTransmit* pInfo)
{
    const TextDrawData& format = pTextDraw->data.format;
    memset(pInfo, 0, sizeof(*pInfo));
    pInfo->flags = (format.box ? TD_FLAG_BOX : 0) | (format.alignLeft ? TD_FLAG_LEFT : 0) | (format.alignRight ? TD_FLAG_RIGHT : 0) | (format.centered ? TD_FLAG_CENTER : 0) |
                   (format.proportional ? TD_FLAG_PROPORTIONAL : 0);
    pInfo->letterWidth = format.letterWidth;
    pInfo->letterHeight = format.letterHeight;
    pInfo->letterColor = format.letterColor;
    pInfo->lineWidth = format.lineWidth;
    pInfo->lineHeight = format.lineHeight;
    pInfo->boxColor = format.boxColor;
    pInfo->shadow = format.shadow;
    pInfo->outline = format.outline;
    pInfo->backgroundColor = format.backgroundColor;
    pInfo->style = (uint8)format.style;
    pInfo->selectable = format.selectable;
    pInfo->x = format.x;
    pInfo->y = format.y;
    pInfo->model = format.model;
    memcpy(pInfo->rotation, format.rotation, sizeof(pInfo->rotation));
    pInfo->zoom = format.zoom;
    pInfo->vehicleColor1 = format.vehicleColor1;
    pInfo->vehicleColor2 = format.vehicleColor2;
}

static bool CreateTextDraw(int32 id, const TextDrawTransmit* pInfo, const char* pText)
{
    CTextDrawPool* pPool = pNetGame ? pNetGame->GetTextDrawPool() : NULL;
    if (!pPool || id < 0 || id >= MAX_TEXT_DRAWS_TOTAL)
        return false;
    return pPool->Create((uint16)id, pInfo, pText) != NULL;
}

// 0C48=4,samp create_textdraw %1d% text %2d% position %3d% %4d%
static int8 CmdCreateTextDraw(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    std::string text = ReadString(pScript);
    TextDrawTransmit info;
    memset(&info, 0, sizeof(info));
    info.x = CleoReadFloat(pScript);
    info.y = CleoReadFloat(pScript);
    info.flags = TD_FLAG_LEFT | TD_FLAG_PROPORTIONAL;
    info.letterWidth = 0.25f;
    info.letterHeight = 1.0f;
    info.letterColor = 0xffffffff;
    info.boxColor = 0xff000000;
    info.backgroundColor = 0xff000000;
    info.style = 1;
    info.selectable = 1;
    CleoSetCondResult(pScript, CreateTextDraw(id, &info, text.c_str()));
    return 0;
}

// 0C49=5,samp textdraw %1d% box %2d% color %3d% size %4d% %5d%
static int8 CmdSetTextDrawBox(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 use = CleoReadInt(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    float width = CleoReadFloat(pScript);
    float height = CleoReadFloat(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        pTextDraw->data.format.box = (uint8)use;
        pTextDraw->data.format.boxColor = SwapRedBlue(color);
        pTextDraw->data.format.lineWidth = width;
        pTextDraw->data.format.lineHeight = height;
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4A=2,samp textdraw %1d% align %2d%
static int8 CmdSetTextDrawAlignment(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 align = CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        TextDrawData& format = pTextDraw->data.format;
        format.alignLeft = align == 1;
        format.centered = align == 2;
        format.alignRight = align == 3;
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4B=2,samp textdraw %1d% proportional %2d%
static int8 CmdSetTextDrawProportional(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 proportional = CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
        pTextDraw->data.format.proportional = (uint8)proportional;
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4C=2,samp textdraw %1d% style %2d%
static int8 CmdSetTextDrawStyle(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 style = CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        // a sprite or a preview needs its texture: made again
        if ((uint8)style >= 4 || pTextDraw->data.format.style >= 4)
        {
            TextDrawTransmit info;
            GetTextDrawTransmit(pTextDraw, &info);
            info.style = (uint8)style;
            std::string text = pTextDraw->data.text;
            CreateTextDraw(id, &info, text.c_str());
        }
        else
            pTextDraw->data.format.style = (uint8)style;
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4D=3,samp textdraw %1d% shadow %2d% color %3d%
static int8 CmdSetTextDrawShadow(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 shadow = CleoReadInt(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        pTextDraw->data.format.shadow = (uint8)shadow;
        pTextDraw->data.format.backgroundColor = SwapRedBlue(color);
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4E=3,samp textdraw %1d% outline %2d% color %3d%
static int8 CmdSetTextDrawOutline(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 outline = CleoReadInt(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        pTextDraw->data.format.outline = (uint8)outline;
        pTextDraw->data.format.backgroundColor = SwapRedBlue(color);
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C4F=8,samp textdraw %1d% model %2d% rotation %3d% %4d% %5d% zoom %6d% colors %7d% %8d%
static int8 CmdSetTextDrawModel(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    int32 model = CleoReadInt(pScript);
    float rotation[3];
    for (float& value : rotation)
        value = CleoReadFloat(pScript);
    float zoom = CleoReadFloat(pScript);
    int32 color1 = CleoReadInt(pScript);
    int32 color2 = CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    bool bResult = false;
    if (pTextDraw)
    {
        TextDrawTransmit info;
        GetTextDrawTransmit(pTextDraw, &info);
        info.model = (short)model;
        memcpy(info.rotation, rotation, sizeof(rotation));
        info.zoom = zoom;
        info.vehicleColor1 = (short)color1;
        info.vehicleColor2 = (short)color2;
        std::string text = pTextDraw->data.text;
        bResult = CreateTextDraw(id, &info, text.c_str());
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C50=2,samp textdraw %1d% set_string %2d%
static int8 CmdSetTextDrawText(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    std::string text = ReadString(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    bool bResult = false;
    if (pTextDraw)
    {
        TextDrawTransmit info;
        GetTextDrawTransmit(pTextDraw, &info);
        bResult = CreateTextDraw(id, &info, text.c_str());
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C51=3,samp textdraw %1d% set_pos %2d% %3d%
static int8 CmdSetTextDrawPosition(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    float x = CleoReadFloat(pScript);
    float y = CleoReadFloat(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        pTextDraw->data.format.x = x;
        pTextDraw->data.format.y = y;
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// 0C52=4,samp textdraw %1d% set_letter_size %2d% %3d% color %4d%
static int8 CmdSetTextDrawLetter(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    float width = CleoReadFloat(pScript);
    float height = CleoReadFloat(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    CTextDraw* pTextDraw = GetTextDraw(id);
    if (pTextDraw)
    {
        pTextDraw->data.format.letterWidth = width;
        pTextDraw->data.format.letterHeight = height;
        pTextDraw->data.format.letterColor = SwapRedBlue(color);
    }
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return 0;
}

// the getters: the outputs skipped for no textdraw
static CTextDraw* ReadTextDrawForGet(CRunningScript* pScript, int32 numOutputs)
{
    CTextDraw* pTextDraw = GetTextDraw(CleoReadInt(pScript));
    if (!pTextDraw)
        CleoSkipArgs(pScript, numOutputs);
    CleoSetCondResult(pScript, pTextDraw != NULL);
    return pTextDraw;
}

// 0C53=5,samp textdraw %1d% get_box_enabled %2d% color %3d% size %4d% %5d%
static int8 CmdGetTextDrawBox(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 4))
    {
        CleoWriteInt(pScript, pTextDraw->data.format.box);
        CleoWriteInt(pScript, (int32)SwapRedBlue(pTextDraw->data.format.boxColor));
        CleoWriteFloat(pScript, pTextDraw->data.format.lineWidth);
        CleoWriteFloat(pScript, pTextDraw->data.format.lineHeight);
    }
    return 0;
}

// 0C54=2,samp textdraw %1d% get_align %2d%
static int8 CmdGetTextDrawAlignment(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 1))
    {
        const TextDrawData& format = pTextDraw->data.format;
        int32 align = format.alignLeft ? 1 : 0;
        if (format.centered)
            align = 2;
        if (format.alignRight)
            align = 3;
        CleoWriteInt(pScript, align);
    }
    return 0;
}

// 0C55=2,samp textdraw %1d% get_proportional %2d%
static int8 CmdGetTextDrawProportional(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 1))
        CleoWriteInt(pScript, pTextDraw->data.format.proportional);
    return 0;
}

// 0C56=2,samp textdraw %1d% get_style %2d%
static int8 CmdGetTextDrawStyle(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 1))
        CleoWriteInt(pScript, (int32)pTextDraw->data.format.style);
    return 0;
}

// 0C57=3,samp textdraw %1d% get_shadow %2d% color %3d%
static int8 CmdGetTextDrawShadow(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 2))
    {
        CleoWriteInt(pScript, pTextDraw->data.format.shadow);
        CleoWriteInt(pScript, (int32)SwapRedBlue(pTextDraw->data.format.backgroundColor));
    }
    return 0;
}

// 0C58=3,samp textdraw %1d% get_outline %2d% color %3d%
static int8 CmdGetTextDrawOutline(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 2))
    {
        CleoWriteInt(pScript, pTextDraw->data.format.outline);
        CleoWriteInt(pScript, (int32)SwapRedBlue(pTextDraw->data.format.backgroundColor));
    }
    return 0;
}

// 0C59=8,samp textdraw %1d% get_model %2d% rotation %3d% %4d% %5d% zoom %6d% colors %7d% %8d%
static int8 CmdGetTextDrawModel(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 7))
    {
        const TextDrawData& format = pTextDraw->data.format;
        CleoWriteInt(pScript, (uint16)format.model);
        CleoWriteFloat(pScript, format.rotation[0]);
        CleoWriteFloat(pScript, format.rotation[1]);
        CleoWriteFloat(pScript, format.rotation[2]);
        CleoWriteFloat(pScript, format.zoom);
        CleoWriteInt(pScript, (uint16)format.vehicleColor1);
        CleoWriteInt(pScript, (uint16)format.vehicleColor2);
    }
    return 0;
}

// 0C5A=2,samp textdraw %1d% get_string %2d%
static int8 CmdGetTextDrawText(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 1))
        CleoWriteString(pScript, pTextDraw->data.text);
    return 0;
}

// 0C5B=3,samp textdraw %1d% get_pos %2d% %3d%
static int8 CmdGetTextDrawPosition(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 2))
    {
        CleoWriteFloat(pScript, pTextDraw->data.format.x);
        CleoWriteFloat(pScript, pTextDraw->data.format.y);
    }
    return 0;
}

// 0C5C=4,samp textdraw %1d% get_letter_size %2d% %3d% color %4d%
static int8 CmdGetTextDrawLetter(CRunningScript* pScript)
{
    if (CTextDraw* pTextDraw = ReadTextDrawForGet(pScript, 3))
    {
        CleoWriteFloat(pScript, pTextDraw->data.format.letterWidth);
        CleoWriteFloat(pScript, pTextDraw->data.format.letterHeight);
        CleoWriteInt(pScript, (int32)SwapRedBlue(pTextDraw->data.format.letterColor));
    }
    return 0;
}

// 0C5D=1,samp is_textdraw_exists %1d%
static int8 CmdDoesTextDrawExist(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, GetTextDraw(CleoReadInt(pScript)) != NULL);
    return 0;
}

// 0C5E=1,samp textdraw_delete %1d%
static int8 CmdDeleteTextDraw(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    bool bResult = GetTextDraw(id) != NULL;
    if (bResult)
        pNetGame->GetTextDrawPool()->Delete((uint16)id);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// scripts

// 0BDE=1,pause_thread %1d%
static int8 CmdPauseScript(CRunningScript* pScript)
{
    CRunningScript* pTarget = GetScriptArg(pScript, CleoReadInt(pScript));
    if (pTarget)
    {
        tScriptData& data = GetScriptData(pTarget);
        if (!data.bPaused)
        {
            data.bPaused = true;
            data.savedActivateTime = pTarget->ActivateTime;
            pTarget->ActivateTime = 0xFFFFFFFF;
        }
    }
    // the rest of the frame goes too, as sampfuncs' did
    return 1;
}

// 0BDF=1,resume_thread %1d%
static int8 CmdResumeScript(CRunningScript* pScript)
{
    CRunningScript* pTarget = GetScriptArg(pScript, CleoReadInt(pScript));
    if (pTarget)
    {
        tScriptData& data = GetScriptData(pTarget);
        if (data.bPaused)
        {
            data.bPaused = false;
            pTarget->ActivateTime = data.savedActivateTime;
        }
    }
    return 0;
}

// 0BFA=0,push_local_variables
static int8 CmdPushLocals(CRunningScript* pScript)
{
    tScriptData& data = GetScriptData(pScript);
    memcpy(data.aSavedLocals, GetLocals(pScript), sizeof(data.aSavedLocals));
    return 0;
}

// 0BFB=0,pop_local_variables
static int8 CmdPopLocals(CRunningScript* pScript)
{
    tScriptData& data = GetScriptData(pScript);
    memcpy(GetLocals(pScript), data.aSavedLocals, sizeof(data.aSavedLocals));
    return 0;
}

// custom global variables

enum
{
    SCOPE_NONE,
    SCOPE_READ,
    SCOPE_READ_WRITE
};

struct tGlobalVariable
{
    int32 value;
    CRunningScript* pOwner;
    int32 scope;
    std::unordered_map<CRunningScript*, int32> scopes;
};

static std::map<std::string, tGlobalVariable> s_GlobalVariables;

// what a script may do with it: false if neither
static bool GetGlobalVariableAccess(const tGlobalVariable& variable, CRunningScript* pScript, bool* pbRead, bool* pbWrite)
{
    int32 scope = variable.scope;
    if (pScript == variable.pOwner)
        scope = SCOPE_READ_WRITE;
    else
    {
        auto it = variable.scopes.find(pScript);
        if (it != variable.scopes.end())
            scope = it->second;
    }
    *pbRead = scope != SCOPE_NONE;
    *pbWrite = scope == SCOPE_READ_WRITE;
    return scope != SCOPE_NONE;
}

static tGlobalVariable* FindGlobalVariable(const std::string& name)
{
    auto it = s_GlobalVariables.find(name);
    return it != s_GlobalVariables.end() ? &it->second : NULL;
}

// 0BFC=2,set_global_var %1d% = %2d%
static int8 CmdSetGlobalVariable(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 value = CleoReadInt(pScript);
    bool bResult = false;
    if (!name.empty())
    {
        if (tGlobalVariable* pVariable = FindGlobalVariable(name))
        {
            bool bRead, bWrite;
            GetGlobalVariableAccess(*pVariable, pScript, &bRead, &bWrite);
            if (bWrite)
            {
                pVariable->value = value;
                bResult = true;
            }
        }
        else
        {
            tGlobalVariable& variable = s_GlobalVariables[name];
            variable.value = value;
            variable.pOwner = pScript;
            variable.scope = SCOPE_READ_WRITE;
            bResult = true;
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BFD=2,%2d% = get_global_var %1d%
static int8 CmdGetGlobalVariable(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 value = 0;
    bool bResult = false;
    if (tGlobalVariable* pVariable = FindGlobalVariable(name))
    {
        bool bRead, bWrite;
        GetGlobalVariableAccess(*pVariable, pScript, &bRead, &bWrite);
        if (bRead)
        {
            value = pVariable->value;
            bResult = true;
        }
    }
    CleoWriteInt(pScript, value);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C5F=1,is_global_var_exists %1d%
static int8 CmdDoesGlobalVariableExist(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, FindGlobalVariable(ReadString(pScript)) != NULL);
    return 0;
}

// 0C60=4,set_global_var %1d% access_for_thread %2d% read %3d% write %4d%
static int8 CmdSetGlobalVariableScope(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 thread = CleoReadInt(pScript);
    bool bRead = CleoReadInt(pScript) != 0;
    bool bWrite = CleoReadInt(pScript) != 0;
    tGlobalVariable* pVariable = FindGlobalVariable(name);
    // only its owner sets it, for the others: 0 for all of them
    CRunningScript* pTarget = thread ? ScriptMemoryScriptAt((uint32)thread) : NULL;
    bool bResult = pVariable && pVariable->pOwner == pScript && (!thread || (pTarget && pTarget != pScript));
    if (bResult)
    {
        int32 scope = bWrite ? SCOPE_READ_WRITE : bRead ? SCOPE_READ : SCOPE_NONE;
        if (pTarget)
            pVariable->scopes[pTarget] = scope;
        else
            pVariable->scope = scope;
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C61=4,get_global_var %1d% access_for_thread %2d% read_to %3d% write_to %4d%
static int8 CmdGetGlobalVariableScope(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 thread = CleoReadInt(pScript);
    bool bRead = false, bWrite = false, bResult = false;
    if (tGlobalVariable* pVariable = FindGlobalVariable(name))
        bResult = GetGlobalVariableAccess(*pVariable, thread ? ScriptMemoryScriptAt((uint32)thread) : pScript, &bRead, &bWrite);
    CleoWriteInt(pScript, bRead);
    CleoWriteInt(pScript, bWrite);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// misc

// 0BFE=1,%1d% = get_tick_count
static int8 CmdGetTickCount(CRunningScript* pScript)
{
    CleoWriteInt(pScript, (int32)SDL_GetTicks());
    return 0;
}

// 0BFF=15,%15d% = process_line_of_sight %1d% %2d% %3d% %4d% %5d% %6d% flags %7d% %8d% %9d% %10d% %11d% %12d% %13d% colpoint %14d%
static int8 CmdProcessLineOfSight(CRunningScript* pScript)
{
    CVector start, end;
    start.x = CleoReadFloat(pScript);
    start.y = CleoReadFloat(pScript);
    start.z = CleoReadFloat(pScript);
    end.x = CleoReadFloat(pScript);
    end.y = CleoReadFloat(pScript);
    end.z = CleoReadFloat(pScript);
    bool abFlags[7];
    for (bool& bFlag : abFlags)
        bFlag = CleoReadInt(pScript) != 0;
    // where the point goes, a buffer of gta's CColPoint
    uint32 colPoint = (uint32)CleoReadInt(pScript);
    CColPoint point;
    CEntity* pEntity = NULL;
    bool bResult = CWorld::ProcessLineOfSight(start, end, point, pEntity, abFlags[0], abFlags[1], abFlags[2], abFlags[3], abFlags[4], abFlags[5], abFlags[6], false);
    if (bResult && colPoint)
    {
        if (uint8* pDest = ScriptMemoryGet(colPoint, SDL_min(sizeof(point), (size_t)0x2C), NULL, true))
            memcpy(pDest, &point, SDL_min(sizeof(point), (size_t)0x2C));
    }
    CleoWriteInt(pScript, bResult ? (int32)ScriptMemoryEntityAddress(pEntity) : 0);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// math

// 0C00=2,%2d% = abs %1d%
static int8 CmdAbs(CRunningScript* pScript)
{
    CleoWriteFloat(pScript, fabsf(CleoReadFloat(pScript)));
    return 0;
}

// 0C01-0C0B: one float in, one out
static int8 CmdMathFunction(CRunningScript* pScript)
{
    float value = CleoReadFloat(pScript);
    float result = 0.0f;
    switch (CRunningScript::LastCommand)
    {
        case 0x0C01:
            result = value * 57.29578f;
            break;
        case 0x0C02:
            result = value * 0.017453294f;
            break;
        case 0x0C03:
            result = sinf(value);
            break;
        case 0x0C04:
            result = asinf(value);
            break;
        case 0x0C05:
            result = cosf(value);
            break;
        case 0x0C06:
            result = acosf(value);
            break;
        case 0x0C07:
            result = tanf(value);
            break;
        case 0x0C08:
            result = atanf(value);
            break;
        case 0x0C0A:
            result = ceilf(value);
            break;
        case 0x0C0B:
            result = floorf(value);
            break;
    }
    CleoWriteFloat(pScript, result);
    return 0;
}

// 0C09=3,%3d% = pow %1d% %2d%
static int8 CmdPow(CRunningScript* pScript)
{
    float base = CleoReadFloat(pScript);
    float exponent = CleoReadFloat(pScript);
    CleoWriteFloat(pScript, powf(base, exponent));
    return 0;
}

// a rotation matrix's rows to a quaternion, w first
static void MatrixToQuat(const float m[9], float q[4])
{
    q[0] = sqrtf(SDL_max(0.0f, 1.0f + m[0] + m[4] + m[8])) * 0.5f;
    q[1] = copysignf(sqrtf(SDL_max(0.0f, 1.0f + m[0] - m[4] - m[8])) * 0.5f, m[7] - m[5]);
    q[2] = copysignf(sqrtf(SDL_max(0.0f, 1.0f - m[0] + m[4] - m[8])) * 0.5f, m[2] - m[6]);
    q[3] = copysignf(sqrtf(SDL_max(0.0f, 1.0f - m[0] - m[4] + m[8])) * 0.5f, m[3] - m[1]);
}

static void QuatToMatrix(const float q[4], float m[9])
{
    float w = q[0], x = q[1], y = q[2], z = q[3];
    m[0] = w * w + x * x - y * y - z * z;
    m[1] = 2.0f * (x * y - w * z);
    m[2] = 2.0f * (w * y + x * z);
    m[3] = 2.0f * (x * y + w * z);
    m[4] = w * w - x * x + y * y - z * z;
    m[5] = 2.0f * (y * z - w * x);
    m[6] = 2.0f * (x * z - w * y);
    m[7] = 2.0f * (y * z + w * x);
    m[8] = w * w - x * x - y * y + z * z;
}

// gta's CMatrix: right, forward and up, each padded to 16 bytes
#define MATRIX_SIZE 0x2C

// 0C30=2,matrix %1d% to_quat %2d%
static int8 CmdMatrixToQuat(CRunningScript* pScript)
{
    uint32 matrix = (uint32)CleoReadInt(pScript);
    uint32 quat = (uint32)CleoReadInt(pScript);
    const float* pMatrix = (const float*)ScriptMemoryGet(matrix, MATRIX_SIZE);
    float* pQuat = (float*)ScriptMemoryGet(quat, 4 * sizeof(float), NULL, true);
    if (pMatrix && pQuat)
    {
        float m[9];
        for (int32 row = 0; row < 3; row++)
            memcpy(&m[row * 3], &pMatrix[row * 4], 3 * sizeof(float));
        float q[4];
        MatrixToQuat(m, q);
        memcpy(pQuat, q, sizeof(q));
    }
    return 0;
}

// 0C31=2,quat %1d% to_matrix %2d%
static int8 CmdQuatToMatrix(CRunningScript* pScript)
{
    uint32 quat = (uint32)CleoReadInt(pScript);
    uint32 matrix = (uint32)CleoReadInt(pScript);
    const float* pQuat = (const float*)ScriptMemoryGet(quat, 4 * sizeof(float));
    float* pMatrix = (float*)ScriptMemoryGet(matrix, MATRIX_SIZE, NULL, true);
    if (pQuat && pMatrix)
    {
        float q[4], m[9];
        memcpy(q, pQuat, sizeof(q));
        QuatToMatrix(q, m);
        for (int32 row = 0; row < 3; row++)
            memcpy(&pMatrix[row * 4], &m[row * 3], 3 * sizeof(float));
    }
    return 0;
}

// 0C32=13,axes %1d% %2d% %3d% %4d% %5d% %6d% %7d% %8d% %9d% to_quat %10d% %11d% %12d% %13d%
static int8 CmdAxesToQuat(CRunningScript* pScript)
{
    float m[9], q[4];
    for (float& value : m)
        value = CleoReadFloat(pScript);
    MatrixToQuat(m, q);
    for (float value : q)
        CleoWriteFloat(pScript, value);
    return 0;
}

// 0C33=13,quat %1d% %2d% %3d% %4d% to_axes %5d% %6d% %7d% %8d% %9d% %10d% %11d% %12d% %13d%
static int8 CmdQuatToAxes(CRunningScript* pScript)
{
    float q[4], m[9];
    for (float& value : q)
        value = CleoReadFloat(pScript);
    QuatToMatrix(q, m);
    for (float value : m)
        CleoWriteFloat(pScript, value);
    return 0;
}

// memory

static bool IsNumberArg(uint8 type)
{
    return type >= ARGLIST_VALUE && type <= ARGLIST_LOCAL_ARRAY;
}

// 0C0C=4,%4d% = read_memory %1d% offset %2d% size %3d%
static int8 CmdReadMemoryWithOffset(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    address += (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    bool bResult = size >= 1 && size <= 4 && ScriptMemoryGet(address, size);
    CleoWriteInt(pScript, bResult ? (int32)ScriptMemoryRead(address, size) : 0);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C0D=4,write_memory %1d% offset %2d% size %3d% value %4d%
static int8 CmdWriteMemoryWithOffset(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    address += (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    uint32 value = (uint32)CleoReadInt(pScript);
    bool bResult = size >= 1 && size <= 4 && ScriptMemoryGet(address, size, NULL, true);
    if (bResult)
        ScriptMemoryWrite(address, size, value);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C0E=3,%3d% = array %1d% element %2d% (4 bytes) / 0C1D=4 with the element size
static int8 CmdReadArrayElement(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    uint32 index = (uint32)CleoReadInt(pScript);
    int32 size = CRunningScript::LastCommand == 0x0C1D ? CleoReadInt(pScript) : 4;
    address += index * (uint32)size;
    bool bResult = size >= 1 && size <= 4 && ScriptMemoryGet(address, size);
    CleoWriteInt(pScript, bResult ? (int32)ScriptMemoryRead(address, size) : 0);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C0F=3,array %1d% element %2d% (4 bytes) = %3d% / 0C1E=4 with the element size
static int8 CmdWriteArrayElement(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    uint32 index = (uint32)CleoReadInt(pScript);
    int32 size = CRunningScript::LastCommand == 0x0C1E ? CleoReadInt(pScript) : 4;
    uint32 value = (uint32)CleoReadInt(pScript);
    address += index * (uint32)size;
    bool bResult = size >= 1 && size <= 4 && ScriptMemoryGet(address, size, NULL, true);
    if (bResult)
        ScriptMemoryWrite(address, size, value);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C10=3,memcpy destination %1d% source %2d% size %3d%
static int8 CmdMemCopy(CRunningScript* pScript)
{
    uint32 dest = (uint32)CleoReadInt(pScript);
    uint32 src = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    CleoSetCondResult(pScript, dest && src && size > 0 && ScriptMemoryCopy(dest, src, size));
    return 0;
}

// 0C11=3,memset destination %1d% value %2d% size %3d%
static int8 CmdMemFill(CRunningScript* pScript)
{
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 value = CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    uint8* p = dest && size > 0 ? ScriptMemoryGet(dest, size, NULL, true) : NULL;
    if (p)
        memset(p, value, size);
    CleoSetCondResult(pScript, p != NULL);
    return 0;
}

// 0C12=3,memcmp %1d% %2d% size %3d%
static int8 CmdMemCompare(CRunningScript* pScript)
{
    uint32 a = (uint32)CleoReadInt(pScript);
    uint32 b = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    const uint8* pA = a && size > 0 ? ScriptMemoryGet(a, size) : NULL;
    const uint8* pB = b && size > 0 ? ScriptMemoryGet(b, size) : NULL;
    CleoSetCondResult(pScript, pA && pB && memcmp(pA, pB, size) == 0);
    return 0;
}

// 0C1F=4,%4d% = buffer %1d% element %2d% size %3d% pointer
static int8 CmdGetElementPointer(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    uint32 index = (uint32)CleoReadInt(pScript);
    uint32 size = (uint32)CleoReadInt(pScript);
    CleoWriteInt(pScript, (int32)(address + index * size));
    return 0;
}

// strings: sampfuncs takes a number as the string's address, the result pointers are into it

struct tStringArg
{
    char buffer[MAX_TEXT];
    char* p;
    // where p is in the scripts' memory, 0 for a literal's copy
    uint32 address;
};

static void ReadStringArg(CRunningScript* pScript, tStringArg* pArg, bool bWrite = false)
{
    pArg->buffer[0] = '\0';
    pArg->p = pArg->buffer;
    pArg->address = 0;
    if (IsNumberArg(CleoGetArgType(pScript)))
    {
        uint32 address = (uint32)CleoReadInt(pScript);
        size_t available;
        char* p = (char*)ScriptMemoryGet(address, 1, &available, bWrite);
        if (p && memchr(p, 0, available))
        {
            pArg->p = p;
            pArg->address = address;
        }
        else if (p)
            SDL_strlcpy(pArg->buffer, p, SDL_min(available + 1, sizeof(pArg->buffer)));
        return;
    }
    CleoReadString(pScript, pArg->buffer, sizeof(pArg->buffer));
}

// a pointer into the argument as an address; a literal's rest goes to a slot
static uint32 StringArgPointer(const tStringArg& arg, const char* p)
{
    if (!p)
        return 0;
    if (arg.address)
        return arg.address + (uint32)(p - arg.p);
    return StringPointer(p);
}

// a destination address and the room from it, NULL if it isn't writable memory
static char* ReadDestination(CRunningScript* pScript, size_t* pAvailable)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    *pAvailable = 0;
    return address ? (char*)ScriptMemoryGet(address, 1, pAvailable, true) : NULL;
}

// 0C20=4,buffer %1d% element %2d% size %3d% = string %4d%
static int8 CmdWriteStringToElement(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    uint32 index = (uint32)CleoReadInt(pScript);
    uint32 size = (uint32)CleoReadInt(pScript);
    tStringArg src;
    ReadStringArg(pScript, &src);
    size_t available;
    char* pDest = size ? (char*)ScriptMemoryGet(address + index * size, 1, &available, true) : NULL;
    if (pDest)
        strncpy(pDest, src.p, SDL_min((size_t)size, available));
    return 0;
}

// 0C13=2,strcpy destination %1d% source %2d%
static int8 CmdStrCopy(CRunningScript* pScript)
{
    size_t available;
    char* pDest = ReadDestination(pScript, &available);
    tStringArg src;
    ReadStringArg(pScript, &src);
    if (pDest)
        memmove(pDest, src.p, SDL_min(strlen(src.p) + 1, available));
    return 0;
}

// 0C24=3,strncpy destination %1d% source %2d% size %3d%
static int8 CmdStrNCopy(CRunningScript* pScript)
{
    size_t available;
    char* pDest = ReadDestination(pScript, &available);
    tStringArg src;
    ReadStringArg(pScript, &src);
    int32 count = CleoReadInt(pScript);
    if (pDest && count >= 0 && (size_t)count < available)
    {
        strncpy(pDest, src.p, count);
        pDest[count] = '\0';
    }
    return 0;
}

// 0C15=2,strcat destination %1d% source %2d% / 0C27=3 up to a count
static int8 CmdStrCat(CRunningScript* pScript)
{
    size_t available;
    char* pDest = ReadDestination(pScript, &available);
    tStringArg src;
    ReadStringArg(pScript, &src);
    size_t count = CRunningScript::LastCommand == 0x0C27 ? (size_t)SDL_max(CleoReadInt(pScript), 0) : strlen(src.p);
    if (pDest)
    {
        size_t length = SDL_strnlen(pDest, available);
        if (length < available)
        {
            count = SDL_min(SDL_min(count, strlen(src.p)), available - length - 1);
            memmove(pDest + length, src.p, count);
            pDest[length + count] = '\0';
        }
    }
    return 0;
}

// 0C14=2,strcmp %1d% %2d% / 0C21 ignoring case
static int8 CmdStrEqual(CRunningScript* pScript)
{
    tStringArg a, b;
    ReadStringArg(pScript, &a);
    ReadStringArg(pScript, &b);
    bool bIgnoreCase = CRunningScript::LastCommand == 0x0C21;
    CleoSetCondResult(pScript, (bIgnoreCase ? SDL_strcasecmp(a.p, b.p) : strcmp(a.p, b.p)) == 0);
    return 0;
}

// 0C25=3,strncmp %1d% %2d% %3d%
static int8 CmdStrNEqual(CRunningScript* pScript)
{
    tStringArg a, b;
    ReadStringArg(pScript, &a);
    ReadStringArg(pScript, &b);
    int32 count = CleoReadInt(pScript);
    CleoSetCondResult(pScript, strncmp(a.p, b.p, SDL_max(count, 0)) == 0);
    return 0;
}

// strtok's place: an address, the next call goes on from it
static uint32 s_nTokenAddress;
static char s_szTokenCopy[MAX_TEXT];
static uint32 s_nTokenCopyAddress;

// 0C16=3,%3d% = strtok %1d% delimiter %2d%
static int8 CmdStrTok(CRunningScript* pScript)
{
    // a number is the string's address, 0 the last one's rest; a literal is tokenised in a copy
    uint32 address;
    if (IsNumberArg(CleoGetArgType(pScript)))
    {
        address = (uint32)CleoReadInt(pScript);
        if (!address)
            address = s_nTokenAddress;
    }
    else
    {
        if (!s_nTokenCopyAddress)
            s_nTokenCopyAddress = ScriptMemoryMap(s_szTokenCopy, sizeof(s_szTokenCopy), true);
        CleoReadString(pScript, s_szTokenCopy, sizeof(s_szTokenCopy));
        address = s_nTokenCopyAddress;
    }
    tStringArg delimiters;
    ReadStringArg(pScript, &delimiters);

    uint32 token = 0;
    size_t available;
    char* p = address ? (char*)ScriptMemoryGet(address, 1, &available, true) : NULL;
    s_nTokenAddress = 0;
    if (p && memchr(p, 0, available))
    {
        size_t skip = strspn(p, delimiters.p);
        if (p[skip])
        {
            token = address + (uint32)skip;
            size_t length = strcspn(p + skip, delimiters.p);
            if (p[skip + length])
            {
                p[skip + length] = '\0';
                s_nTokenAddress = token + (uint32)length + 1;
            }
        }
    }
    CleoWriteInt(pScript, (int32)token);
    CleoSetCondResult(pScript, token != 0);
    return 0;
}

// 0C17=2,%2d% = strlen %1d%
static int8 CmdStrLen(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    CleoWriteInt(pScript, (int32)strlen(str.p));
    return 0;
}

static const char* StrIStr(const char* pText, const char* pFind)
{
    size_t length = strlen(pFind);
    for (const char* p = pText; *p; p++)
    {
        if (SDL_strncasecmp(p, pFind, length) == 0)
            return p;
    }
    return length ? NULL : pText;
}

// 0C18=3,%3d% = strstr %1d% %2d% / 0C29 ignoring case, 0C2B strpbrk
static int8 CmdStrSearch(CRunningScript* pScript)
{
    tStringArg str, find;
    ReadStringArg(pScript, &str);
    ReadStringArg(pScript, &find);
    const char* p;
    if (CRunningScript::LastCommand == 0x0C29)
        p = StrIStr(str.p, find.p);
    else if (CRunningScript::LastCommand == 0x0C2B)
        p = strpbrk(str.p, find.p);
    else
        p = strstr(str.p, find.p);
    uint32 result = StringArgPointer(str, p);
    CleoWriteInt(pScript, (int32)result);
    CleoSetCondResult(pScript, result != 0);
    return 0;
}

// 0C2A=3,%3d% = strchr %1d% char %2d% / 0C2C strrchr
static int8 CmdStrChr(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    char c = (char)CleoReadInt(pScript);
    const char* p = CRunningScript::LastCommand == 0x0C2C ? strrchr(str.p, c) : strchr(str.p, c);
    uint32 result = StringArgPointer(str, p);
    CleoWriteInt(pScript, (int32)result);
    CleoSetCondResult(pScript, result != 0);
    return 0;
}

// 0C19=3,%3d% = strcspn %1d% %2d% / 0C2E strspn
static int8 CmdStrSpan(CRunningScript* pScript)
{
    tStringArg str, set;
    ReadStringArg(pScript, &str);
    ReadStringArg(pScript, &set);
    size_t span = CRunningScript::LastCommand == 0x0C2E ? strspn(str.p, set.p) : strcspn(str.p, set.p);
    CleoWriteInt(pScript, (int32)span);
    CleoSetCondResult(pScript, span != 0);
    return 0;
}

// 0C1A=2,%2d% = atoi %1d%
static int8 CmdAtoi(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    CleoWriteInt(pScript, atoi(str.p));
    return 0;
}

// 0C1B=2,%2d% = atof %1d%
static int8 CmdAtof(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    CleoWriteFloat(pScript, (float)atof(str.p));
    return 0;
}

// 0C1C=3,%3d% = itoa %1d% radix %2d%
static int8 CmdItoa(CRunningScript* pScript)
{
    int32 value = CleoReadInt(pScript);
    int32 radix = CleoReadInt(pScript);
    char buffer[40] = {};
    if (radix >= 2 && radix <= 36)
    {
        // _ltoa: signed in base 10, the bits in the others
        bool bNegative = radix == 10 && value < 0;
        uint32 number = bNegative ? 0u - (uint32)value : (uint32)value;
        char digits[40];
        int32 count = 0;
        do
        {
            uint32 digit = number % radix;
            digits[count++] = (char)(digit < 10 ? '0' + digit : 'a' + digit - 10);
            number /= radix;
        }
        while (number);
        int32 length = 0;
        if (bNegative)
            buffer[length++] = '-';
        while (count)
            buffer[length++] = digits[--count];
    }
    CleoWriteString(pScript, buffer);
    return 0;
}

// 0C26=2,%2d% = strupr %1d% / 0C28 strlwr, 0C2D strrev
static int8 CmdStrTransform(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    std::string text = str.p;
    if (CRunningScript::LastCommand == 0x0C26)
    {
        for (char& c : text)
            c = (char)toupper((uint8)c);
    }
    else if (CRunningScript::LastCommand == 0x0C28)
    {
        for (char& c : text)
            c = (char)tolower((uint8)c);
    }
    else
        std::reverse(text.begin(), text.end());
    CleoWriteString(pScript, text.c_str());
    return 0;
}

// 0C2F=4,%4d% = strtol %1d% radix %2d% end %3d%
static int8 CmdStrToL(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    int32 radix = CleoReadInt(pScript);
    char* pEnd = NULL;
    uint32 value = (uint32)strtoul(str.p, &pEnd, radix);
    uint8 type = CleoGetArgType(pScript);
    if (type == ARGLIST_VALUE || type == ARGLIST_VALUE8 || type == ARGLIST_VALUE16)
        CleoSkipArgs(pScript, 1);
    else
        CleoWriteInt(pScript, (int32)StringArgPointer(str, pEnd));
    CleoWriteInt(pScript, (int32)value);
    return 0;
}

// 0C22=3,bin %1d% to_hex %2d% size %3d%
static int8 CmdBinToHex(CRunningScript* pScript)
{
    uint32 src = (uint32)CleoReadInt(pScript);
    size_t available;
    char* pDest = ReadDestination(pScript, &available);
    int32 size = CleoReadInt(pScript);
    const uint8* pSrc = src && size > 0 ? ScriptMemoryGet(src, size) : NULL;
    bool bResult = pSrc && pDest && available > (size_t)size * 2;
    if (bResult)
    {
        for (int32 i = 0; i < size; i++)
            SDL_snprintf(pDest + i * 2, 3, "%02X", pSrc[i]);
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

static int32 HexDigit(char c)
{
    if (c >= '0' && c <= '9')
        return c - '0';
    if (c >= 'a' && c <= 'f')
        return c - 'a' + 10;
    if (c >= 'A' && c <= 'F')
        return c - 'A' + 10;
    return -1;
}

// 0C23=3,hex %1d% to_bin %2d% size %3d%
static int8 CmdHexToBin(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 maxSize = CleoReadInt(pScript);
    size_t count = strlen(str.p) / 2;
    uint8* pDest = dest && count && count <= (size_t)SDL_max(maxSize, 0) ? ScriptMemoryGet(dest, count, NULL, true) : NULL;
    if (pDest)
    {
        for (size_t i = 0; i < count; i++)
        {
            int32 high = HexDigit(str.p[i * 2]);
            int32 low = HexDigit(str.p[i * 2 + 1]);
            pDest[i] = (uint8)((high < 0 ? 0 : high) << 4 | (low < 0 ? 0 : low));
        }
    }
    CleoSetCondResult(pScript, pDest != NULL);
    return 0;
}

// 0C3A=-1,%1d% = string_pointer %2d% (the rest skipped)
static int8 CmdStringPointer(CRunningScript* pScript)
{
    // the output first, written after the string's place is known
    uint8* pOutput = pScript->PCPointer;
    CleoSkipArgs(pScript, 1);
    uint8 type = CleoGetArgType(pScript);
    uint32 address = 0;
    if (type == ARGLIST_TEXT_LABEL || type == ARGLIST_TEXT_LABEL16 || type == ARGLIST_LONG_TEXT_LABEL)
    {
        address = ScriptMemoryCodeAddress(pScript, pScript->PCPointer + (type == ARGLIST_LONG_TEXT_LABEL ? 2 : 1));
        CleoSkipArgs(pScript, 1);
    }
    else if (IsTextLabelVariable(type))
    {
        // the script's locals are mapped with its struct
        ScriptMemoryScriptAddress(pScript);
        char* pVariable = CleoGetVariable(pScript, NULL);
        address = pVariable ? ScriptMemoryAddressOf(pVariable) : 0;
    }
    else
        address = (uint32)CleoReadInt(pScript);
    uint8* pRest = pScript->PCPointer;
    pScript->PCPointer = pOutput;
    CleoWriteInt(pScript, (int32)address);
    pScript->PCPointer = pRest;
    CleoSkipUnusedArgs(pScript);
    return 0;
}

// custom global functions: run there and then in their script, the arguments in its first locals (kept around
// the call), what 0C36 returns into the caller's outputs

#define CALLBACK_FUNCTION_RETURN 5
#define MAX_FUNCTION_ARGS 32

struct tGlobalFunction
{
    CRunningScript* pScript;
    int32 label;
};

static std::map<std::string, tGlobalFunction> s_GlobalFunctions;
static std::vector<int32> s_FunctionReturns;

// 0C34=2,register_global_function %1d% label %2p%
static int8 CmdRegisterGlobalFunction(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 label = CleoReadInt(pScript);
    bool bResult = !name.empty() && s_GlobalFunctions.find(name) == s_GlobalFunctions.end();
    if (bResult)
        s_GlobalFunctions[name] = {pScript, label};
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C35=-1,call_global_function %1d% num_params %2d% (the params, then the return variables)
static int8 CmdCallGlobalFunction(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    int32 count = CleoReadInt(pScript);
    int32 aArgs[MAX_FUNCTION_ARGS] = {};
    for (int32 i = 0; i < count; i++)
    {
        int32 value = CleoGetArgType(pScript) == ARGLIST_END ? 0 : CleoReadInt(pScript);
        if (i < MAX_FUNCTION_ARGS)
            aArgs[i] = value;
    }
    auto it = s_GlobalFunctions.find(name);
    bool bResult = false;
    if (it != s_GlobalFunctions.end() && it->second.pScript->bActive)
    {
        tGlobalFunction function = it->second;
        int32* pLocals = GetLocals(function.pScript);
        int32 aSavedLocals[MAX_FUNCTION_ARGS];
        memcpy(aSavedLocals, pLocals, sizeof(aSavedLocals));
        memset(pLocals, 0, sizeof(aSavedLocals));
        memcpy(pLocals, aArgs, SDL_min(count, MAX_FUNCTION_ARGS) * sizeof(int32));
        s_FunctionReturns.clear();
        bResult = RunCallback(function.pScript, function.label) == CALLBACK_FUNCTION_RETURN;
        std::vector<int32> returns = s_FunctionReturns;
        memcpy(GetLocals(function.pScript), aSavedLocals, sizeof(aSavedLocals));
        for (size_t i = 0; bResult && i < returns.size() && CleoGetArgType(pScript) != ARGLIST_END; i++)
            CleoWriteInt(pScript, returns[i]);
    }
    CleoSkipUnusedArgs(pScript);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C36=-1,global_function_return num_ret %1d% (the values)
static int8 CmdGlobalFunctionReturn(CRunningScript* pScript)
{
    int32 count = CleoReadInt(pScript);
    std::vector<int32> returns;
    for (int32 i = 0; i < count && CleoGetArgType(pScript) != ARGLIST_END; i++)
        returns.push_back(CleoReadInt(pScript));
    CleoSkipUnusedArgs(pScript);
    bool bResult = GetCallback(pScript) != NULL;
    if (bResult)
    {
        s_FunctionReturns = returns;
        EndCallback(pScript, CALLBACK_FUNCTION_RETURN);
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C37=1,is_global_function_registered %1d%
static int8 CmdIsGlobalFunctionRegistered(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, s_GlobalFunctions.find(ReadString(pScript)) != s_GlobalFunctions.end());
    return 0;
}

// 0C38=3,get_global_function %1d% thread %2d% label %3d%
static int8 CmdGetGlobalFunctionOrigin(CRunningScript* pScript)
{
    auto it = s_GlobalFunctions.find(ReadString(pScript));
    bool bResult = it != s_GlobalFunctions.end();
    CleoWriteInt(pScript, bResult ? (int32)ScriptMemoryScriptAddress(it->second.pScript) : 0);
    CleoWriteInt(pScript, bResult ? it->second.label : 0);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C39=1,unregister_global_function %1d%
static int8 CmdUnregisterGlobalFunction(CRunningScript* pScript)
{
    s_GlobalFunctions.erase(ReadString(pScript));
    return 0;
}

// console commands

struct tConsoleCommand
{
    CRunningScript* pScript;
    int32 label;
};

static std::map<std::string, tConsoleCommand> s_ConsoleCommands;

static void OnConsoleCommand(const char* pName, const char* pParams)
{
    auto it = s_ConsoleCommands.find(pName);
    if (it == s_ConsoleCommands.end())
        return;
    SDL_strlcpy(s_szCommandParams, FromUtf8(pParams).c_str(), sizeof(s_szCommandParams));
    tConsoleCommand command = it->second;
    RunCallback(command.pScript, command.label);
}

// 0C62=1,execute_console_command %1d%
static int8 CmdExecuteConsoleCommand(CRunningScript* pScript)
{
    std::string text = ReadString(pScript);
    CConsole::Execute(ToUtf8(text.c_str()).c_str());
    return 0;
}

// 0C63=2,register_console_command %1d% to_label %2p%
static int8 CmdRegisterConsoleCommand(CRunningScript* pScript)
{
    std::string name = ToUtf8(ReadString(pScript).c_str());
    int32 label = CleoReadInt(pScript);
    bool bResult = !name.empty() && !CConsole::HasCommand(name.c_str());
    if (bResult)
    {
        s_ConsoleCommands[name] = {pScript, label};
        CConsole::AddNamedCommand(name.c_str(), "", OnConsoleCommand);
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

static void RemoveConsoleCommand(const std::string& name)
{
    s_ConsoleCommands.erase(name);
    CConsole::RemoveCommand(name.c_str());
}

// 0C64=1,unregister_console_command %1d%
static int8 CmdUnregisterConsoleCommand(CRunningScript* pScript)
{
    std::string name = ToUtf8(ReadString(pScript).c_str());
    bool bResult = s_ConsoleCommands.find(name) != s_ConsoleCommands.end();
    if (bResult)
        RemoveConsoleCommand(name);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C7E=0,is_console_open
static int8 CmdIsConsoleOpen(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, CConsole::IsOpen());
    return 0;
}

// 0C80=2,set_console_command %1d% description %2d%
static int8 CmdSetConsoleCommandDescription(CRunningScript* pScript)
{
    std::string name = ToUtf8(ReadString(pScript).c_str());
    std::string description = ToUtf8(ReadString(pScript).c_str());
    CConsole::SetCommandDescription(name.c_str(), description.c_str());
    return 0;
}

// 0C91=1,is_console_command_defined %1d%
static int8 CmdIsConsoleCommandRegistered(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, CConsole::HasCommand(ToUtf8(ReadString(pScript).c_str()).c_str()));
    return 0;
}

// raknet: a bitstream is a handle, an address of its own in the scripts' memory

struct tBitStream
{
    RakNet::BitStream* pBitStream;
    bool bOwned;
    // 0BF3's mapping of its data
    uint32 dataAddress;
};

static std::unordered_map<uint32, tBitStream> s_BitStreams;

static uint32 NewBitStreamHandle(RakNet::BitStream* pBitStream, bool bOwned)
{
    uint32 handle = ScriptMemoryAllocate(4);
    if (handle)
        s_BitStreams[handle] = {pBitStream, bOwned, 0};
    return handle;
}

static void FreeBitStreamHandle(uint32 handle)
{
    auto it = s_BitStreams.find(handle);
    if (it == s_BitStreams.end())
        return;
    if (it->second.dataAddress)
        ScriptMemoryUnmap(it->second.dataAddress);
    if (it->second.bOwned)
        delete it->second.pBitStream;
    s_BitStreams.erase(it);
    ScriptMemoryFree(handle);
}

static RakNet::BitStream* GetBitStream(uint32 handle)
{
    auto it = s_BitStreams.find(handle);
    return it != s_BitStreams.end() ? it->second.pBitStream : NULL;
}

static RakNet::BitStream* ReadBitStream(CRunningScript* pScript)
{
    return GetBitStream((uint32)CleoReadInt(pScript));
}

// what the hook running now is about
struct tHookFrame
{
    tRakHookData* pData;
    uint32 handle;
};

static std::vector<tHookFrame> s_HookFrames;

static SampFuncsRakHookProc s_pPluginRakHook;

void SampFuncsSetPluginRakHook(SampFuncsRakHookProc pProc)
{
    s_pPluginRakHook = pProc;
}

RakNet::BitStream* SampFuncsGetBitStream(uint32 handle)
{
    return GetBitStream(handle);
}

static bool OnRakHook(int type, tRakHookData* pData)
{
    std::vector<std::pair<CRunningScript*, int32>> hooks;
    for (auto& it : s_ScriptData)
    {
        if (it.second.abHooks[type])
            hooks.push_back({it.first, it.second.aHookLabels[type]});
    }
    if (hooks.empty() && !s_pPluginRakHook)
        return true;
    uint32 handle = NewBitStreamHandle(pData->pBitStream, false);
    s_HookFrames.push_back({pData, handle});
    // the plugins first
    bool bResult = !s_pPluginRakHook || s_pPluginRakHook(type, pData, handle);
    for (auto& hook : hooks)
    {
        if (!bResult)
            break;
        // a hook before it may have ended the script
        auto it = s_ScriptData.find(hook.first);
        if (it == s_ScriptData.end() || !it->second.abHooks[type])
            continue;
        pData->pBitStream->ResetReadPointer();
        if (RunCallback(hook.first, hook.second) == CALLBACK_HOOK_FALSE)
        {
            bResult = false;
            break;
        }
    }
    s_HookFrames.pop_back();
    FreeBitStreamHandle(handle);
    return bResult;
}

// 0B3D=1,samp %1d% = raknet_new_bitstream
static int8 CmdNewBitStream(CRunningScript* pScript)
{
    CleoWriteInt(pScript, (int32)NewBitStreamHandle(new RakNet::BitStream, true));
    return 0;
}

// 0B3E=1,samp raknet_delete_bitstream %1d%
static int8 CmdDeleteBitStream(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    auto it = s_BitStreams.find(handle);
    // a hook's isn't the script's to delete
    bool bResult = it != s_BitStreams.end() && it->second.bOwned;
    if (bResult)
        FreeBitStreamHandle(handle);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B3F=1,samp raknet_reset_bitstream %1d%
static int8 CmdResetBitStream(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    if (pBitStream)
        pBitStream->Reset();
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

enum
{
    BS_TYPE_BYTE,
    BS_TYPE_BOOL,
    BS_TYPE_SHORT,
    BS_TYPE_INT,
    BS_TYPE_FLOAT,
    BS_TYPE_ARRAY,
    BS_TYPE_BITSTREAM
};

// 0B40=4,samp raknet_bitstream_write %1d% value %2d% type %3d% size %4d%
static int8 CmdWriteBitStream(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    uint32 value = (uint32)CleoReadInt(pScript);
    int32 type = CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    bool bResult = false;
    if (pBitStream)
    {
        bResult = true;
        switch (type)
        {
            case BS_TYPE_BYTE:
                pBitStream->Write((uint8)value);
                break;
            case BS_TYPE_BOOL:
                pBitStream->Write(value != 0);
                break;
            case BS_TYPE_SHORT:
                pBitStream->Write((uint16)value);
                break;
            case BS_TYPE_INT:
            case BS_TYPE_FLOAT:
                pBitStream->Write(value);
                break;
            case BS_TYPE_ARRAY:
            {
                const char* pData = size > 0 ? (const char*)ScriptMemoryGet(value, size) : NULL;
                bResult = pData != NULL;
                if (pData)
                    pBitStream->Write(pData, size);
                break;
            }
            case BS_TYPE_BITSTREAM:
            {
                RakNet::BitStream* pOther = GetBitStream(value);
                bResult = pOther != NULL;
                if (pOther)
                    pBitStream->Write(pOther, pOther->GetNumberOfBitsUsed());
                break;
            }
            default:
                bResult = false;
                break;
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BE7=3,samp %3d% = raknet_bitstream_read %1d% type %2d%
static int8 CmdReadBitStream(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    int32 type = CleoReadInt(pScript);
    uint32 value = 0;
    bool bResult = false;
    if (pBitStream)
    {
        switch (type)
        {
            case BS_TYPE_BYTE:
            {
                uint8 byte = 0;
                bResult = pBitStream->Read(byte);
                value = byte;
                break;
            }
            case BS_TYPE_BOOL:
            {
                bool bValue = false;
                bResult = pBitStream->Read(bValue);
                value = bValue;
                break;
            }
            case BS_TYPE_SHORT:
            {
                uint16 word = 0;
                bResult = pBitStream->Read(word);
                value = word;
                break;
            }
            case BS_TYPE_INT:
            case BS_TYPE_FLOAT:
                bResult = pBitStream->Read(value);
                break;
        }
    }
    CleoWriteInt(pScript, (int32)value);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BE8=3,samp raknet_bitstream_read_buf %1d% buf %2d% size %3d%
static int8 CmdReadBitStreamArray(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    char* pDest = dest && size > 0 ? (char*)ScriptMemoryGet(dest, size, NULL, true) : NULL;
    CleoSetCondResult(pScript, pBitStream && pDest && pBitStream->Read(pDest, size));
    return 0;
}

// 0BE9-0BED: a bitstream and maybe a number, the condition whether it's one
static int8 CmdBitStreamOffset(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    int32 command = CRunningScript::LastCommand;
    int32 value = command >= 0x0BEB ? CleoReadInt(pScript) : 0;
    if (pBitStream)
    {
        switch (command)
        {
            case 0x0BE9:
                pBitStream->ResetReadPointer();
                break;
            case 0x0BEA:
                pBitStream->ResetWritePointer();
                break;
            case 0x0BEB:
                pBitStream->SetReadOffset(pBitStream->GetReadOffset() + value);
                break;
            case 0x0BEC:
                // within what's written: past it there's no data
                if (value >= 0 && BITS_TO_BYTES(value) <= pBitStream->GetNumberOfBytesUsed())
                    pBitStream->SetWriteOffset(value);
                break;
            case 0x0BED:
                pBitStream->SetReadOffset(value);
                break;
        }
    }
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

// 0BEE-0BF2: a bitstream's number
static int8 CmdBitStreamInfo(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    int32 value = 0;
    if (pBitStream)
    {
        switch (CRunningScript::LastCommand)
        {
            case 0x0BEE:
            case 0x0BF1:
                value = pBitStream->GetNumberOfBitsUsed();
                break;
            case 0x0BEF:
                value = pBitStream->GetNumberOfBytesUsed();
                break;
            case 0x0BF0:
                value = pBitStream->GetNumberOfBitsUsed() - pBitStream->GetReadOffset();
                break;
            case 0x0BF2:
                value = pBitStream->GetReadOffset();
                break;
        }
    }
    CleoWriteInt(pScript, value);
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

// 0BF3=2,samp %2d% = raknet_bitstream_get_data_ptr %1d%
static int8 CmdGetBitStreamData(CRunningScript* pScript)
{
    auto it = s_BitStreams.find((uint32)CleoReadInt(pScript));
    uint32 address = 0;
    if (it != s_BitStreams.end())
    {
        tBitStream& bitStream = it->second;
        // mapped again: writes may have moved it
        if (bitStream.dataAddress)
            ScriptMemoryUnmap(bitStream.dataAddress);
        bitStream.dataAddress = 0;
        size_t size = bitStream.pBitStream->GetNumberOfBytesUsed();
        if (bitStream.pBitStream->GetData() && size)
            bitStream.dataAddress = ScriptMemoryMap(bitStream.pBitStream->GetData(), size, true);
        address = bitStream.dataAddress;
    }
    CleoWriteInt(pScript, (int32)address);
    CleoSetCondResult(pScript, it != s_BitStreams.end());
    return 0;
}

// 0BF4=3,samp raknet_bitstream_decode_string %1d% buf %2d% size %3d%
static int8 CmdDecodeBitStreamString(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    char* pDest = dest && size > 0 ? (char*)ScriptMemoryGet(dest, size, NULL, true) : NULL;
    CleoSetCondResult(pScript, pBitStream && pDest && stringCompressor->DecodeString(pDest, size, pBitStream));
    return 0;
}

// 0BF5=3,samp raknet_bitstream_encode_string %1d% str %2d% size %3d%
static int8 CmdEncodeBitStreamString(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    tStringArg str;
    ReadStringArg(pScript, &str);
    int32 size = CleoReadInt(pScript);
    if (pBitStream)
        stringCompressor->EncodeString(str.p, size, pBitStream);
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

// 0B41=6,samp raknet_send_rpc_ex %1d% bitstream %2d% priority %3d% reliability %4d% channel %5d% timestamp %6d%
static int8 CmdSendRpcWithParams(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    PacketPriority priority = (PacketPriority)CleoReadInt(pScript);
    PacketReliability reliability = (PacketReliability)CleoReadInt(pScript);
    char channel = (char)CleoReadInt(pScript);
    bool bShiftTimestamp = CleoReadInt(pScript) != 0;
    RakClientInterface* pRak = GetRakClient();
    CleoSetCondResult(pScript, pRak && pBitStream && pRak->RPC(&id, pBitStream, priority, reliability, channel, bShiftTimestamp));
    return 0;
}

// 0B42=4,samp raknet_send_bitstream_ex %1d% priority %2d% reliability %3d% channel %4d%
static int8 CmdSendPacketWithParams(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    PacketPriority priority = (PacketPriority)CleoReadInt(pScript);
    PacketReliability reliability = (PacketReliability)CleoReadInt(pScript);
    char channel = (char)CleoReadInt(pScript);
    RakClientInterface* pRak = GetRakClient();
    CleoSetCondResult(pScript, pRak && pBitStream && pRak->Send(pBitStream, priority, reliability, channel));
    return 0;
}

// 0B8A=2,samp raknet_send_rpc %1d% bitstream %2d%
static int8 CmdSendRpcBitStream(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    RakClientInterface* pRak = GetRakClient();
    CleoSetCondResult(pScript, pRak && pBitStream && pRak->RPC(&id, pBitStream, HIGH_PRIORITY, RELIABLE, 0, false));
    return 0;
}

// 0B8B=1,samp raknet_send_bitstream %1d%
static int8 CmdSendPacketBitStream(CRunningScript* pScript)
{
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    RakClientInterface* pRak = GetRakClient();
    CleoSetCondResult(pScript, pRak && pBitStream && pRak->Send(pBitStream, HIGH_PRIORITY, UNRELIABLE_SEQUENCED, 0));
    return 0;
}

// 0BE0=1,raknet_hook_ret %1d%
static int8 CmdHookReturn(CRunningScript* pScript)
{
    EndCallback(pScript, CleoReadInt(pScript) ? CALLBACK_HOOK_TRUE : CALLBACK_HOOK_FALSE);
    return 0;
}

// 0BE1=1,raknet_setup_outgoing_rpc_hook %1p% (0BE2 outgoing packets, 0BE3 incoming rpcs, 0BE4 incoming packets)
static int8 CmdSetHook(CRunningScript* pScript)
{
    int32 label = CleoReadInt(pScript);
    tScriptData& data = GetScriptData(pScript);
    int32 type = CRunningScript::LastCommand - 0x0BE1;
    data.aHookLabels[type] = label;
    data.abHooks[type] = true;
    CleoSetCondResult(pScript, true);
    return 0;
}

enum
{
    HOOK_PARAM_BITSTREAM,
    HOOK_PARAM_ID,
    HOOK_PARAM_PRIORITY,
    HOOK_PARAM_RELIABILITY,
    HOOK_PARAM_ORDERING_CHANNEL,
    HOOK_PARAM_SHIFT_TIMESTAMP,
    NUM_HOOK_PARAMS
};

// 0BE5=2,raknet %2d% = get_hook_param %1d%
static int8 CmdGetHookParam(CRunningScript* pScript)
{
    int32 param = CleoReadInt(pScript);
    int32 value = 0;
    bool bResult = param >= 0 && param < NUM_HOOK_PARAMS && !s_HookFrames.empty();
    if (bResult)
    {
        const tHookFrame& frame = s_HookFrames.back();
        switch (param)
        {
            case HOOK_PARAM_BITSTREAM:
                value = (int32)frame.handle;
                break;
            case HOOK_PARAM_ID:
                value = frame.pData->id;
                break;
            case HOOK_PARAM_PRIORITY:
                value = frame.pData->priority;
                break;
            case HOOK_PARAM_RELIABILITY:
                value = frame.pData->reliability;
                break;
            case HOOK_PARAM_ORDERING_CHANNEL:
                value = frame.pData->orderingChannel;
                break;
            case HOOK_PARAM_SHIFT_TIMESTAMP:
                value = frame.pData->bShiftTimestamp;
                break;
        }
    }
    CleoWriteInt(pScript, value);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BE6=2,raknet set_hook_param %1d% value %2d%
static int8 CmdSetHookParam(CRunningScript* pScript)
{
    int32 param = CleoReadInt(pScript);
    int32 value = CleoReadInt(pScript);
    bool bResult = param >= 0 && param < NUM_HOOK_PARAMS && !s_HookFrames.empty();
    if (bResult)
    {
        tHookFrame& frame = s_HookFrames.back();
        switch (param)
        {
            case HOOK_PARAM_BITSTREAM:
                // another bitstream goes instead
                if (RakNet::BitStream* pBitStream = GetBitStream((uint32)value))
                    frame.pData->pBitStream = pBitStream;
                else
                    bResult = false;
                break;
            case HOOK_PARAM_ID:
                frame.pData->id = value;
                break;
            case HOOK_PARAM_PRIORITY:
                frame.pData->priority = (PacketPriority)value;
                break;
            case HOOK_PARAM_RELIABILITY:
                frame.pData->reliability = (PacketReliability)value;
                break;
            case HOOK_PARAM_ORDERING_CHANNEL:
                frame.pData->orderingChannel = (char)value;
                break;
            case HOOK_PARAM_SHIFT_TIMESTAMP:
                frame.pData->bShiftTimestamp = value != 0;
                break;
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0BF6=2,samp raknet_emul_rpc_receiving %1d% bitstream %2d%
static int8 CmdEmulateIncomingRpc(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    if (pBitStream)
        RakHookEmulateIncomingRpc(id & 0xff, pBitStream);
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

// 0BF7=2,samp raknet_emul_packet_receiving %1d% bitstream %2d%
static int8 CmdEmulateIncomingPacket(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    RakNet::BitStream* pBitStream = ReadBitStream(pScript);
    if (pBitStream)
    {
        // the id, then the bitstream's bytes
        RakNet::BitStream packet;
        packet.Write((uint8)id);
        packet.Write((const char*)pBitStream->GetData(), pBitStream->GetNumberOfBytesUsed());
        RakHookEmulateIncomingPacket(&packet);
    }
    CleoSetCondResult(pScript, pBitStream != NULL);
    return 0;
}

static const char* FindNetName(const tNetName* pNames, size_t count, int32 id)
{
    for (size_t i = 0; i < count; i++)
    {
        if (pNames[i].id == id)
            return pNames[i].pName;
    }
    return NULL;
}

// 0BF8=2,samp %2d% = raknet_get_rpc_name %1d% (0BF9 a packet's)
static int8 CmdGetNetName(CRunningScript* pScript)
{
    int32 id = CleoReadInt(pScript);
    const char* pName =
        CRunningScript::LastCommand == 0x0BF8 ? FindNetName(s_aRpcNames, SDL_arraysize(s_aRpcNames), id) : FindNetName(s_aPacketNames, SDL_arraysize(s_aPacketNames), id);
    WriteAny(pScript, pName ? (int32)StringPointer(pName) : 0, pName ? pName : "");
    CleoSetCondResult(pScript, pName != NULL);
    return 0;
}

// scripts started from one: a copy of the code, run from the label

struct tStartedScript
{
    size_t start;
};

static std::unordered_map<CRunningScript*, tStartedScript> s_StartedScripts;

// the rest of the arguments into the script's first locals
static void ReadLocalsArgs(CRunningScript* pScript, CRunningScript* pTarget)
{
    int32* pLocals = pTarget ? GetLocals(pTarget) : NULL;
    for (int32 i = 0; CleoGetArgType(pScript) != ARGLIST_END; i++)
    {
        int32 value = CleoReadInt(pScript);
        if (pLocals && i < NUM_LOCAL_VARIABLES)
            pLocals[i] = value;
    }
    CleoSkipUnusedArgs(pScript);
}

static CRunningScript* StartScript(const uint8* pCode, size_t size, size_t start, const char* pName)
{
    if (!pCode || start >= size)
        return NULL;
    CCustomScript* pNew = CCustomScripts::StartCode(pCode, size, start, pName);
    if (pNew)
        s_StartedScripts[pNew] = {start};
    return pNew;
}

// 0C6A=-1,%2d% = create_thread_at_label %1p% (its locals)
static int8 CmdStartScriptFromLabel(CRunningScript* pScript)
{
    int32 label = CleoReadInt(pScript);
    CRunningScript* pNew = NULL;
    // a custom script's label: negative, from its start
    CCustomScript* pCustom = CCustomScripts::AsCustom(pScript);
    if (pCustom && label <= 0)
        pNew = StartScript(pCustom->Code.data(), pCustom->Code.size(), (size_t)-label, pScript->ScriptName);
    CleoWriteInt(pScript, pNew ? (int32)ScriptMemoryScriptAddress(pNew) : 0);
    ReadLocalsArgs(pScript, pNew);
    return 0;
}

// 0C6B=-1,%2d% = create_thread_at_pointer %1d% (its locals)
static int8 CmdStartScriptFromPointer(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    size_t available = 0;
    const uint8* pCode = address ? ScriptMemoryGet(address, 1, &available) : NULL;
    CRunningScript* pNew = StartScript(pCode, available, 0, pScript->ScriptName);
    CleoWriteInt(pScript, pNew ? (int32)ScriptMemoryScriptAddress(pNew) : 0);
    ReadLocalsArgs(pScript, pNew);
    return 0;
}

// 0C6C=3,thread %1d% set_local_var %2d% = %3d%
static int8 CmdSetScriptLocal(CRunningScript* pScript)
{
    CRunningScript* pTarget = ScriptMemoryScriptAt((uint32)CleoReadInt(pScript));
    int32 index = CleoReadInt(pScript);
    int32 value = CleoReadInt(pScript);
    if (pTarget && index >= 0 && index < NUM_LOCAL_VARIABLES)
        GetLocals(pTarget)[index] = value;
    return 0;
}

// 0C6D=3,%3d% = thread %1d% get_local_var %2d%
static int8 CmdGetScriptLocal(CRunningScript* pScript)
{
    CRunningScript* pTarget = ScriptMemoryScriptAt((uint32)CleoReadInt(pScript));
    int32 index = CleoReadInt(pScript);
    CleoWriteInt(pScript, pTarget && index >= 0 && index < NUM_LOCAL_VARIABLES ? GetLocals(pTarget)[index] : 0);
    return 0;
}

// 0C6E=1,terminate_thread %1d%: only one started by 0C6A/0C6B
static int8 CmdTerminateStartedScript(CRunningScript* pScript)
{
    CRunningScript* pTarget = ScriptMemoryScriptAt((uint32)CleoReadInt(pScript));
    if (pTarget && s_StartedScripts.count(pTarget))
    {
        CCustomScripts::Terminate((CCustomScript*)pTarget);
        // the script itself: nothing more of it runs
        if (pTarget == pScript)
            return 1;
    }
    return 0;
}

// 0C6F=-1,restart_thread %1d% (its locals)
static int8 CmdRestartScript(CRunningScript* pScript)
{
    CRunningScript* pTarget = ScriptMemoryScriptAt((uint32)CleoReadInt(pScript));
    if (pTarget && pTarget->IsCustomScript && pTarget->bActive)
    {
        auto it = s_StartedScripts.find(pTarget);
        pTarget->PCPointer = pTarget->BaseAddressOfThisScript + (it != s_StartedScripts.end() ? it->second.start : 0);
        pTarget->StackDepth = 0;
        pTarget->CmpFlag = false;
        pTarget->AndOrState = 0;
        pTarget->NotForLatestExpression = false;
        pTarget->ActivateTime = 0;
        memset(GetLocals(pTarget), 0, NUM_LOCAL_VARIABLES * sizeof(int32));
        tScriptData& data = GetScriptData(pTarget);
        data.bPaused = false;
    }
    ReadLocalsArgs(pScript, pTarget && pTarget->IsCustomScript ? pTarget : NULL);
    // restarted itself: it goes on from its start next frame
    return pTarget == pScript ? 1 : 0;
}

// 1337=1,make_script_private %1d%
static int8 CmdMakeScriptPrivate(CRunningScript* pScript)
{
    CleoReadInt(pScript);
    GetScriptData(pScript).bPrivate = true;
    return 0;
}

// 0C92=1,%1d% = get_cleo_version
static int8 CmdGetCleoVersion(CRunningScript* pScript)
{
    // cleo 4.4.4's
    CleoWriteInt(pScript, 0x04040400);
    return 0;
}

// downloads, on threads of their own

#define DOWNLOAD_ACTIVE -1

struct tDownload
{
    std::atomic<int32> state;
    std::atomic<bool> bAbort;
};

static std::map<int32, std::shared_ptr<tDownload>> s_Downloads;
static int32 s_nLastDownload;

static size_t WriteDownload(char* pData, size_t size, size_t count, void* pFile)
{
    return fwrite(pData, size, count, (FILE*)pFile);
}

static int DownloadProgress(void* pDownload, curl_off_t, curl_off_t, curl_off_t, curl_off_t)
{
    return ((tDownload*)pDownload)->bAbort ? 1 : 0;
}

static void Download(std::shared_ptr<tDownload> pDownload, std::string url, std::string path)
{
    FILE* fp = GameFOpen(path.c_str(), "wb");
    if (!fp)
    {
        pDownload->state = CURLE_WRITE_ERROR;
        return;
    }
    CURL* pCurl = curl_easy_init();
    int32 state = CURLE_FAILED_INIT;
    if (pCurl)
    {
        curl_easy_setopt(pCurl, CURLOPT_URL, url.c_str());
        curl_easy_setopt(pCurl, CURLOPT_FOLLOWLOCATION, 1L);
        curl_easy_setopt(pCurl, CURLOPT_WRITEFUNCTION, WriteDownload);
        curl_easy_setopt(pCurl, CURLOPT_WRITEDATA, fp);
        curl_easy_setopt(pCurl, CURLOPT_NOPROGRESS, 0L);
        curl_easy_setopt(pCurl, CURLOPT_XFERINFOFUNCTION, DownloadProgress);
        curl_easy_setopt(pCurl, CURLOPT_XFERINFODATA, pDownload.get());
        curl_easy_setopt(pCurl, CURLOPT_FAILONERROR, 1L);
        state = curl_easy_perform(pCurl);
        curl_easy_cleanup(pCurl);
    }
    fclose(fp);
    pDownload->state = state;
}

// 0C65=3,%3d% = download_url %1d% to_file %2d%
static int8 CmdDownloadFile(CRunningScript* pScript)
{
    std::string url = ReadString(pScript);
    std::string path = ReadString(pScript);
    // the file's folder made first, as sampfuncs did
    std::error_code error;
    char resolved[MAX_RESOLVED_PATH];
    std::filesystem::path folder = std::filesystem::u8path(ResolveGamePath(path.c_str(), resolved, sizeof(resolved))).parent_path();
    if (!folder.empty())
        std::filesystem::create_directories(folder, error);
    std::shared_ptr<tDownload> pDownload = std::make_shared<tDownload>();
    pDownload->state = DOWNLOAD_ACTIVE;
    pDownload->bAbort = false;
    int32 id = ++s_nLastDownload;
    s_Downloads[id] = pDownload;
    std::thread(Download, pDownload, url, path).detach();
    CleoWriteInt(pScript, id);
    return 0;
}

// 0C66=2,%2d% = get_download %1d% state
static int8 CmdGetDownloadState(CRunningScript* pScript)
{
    auto it = s_Downloads.find(CleoReadInt(pScript));
    bool bResult = it != s_Downloads.end();
    CleoWriteInt(pScript, bResult ? it->second->state.load() : 0);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C7D=1,release_download %1d%
static int8 CmdReleaseDownload(CRunningScript* pScript)
{
    auto it = s_Downloads.find(CleoReadInt(pScript));
    bool bResult = it != s_Downloads.end();
    if (bResult)
    {
        it->second->bAbort = true;
        s_Downloads.erase(it);
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// environment and text

// 0C67=3,get_environment_variable %1d% to %2d% size %3d%
static int8 CmdGetEnvironmentVariable(CRunningScript* pScript)
{
    std::string name = ReadString(pScript);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    const char* pValue = SDL_getenv(name.c_str());
    size_t available;
    char* pDest = dest && size > 0 ? (char*)ScriptMemoryGet(dest, 1, &available, true) : NULL;
    bool bResult = pValue && *pValue && pDest;
    if (bResult)
        SDL_strlcpy(pDest, FromUtf8(pValue).c_str(), SDL_min((size_t)size, available));
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C68=3,unicode_string %1d% to_ansi %2d% size %3d%
static int8 CmdUnicodeToAnsi(CRunningScript* pScript)
{
    uint32 src = (uint32)CleoReadInt(pScript);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    size_t srcAvailable = 0, destAvailable = 0;
    const uint8* pSrc = src ? ScriptMemoryGet(src, 2, &srcAvailable) : NULL;
    char* pDest = dest && size > 0 ? (char*)ScriptMemoryGet(dest, 1, &destAvailable, true) : NULL;
    bool bResult = false;
    if (pSrc && pDest)
    {
        // up to the utf-16 terminator
        size_t length = 0;
        while (length + 1 < srcAvailable && (pSrc[length] || pSrc[length + 1]))
            length += 2;
        char* pUtf8 = SDL_iconv_string("UTF-8", "UTF-16LE", (const char*)pSrc, length);
        if (pUtf8)
        {
            SDL_strlcpy(pDest, FromUtf8(pUtf8).c_str(), SDL_min((size_t)size, destAvailable));
            SDL_free(pUtf8);
            bResult = true;
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0C69=3,ansi_string %1d% to_unicode %2d% size %3d%
static int8 CmdAnsiToUnicode(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 count = CleoReadInt(pScript);
    size_t available = 0;
    uint8* pDest = dest && count > 0 ? ScriptMemoryGet(dest, 2, &available, true) : NULL;
    bool bResult = false;
    if (pDest)
    {
        std::string utf8 = ToUtf8(str.p);
        char* pUtf16 = SDL_iconv_string("UTF-16LE", "UTF-8", utf8.c_str(), utf8.size() + 1);
        if (pUtf16)
        {
            // whole characters with the terminator, as MultiByteToWideChar's
            size_t room = SDL_min((size_t)count * 2, available & ~(size_t)1);
            size_t length = 0;
            while (pUtf16[length] || pUtf16[length + 1])
                length += 2;
            bResult = length + 2 <= room;
            if (bResult)
                memcpy(pDest, pUtf16, length + 2);
            else if (room >= 2)
                pDest[0] = pDest[1] = 0;
            SDL_free(pUtf16);
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// keys

static bool s_abKeysDown[256];
static bool s_abKeysDownBefore[256];

// 0C72=2,set_virtual_key %1d% down %2d%
static int8 CmdSetKeyStatus(CRunningScript* pScript)
{
    int32 key = CleoReadInt(pScript);
    bool bDown = CleoReadInt(pScript) != 0;
    EmulateVirtualKey(key, bDown);
    return 0;
}

// 0C73=2,set_char_key %1d% down %2d%
static int8 CmdSetCharacterKeyStatus(CRunningScript* pScript)
{
    int32 c = CleoReadInt(pScript) & 0xff;
    bool bDown = CleoReadInt(pScript) != 0;
    // VkKeyScan's for what the keyboard types without shift
    int32 key = 0;
    if (c >= 'a' && c <= 'z')
        key = c - 'a' + 'A';
    else if ((c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == ' ')
        key = c;
    else
    {
        SDL_Keymod modifiers;
        SDL_Scancode scancode = SDL_GetScancodeFromKey((SDL_Keycode)c, &modifiers);
        key = scancode != SDL_SCANCODE_UNKNOWN ? ScancodeToVirtualKey(scancode) : 0;
    }
    if (key)
        EmulateVirtualKey(key, bDown);
    return 0;
}

// 0C89=1,key_just_pressed %1d%
static int8 CmdKeyJustPressed(CRunningScript* pScript)
{
    int32 key = CleoReadInt(pScript);
    CleoSetCondResult(pScript, key > 0 && key < 256 && s_abKeysDown[key] && !s_abKeysDownBefore[key]);
    return 0;
}

static void UpdateKeys()
{
    memcpy(s_abKeysDownBefore, s_abKeysDown, sizeof(s_abKeysDown));
    GetKeysDown(s_abKeysDown);
}

// clipboard

// 0C8D=1,set_clipboard_text %1d%
static int8 CmdSetClipboardText(CRunningScript* pScript)
{
    tStringArg str;
    ReadStringArg(pScript, &str);
    SDL_SetClipboardText(ToUtf8(str.p).c_str());
    return 0;
}

// 0C8E=2,get_clipboard_text %1d% size %2d%
static int8 CmdGetClipboardText(CRunningScript* pScript)
{
    uint32 dest = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    size_t available = 0;
    char* pDest = dest && size > 0 ? (char*)ScriptMemoryGet(dest, 1, &available, true) : NULL;
    if (pDest)
    {
        char* pText = SDL_GetClipboardText();
        SDL_strlcpy(pDest, FromUtf8(pText ? pText : "").c_str(), SDL_min((size_t)size, available));
        SDL_free(pText);
    }
    CleoSetCondResult(pScript, pDest != NULL);
    return 0;
}

// timers: their label runs every interval, until 0B43

struct tTimer
{
    CRunningScript* pScript;
    int32 label;
    uint32 interval;
    uint32 start;
    bool bActive;
};

static std::map<int32, tTimer> s_Timers;
static int32 s_nLastTimer;

static uint32 TimerNow()
{
    return (uint32)SDL_GetTicks();
}

static void ProcessTimers()
{
    std::vector<int32> due;
    uint32 now = TimerNow();
    for (auto& it : s_Timers)
    {
        if (it.second.bActive && now - it.second.start >= it.second.interval)
            due.push_back(it.first);
    }
    for (int32 id : due)
    {
        // deleted by one before it
        auto it = s_Timers.find(id);
        if (it == s_Timers.end())
            continue;
        it->second.start = now;
        tTimer timer = it->second;
        RunCallback(timer.pScript, timer.label);
    }
}

static tTimer* ReadTimer(CRunningScript* pScript)
{
    auto it = s_Timers.find(CleoReadInt(pScript));
    return it != s_Timers.end() ? &it->second : NULL;
}

// 0C74=3,%3d% = create_timer_interval %1d% on_label %2p%
static int8 CmdCreateTimer(CRunningScript* pScript)
{
    uint32 interval = (uint32)CleoReadInt(pScript);
    int32 label = CleoReadInt(pScript);
    int32 id = ++s_nLastTimer;
    s_Timers[id] = {pScript, label, interval, TimerNow(), true};
    CleoWriteInt(pScript, id);
    CleoSetCondResult(pScript, true);
    return 0;
}

// 0C75=1,delete_timer %1d%
static int8 CmdDeleteTimer(CRunningScript* pScript)
{
    CleoSetCondResult(pScript, s_Timers.erase(CleoReadInt(pScript)) != 0);
    return 0;
}

// 0C76=1,reset_timer %1d%
static int8 CmdResetTimer(CRunningScript* pScript)
{
    tTimer* pTimer = ReadTimer(pScript);
    if (pTimer)
        pTimer->start = TimerNow();
    CleoSetCondResult(pScript, pTimer != NULL);
    return 0;
}

// 0C77=2,set_timer %1d% interval %2d%
static int8 CmdSetTimerInterval(CRunningScript* pScript)
{
    tTimer* pTimer = ReadTimer(pScript);
    uint32 interval = (uint32)CleoReadInt(pScript);
    if (pTimer)
        pTimer->interval = interval;
    CleoSetCondResult(pScript, pTimer != NULL);
    return 0;
}

// 0C78=2,set_timer %1d% active %2d%
static int8 CmdSetTimerStatus(CRunningScript* pScript)
{
    tTimer* pTimer = ReadTimer(pScript);
    bool bActive = CleoReadInt(pScript) != 0;
    if (pTimer)
        pTimer->bActive = bActive;
    CleoSetCondResult(pScript, pTimer != NULL);
    return 0;
}

// 0C79=1,is_timer_active %1d%
static int8 CmdIsTimerActive(CRunningScript* pScript)
{
    tTimer* pTimer = ReadTimer(pScript);
    CleoSetCondResult(pScript, pTimer && pTimer->bActive);
    return 0;
}

// 0C7A=2,%2d% = get_timer %1d% interval (0C7B the time since it last ran, 0C7C the time to the next)
static int8 CmdGetTimerTime(CRunningScript* pScript)
{
    tTimer* pTimer = ReadTimer(pScript);
    uint32 value = 0;
    if (pTimer)
    {
        uint32 elapsed = TimerNow() - pTimer->start;
        if (CRunningScript::LastCommand == 0x0C7A)
            value = pTimer->interval;
        else if (CRunningScript::LastCommand == 0x0C7B)
            value = elapsed;
        else if (elapsed < pTimer->interval)
            value = pTimer->interval - elapsed;
    }
    CleoWriteInt(pScript, (int32)value);
    CleoSetCondResult(pScript, pTimer != NULL);
    return 0;
}

// dxut dialogs: each script's own, gone with it, their events queued for 0B81

#define DIALOG_STRUCT_SIZE 0x208
#define DIALOG_MAX_EVENTS 32

struct tScriptDialog
{
    CDXUTDialog* pDialog;
    CRunningScript* pScript;
    std::deque<std::pair<int32, int32>> events;
};

static std::map<uint32, tScriptDialog*> s_Dialogs;

static void CALLBACK OnDialogEvent(UINT nEvent, int nControlID, CDXUTControl* pControl, void* pUserContext)
{
    tScriptDialog* pDialog = (tScriptDialog*)pUserContext;
    if (pDialog->events.size() >= DIALOG_MAX_EVENTS)
        pDialog->events.pop_front();
    pDialog->events.push_back({(int32)nEvent, nControlID});
}

static tScriptDialog* GetDialog(uint32 handle)
{
    auto it = s_Dialogs.find(handle);
    return it != s_Dialogs.end() ? it->second : NULL;
}

static tScriptDialog* ReadDialog(CRunningScript* pScript)
{
    return GetDialog((uint32)CleoReadInt(pScript));
}

static CDXUTControl* ReadControl(CRunningScript* pScript, tScriptDialog* pDialog)
{
    int32 id = CleoReadInt(pScript);
    return pDialog ? pDialog->pDialog->GetControl(id) : NULL;
}

static void FreeDialog(uint32 handle)
{
    auto it = s_Dialogs.find(handle);
    if (it == s_Dialogs.end())
        return;
    it->second->pDialog->RemoveAllControls();
    delete it->second->pDialog;
    delete it->second;
    s_Dialogs.erase(it);
    ScriptMemoryFree(handle);
}

static void RenderDialogs()
{
    for (auto& dialog : s_Dialogs)
        if (dialog.second->pDialog->GetVisible())
            dialog.second->pDialog->OnRender(10.0f);
}

static bool DialogsMsgProc(UINT message, WPARAM wparam, LPARAM lparam)
{
    for (auto& dialog : s_Dialogs)
        if (dialog.second->pDialog->GetVisible() && dialog.second->pDialog->MsgProc(GuiGetWindow(), message, wparam, lparam))
            return true;
    return false;
}

// 0B80=2,dialog %2d% = create %1d%
static int8 CmdCreateDialog(CRunningScript* pScript)
{
    std::string caption = ToUtf8(ReadString(pScript).c_str());
    uint32 handle = ScriptMemoryAllocate(DIALOG_STRUCT_SIZE);
    if (handle)
    {
        tScriptDialog* pDialog = new tScriptDialog;
        pDialog->pScript = pScript;
        pDialog->pDialog = new CDXUTDialog;
        CDXUTDialog* pDxut = pDialog->pDialog;
        pDxut->Init(g_pDialogResources);
        pDxut->SetCallback(OnDialogEvent, pDialog);
        pDxut->SetBackgroundColors(0x960A0A0A);
        pDxut->SetCaptionText(caption.c_str());
        pDxut->EnableCaption(true);
        pDxut->EnableKeyboardInput(true);
        pDxut->EnableMouseInput(true);
        pDxut->m_bNonUserEvents = false;
        pDxut->SetLocation(0, 0);
        pDxut->SetSize(0, 0);
        pDxut->SetVisible(true);
        s_Dialogs[handle] = pDialog;
    }
    CleoWriteInt(pScript, handle);
    return 0;
}

// 0B81=3,dialog %1d% pop_event_to %2d% control_id_to %3d%
static int8 CmdPopDialogEvent(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    std::pair<int32, int32> event = {0, 0};
    bool bResult = pDialog && !pDialog->events.empty();
    if (bResult)
    {
        event = pDialog->events.front();
        pDialog->events.pop_front();
    }
    CleoWriteInt(pScript, event.first);
    CleoWriteInt(pScript, event.second);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

static void AddControl(tScriptDialog* pDialog, CDXUTControl* pControl, int32 id, int32 x, int32 y, int32 w, int32 h)
{
    if (FAILED(pDialog->pDialog->AddControl(pControl)))
        return;
    pControl->SetID(id);
    pControl->SetLocation(x, y);
    pControl->SetSize(w, h);
}

// 0B82=7,dialog %1d% add_button id %2d% text %3d% pos_XY %4d% %5d% size %6d% %7d%
// 0B83=7,dialog %1d% add_checkbox id %2d% text %3d% pos_XY %4d% %5d% size %6d% %7d%
// 0B88=7,dialog %1d% add_editbox id %2d% text %3d% pos_XY %4d% %5d% size %6d% %7d%
// 0B91=7,dialog %1d% add_static id %2d% text %3d% pos_XY %4d% %5d% size %6d% %7d%
static int8 CmdAddTextControl(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 id = CleoReadInt(pScript);
    std::string text = ToUtf8(ReadString(pScript).c_str());
    int32 x = CleoReadInt(pScript);
    int32 y = CleoReadInt(pScript);
    int32 w = CleoReadInt(pScript);
    int32 h = CleoReadInt(pScript);
    if (!pDialog)
        return 0;
    CDXUTDialog* pDxut = pDialog->pDialog;
    switch (CRunningScript::LastCommand)
    {
        case 0x0B82:
            CDXUTDialogDL::AddButton(pDxut, id, text.c_str(), x, y, w, h);
            break;
        case 0x0B83:
        {
            CDXUTCheckBox* pCheckBox = new CDXUTCheckBox(pDxut);
            AddControl(pDialog, pCheckBox, id, x, y, w, h);
            pCheckBox->SetText(text.c_str());
            break;
        }
        case 0x0B88:
        {
            CDXUTEditBox* pEditBox = new CDXUTEditBox(pDxut);
            AddControl(pDialog, pEditBox, id, x, y, w, h);
            pEditBox->SetText(text.c_str());
            pEditBox->SetTextColor(0xC8FFFFFF);
            pEditBox->SetSelectedTextColor(0xC8000000);
            pEditBox->SetSelectedBackColor(0xC8FFFFFF);
            pEditBox->SetCaretColor(0xC8C8C8C8);
            break;
        }
        case 0x0B91:
        {
            CDXUTStaticDL* pStatic = new CDXUTStaticDL(pDxut);
            AddControl(pDialog, pStatic, id, x, y, w, h);
            pStatic->SetText(text.c_str());
            break;
        }
    }
    return 0;
}

// 0B96=7,dialog %1d% add_slider id %2d% pos_XY %3d% %4d% size %5d% %6d% max %7d%
static int8 CmdAddSlider(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 id = CleoReadInt(pScript);
    int32 x = CleoReadInt(pScript);
    int32 y = CleoReadInt(pScript);
    int32 w = CleoReadInt(pScript);
    int32 h = CleoReadInt(pScript);
    int32 max = CleoReadInt(pScript);
    if (!pDialog)
        return 0;
    CDXUTSlider* pSlider = new CDXUTSlider(pDialog->pDialog);
    AddControl(pDialog, pSlider, id, x, y, w, h);
    pSlider->SetRange(0, max);
    return 0;
}

// 0B99=6,dialog %1d% add_listbox id %2d% pos_XY %3d% %4d% size %5d% %6d%
static int8 CmdAddListBox(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 id = CleoReadInt(pScript);
    int32 x = CleoReadInt(pScript);
    int32 y = CleoReadInt(pScript);
    int32 w = CleoReadInt(pScript);
    int32 h = CleoReadInt(pScript);
    if (pDialog)
        AddControl(pDialog, new CDXUTListBoxDL(pDialog->pDialog), id, x, y, w, h);
    return 0;
}

// 0B84=5,dialog %1d% set_pos_XY %2d% %3d% size %4d% %5d%
static int8 CmdSetDialogRect(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 x = CleoReadInt(pScript);
    int32 y = CleoReadInt(pScript);
    int32 w = CleoReadInt(pScript);
    int32 h = CleoReadInt(pScript);
    if (pDialog)
    {
        pDialog->pDialog->SetLocation(x, y);
        pDialog->pDialog->SetSize(w, h);
    }
    return 0;
}

// 0B85=5,dialog %1d% get_position_to %2d% %3d% size_to %4d% %5d%
static int8 CmdGetDialogRect(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    POINT location = {0, 0};
    int32 w = 0, h = 0;
    if (pDialog)
    {
        location = pDialog->pDialog->GetLocation();
        w = pDialog->pDialog->GetWidth();
        h = pDialog->pDialog->GetHeight();
    }
    CleoWriteInt(pScript, location.x);
    CleoWriteInt(pScript, location.y);
    CleoWriteInt(pScript, w);
    CleoWriteInt(pScript, h);
    return 0;
}

// 0B86=2,dialog %1d% set_visible %2d%
// 0B9F=2,dialog %1d% enable_caption %2d%
// 0BA1=2,dialog %1d% set_minimized %2d%
static int8 CmdSetDialogFlag(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    bool bValue = CleoReadInt(pScript) != 0;
    if (!pDialog)
        return 0;
    switch (CRunningScript::LastCommand)
    {
        case 0x0B86:
            pDialog->pDialog->SetVisible(bValue);
            break;
        case 0x0B9F:
            pDialog->pDialog->EnableCaption(bValue);
            break;
        case 0x0BA1:
            pDialog->pDialog->SetMinimized(bValue);
            break;
    }
    return 0;
}

// 0B87=1,dialog %1d% is_visible
// 0BA0=1,dialog %1d% is_caption_enabled
// 0BA2=1,dialog %1d% is_minimized
// 0BAB=1,dialog %1d% is_exists
static int8 CmdGetDialogFlag(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    bool bResult = false;
    if (pDialog)
    {
        switch (CRunningScript::LastCommand)
        {
            case 0x0B87:
                bResult = pDialog->pDialog->GetVisible();
                break;
            case 0x0BA0:
                bResult = pDialog->pDialog->GetCaptionEnabled();
                break;
            case 0x0BA2:
                bResult = pDialog->pDialog->GetMinimized();
                break;
            case 0x0BAB:
                bResult = true;
                break;
        }
    }
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B89=3,dialog %1d% get_control %2d% text_to %3d%
static int8 CmdGetControlText(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    const char* pText = "";
    if (pControl)
    {
        UINT type = pControl->GetType();
        if (type == DXUT_CONTROL_EDITBOX || type == DXUT_CONTROL_IMEEDITBOX)
            pText = ((CDXUTEditBox*)pControl)->GetText();
        else if (type == DXUT_CONTROL_BUTTON || type == DXUT_CONTROL_STATIC || type == DXUT_CONTROL_CHECKBOX)
            pText = ((CDXUTStaticDL*)pControl)->text;
    }
    WriteUtf8String(pScript, pText);
    return 0;
}

// 0B94=3,dialog %1d% set_control %2d% text %3d%
static int8 CmdSetControlText(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    std::string text = ToUtf8(ReadString(pScript).c_str());
    if (!pControl)
        return 0;
    UINT type = pControl->GetType();
    if (type == DXUT_CONTROL_EDITBOX || type == DXUT_CONTROL_IMEEDITBOX)
        ((CDXUTEditBox*)pControl)->SetText(text.c_str());
    else if (type == DXUT_CONTROL_BUTTON || type == DXUT_CONTROL_STATIC || type == DXUT_CONTROL_CHECKBOX)
        ((CDXUTStaticDL*)pControl)->SetText(text.c_str());
    return 0;
}

// 0B90=3,dialog %1d% control %2d% set_visible %3d%
static int8 CmdSetControlVisible(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    bool bVisible = CleoReadInt(pScript) != 0;
    if (pControl)
    {
        pControl->SetVisible(bVisible);
        pControl->SetEnabled(bVisible);
    }
    return 0;
}

// 0B95=2,dialog %1d% control %2d% is_visible
static int8 CmdIsControlVisible(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    CleoSetCondResult(pScript, pControl && pControl->GetVisible());
    return 0;
}

static CDXUTControl* ReadTypedControl(CRunningScript* pScript, UINT type)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 id = CleoReadInt(pScript);
    return pDialog ? pDialog->pDialog->GetControl(id, type) : NULL;
}

// 0B92=2,dialog %1d% checkbox %2d% is_checked
static int8 CmdIsCheckBoxChecked(CRunningScript* pScript)
{
    CDXUTCheckBox* pCheckBox = (CDXUTCheckBox*)ReadTypedControl(pScript, DXUT_CONTROL_CHECKBOX);
    CleoSetCondResult(pScript, pCheckBox && pCheckBox->GetChecked());
    return 0;
}

// 0B9E=3,dialog %1d% checkbox %2d% set_checked %3d%
static int8 CmdSetCheckBoxChecked(CRunningScript* pScript)
{
    CDXUTCheckBox* pCheckBox = (CDXUTCheckBox*)ReadTypedControl(pScript, DXUT_CONTROL_CHECKBOX);
    bool bChecked = CleoReadInt(pScript) != 0;
    if (pCheckBox)
        pCheckBox->SetChecked(bChecked);
    return 0;
}

// 0BAA=3,dialog %1d% set_checkbox %2d% color %3d%
static int8 CmdSetCheckBoxColor(CRunningScript* pScript)
{
    CDXUTCheckBox* pCheckBox = (CDXUTCheckBox*)ReadTypedControl(pScript, DXUT_CONTROL_CHECKBOX);
    uint32 color = (uint32)CleoReadInt(pScript);
    if (pCheckBox && pCheckBox->GetElement(0))
        pCheckBox->GetElement(0)->TextureColor.Init(color, color, color);
    return 0;
}

// 0B93=2,dialog %1d% set_background_color %2d%
static int8 CmdSetDialogColor(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    if (pDialog)
        pDialog->pDialog->SetBackgroundColors(color);
    return 0;
}

// 0B97=3,dialog %1d% slider %2d% get_value_to %3d%
static int8 CmdGetSliderValue(CRunningScript* pScript)
{
    CDXUTSlider* pSlider = (CDXUTSlider*)ReadTypedControl(pScript, DXUT_CONTROL_SLIDER);
    CleoWriteInt(pScript, pSlider ? pSlider->GetValue() : 0);
    return 0;
}

// 0B98=3,dialog %1d% slider %2d% set_value_to %3d%
static int8 CmdSetSliderValue(CRunningScript* pScript)
{
    CDXUTSlider* pSlider = (CDXUTSlider*)ReadTypedControl(pScript, DXUT_CONTROL_SLIDER);
    int32 value = CleoReadInt(pScript);
    if (pSlider)
        pSlider->SetValue(value);
    return 0;
}

// 0B9A=5,dialog %1d% listbox %2d% insert_element %3d% with_data %4d% after %5d%
static int8 CmdInsertListBoxItem(CRunningScript* pScript)
{
    CDXUTListBoxDL* pListBox = (CDXUTListBoxDL*)ReadTypedControl(pScript, DXUT_CONTROL_LISTBOX);
    std::string text = ToUtf8(ReadString(pScript).c_str());
    int32 data = CleoReadInt(pScript);
    int32 index = CleoReadInt(pScript);
    if (pListBox)
        pListBox->InsertItem(index, text.c_str(), (void*)(uintptr_t)(uint32)data);
    return 0;
}

// 0B9B=4,dialog %1d% listbox %2d% selected_element_to %3d% elements_count_to %4d%
static int8 CmdGetListBoxSelected(CRunningScript* pScript)
{
    CDXUTListBoxDL* pListBox = (CDXUTListBoxDL*)ReadTypedControl(pScript, DXUT_CONTROL_LISTBOX);
    CleoWriteInt(pScript, pListBox ? pListBox->GetSelectedIndex() : -1);
    CleoWriteInt(pScript, pListBox ? pListBox->items.GetSize() : 0);
    return 0;
}

// 0B9C=3,dialog %1d% listbox %2d% delete_element %3d%
static int8 CmdDeleteListBoxItem(CRunningScript* pScript)
{
    CDXUTListBoxDL* pListBox = (CDXUTListBoxDL*)ReadTypedControl(pScript, DXUT_CONTROL_LISTBOX);
    int32 index = CleoReadInt(pScript);
    if (pListBox && index >= 0 && index < pListBox->items.GetSize())
        pListBox->RemoveItem(index);
    return 0;
}

// 0B9D=5,dialog %1d% listbox %2d% element %3d% store_text_to %4d% data_to %5d%
static int8 CmdGetListBoxItem(CRunningScript* pScript)
{
    CDXUTListBoxDL* pListBox = (CDXUTListBoxDL*)ReadTypedControl(pScript, DXUT_CONTROL_LISTBOX);
    int32 index = CleoReadInt(pScript);
    DXUTListBoxItemDL* pItem = pListBox && index >= 0 && index < pListBox->items.GetSize() ? pListBox->GetItem(index) : NULL;
    WriteUtf8String(pScript, pItem ? pItem->text : "");
    CleoWriteInt(pScript, pItem ? (int32)(uintptr_t)pItem->data : 0);
    CleoSetCondResult(pScript, pItem != NULL);
    return 0;
}

// 0BA3=2,dialog %1d% control %2d% free
static int8 CmdDeleteControl(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    int32 id = CleoReadInt(pScript);
    if (pDialog)
        pDialog->pDialog->RemoveControl(id);
    return 0;
}

// 0BA4=1,dialog %1d% free
static int8 CmdDeleteDialog(CRunningScript* pScript)
{
    FreeDialog((uint32)CleoReadInt(pScript));
    return 0;
}

// 0BA5=2,dialog %1d% set_focus_on_control %2d%
static int8 CmdFocusControl(CRunningScript* pScript)
{
    tScriptDialog* pDialog = ReadDialog(pScript);
    CDXUTControl* pControl = ReadControl(pScript, pDialog);
    if (pControl)
        pDialog->pDialog->RequestFocus(pControl);
    return 0;
}

// 0BA6=4,dialog %1d% set_control %2d% size_XY %3d% %4d%
// 0BA8=4,dialog %1d% set_control %2d% pos_XY %3d% %4d%
static int8 CmdSetControlRect(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    int32 a = CleoReadInt(pScript);
    int32 b = CleoReadInt(pScript);
    if (!pControl)
        return 0;
    if (CRunningScript::LastCommand == 0x0BA6)
        pControl->SetSize(a, b);
    else
        pControl->SetLocation(a, b);
    return 0;
}

// 0BA7=4,dialog %1d% get_control %2d% size_to %3d% %4d%
// 0BA9=4,dialog %1d% get_control %2d% pos_to %3d% %4d%
static int8 CmdGetControlRect(CRunningScript* pScript)
{
    CDXUTControl* pControl = ReadControl(pScript, ReadDialog(pScript));
    bool bSize = CRunningScript::LastCommand == 0x0BA7;
    CleoWriteInt(pScript, pControl ? (bSize ? pControl->m_width : pControl->m_x) : 0);
    CleoWriteInt(pScript, pControl ? (bSize ? pControl->m_height : pControl->m_y) : 0);
    return 0;
}

// drawing: what the commands draw goes in a queue, drawn over the gui at the frame's end as sf's present hook did

enum
{
    DRAW_BOX = 1,
    DRAW_TEXT,
    DRAW_LINE,
    DRAW_POLYGON,
    DRAW_TEXTURE,
    DRAW_BEGIN,
    DRAW_END,
    DRAW_VERTEX,
    DRAW_TEXTURE_COORDS,
    DRAW_COLOR,
    DRAW_BIND_TEXTURE,
    DRAW_RENDER_STATE
};

struct tDrawCommand
{
    int32 type;
    float x, y, w, h;
    // line width, rotation in radians
    float value;
    // border size, corners, primitive type, render state
    int32 count;
    uint32 color;
    // border colour, render state value
    uint32 color2;
    // font or texture
    uint32 handle;
    std::string text;
};

static std::vector<tDrawCommand> s_DrawCommands;

// sf's 0x2000 byte vertex buffer
#define MAX_PRIMITIVE_VERTICES 1024

static tDrawCommand& NewDrawCommand(int32 type)
{
    s_DrawCommands.emplace_back();
    tDrawCommand& command = s_DrawCommands.back();
    command.type = type;
    command.x = command.y = command.w = command.h = command.value = 0.0f;
    command.count = 0;
    command.color = command.color2 = 0;
    command.handle = 0;
    return command;
}

// fonts: sf's d3dfont, its handle an address with the line height where sf's struct has it

#define FONT_STRUCT_SIZE 0xE54
#define FONT_HEIGHT_OFFSET 0xE48

enum
{
    FONT_BOLD = 1,
    FONT_ITALIC = 2,
    FONT_BORDER = 4,
    FONT_SHADOW = 8
};

struct tFont
{
    CGuiFont font;
    uint32 flags;
};

static std::unordered_map<uint32, tFont*> s_Fonts;

static tFont* GetFont(uint32 handle)
{
    auto it = s_Fonts.find(handle);
    return it != s_Fonts.end() ? it->second : NULL;
}

static void FreeFont(uint32 handle)
{
    auto it = s_Fonts.find(handle);
    if (it == s_Fonts.end())
        return;
    delete it->second;
    s_Fonts.erase(it);
    ScriptMemoryFree(handle);
}

// textures: the handle has the image's size where sf's struct keeps d3dx's image info

#define TEXTURE_STRUCT_SIZE 0x13C
#define TEXTURE_WIDTH_OFFSET 8
#define TEXTURE_HEIGHT_OFFSET 0xC

struct tTexture
{
    rw::Texture* pTexture;
    int32 width;
    int32 height;
};

static std::unordered_map<uint32, tTexture> s_Textures;

static const tTexture* GetTexture(uint32 handle)
{
    auto it = s_Textures.find(handle);
    return it != s_Textures.end() ? &it->second : NULL;
}

static uint32 NewTexture(const GuiImage& image)
{
    rw::Raster* pRaster = GuiCreateRaster(image, false);
    if (!pRaster)
        return 0;
    uint32 handle = ScriptMemoryAllocate(TEXTURE_STRUCT_SIZE);
    if (!handle)
    {
        pRaster->destroy();
        return 0;
    }
    rw::Texture* pTexture = rw::Texture::create(pRaster);
    pTexture->setFilter(rw::Texture::LINEAR);
    s_Textures[handle] = {pTexture, image.width, image.height};
    ScriptMemoryWrite(handle + TEXTURE_WIDTH_OFFSET, 4, (uint32)image.width);
    ScriptMemoryWrite(handle + TEXTURE_HEIGHT_OFFSET, 4, (uint32)image.height);
    return handle;
}

static void FreeTexture(uint32 handle)
{
    auto it = s_Textures.find(handle);
    if (it == s_Textures.end())
        return;
    it->second.pTexture->destroy();
    s_Textures.erase(it);
    ScriptMemoryFree(handle);
}

// 0B68=6,render draw_line_point1 %1d% %2d% point2 %3d% %4d% width %5d% color %6d%
static int8 CmdDrawLine(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(DRAW_LINE);
    command.x = (float)CleoReadInt(pScript);
    command.y = (float)CleoReadInt(pScript);
    command.w = (float)CleoReadInt(pScript);
    command.h = (float)CleoReadInt(pScript);
    command.value = (float)CleoReadInt(pScript);
    command.color = (uint32)CleoReadInt(pScript);
    return 0;
}

// 0B69=5,render draw_box_pos %1d% %2d% size %3d% %4d% color %5d%
// 0B6A=7,render draw_box_with_border_pos %1d% %2d% size %3d% %4d% color %5d% border_size %6d% border_color %7d%
static int8 CmdDrawBox(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(DRAW_BOX);
    command.x = (float)CleoReadInt(pScript);
    command.y = (float)CleoReadInt(pScript);
    command.w = (float)CleoReadInt(pScript);
    command.h = (float)CleoReadInt(pScript);
    command.color = (uint32)CleoReadInt(pScript);
    if (CRunningScript::LastCommand == 0x0B6A)
    {
        command.count = CleoReadInt(pScript);
        command.color2 = (uint32)CleoReadInt(pScript);
    }
    return 0;
}

// 0B6B=3,render %3d% = font %1d% draw_text %2d% length
static int8 CmdGetTextWidth(CRunningScript* pScript)
{
    tFont* pFont = GetFont((uint32)CleoReadInt(pScript));
    std::string text = ToUtf8(ReadString(pScript).c_str());
    int32 width = 0;
    if (pFont)
    {
        RECT rect = {0, 0, 0, 0};
        pFont->font.DrawTextPlain(text.c_str(), -1, &rect, DT_CALCRECT | DT_NOCLIP, 0xff000000);
        width = rect.right - rect.left;
        if (pFont->flags & FONT_BORDER)
            width += 2;
    }
    CleoWriteInt(pScript, width);
    return 0;
}

// a line's height, what d3dfont keeps
static int32 GetFontHeight(tFont* pFont)
{
    RECT rect = {0, 0, 0, 0};
    pFont->font.DrawTextPlain("A", -1, &rect, DT_CALCRECT | DT_NOCLIP, 0xff000000);
    return rect.bottom - rect.top + (pFont->flags & FONT_BORDER ? 2 : 0);
}

// 0B6C=2,render %2d% = font %1d% draw_height
static int8 CmdGetFontHeight(CRunningScript* pScript)
{
    tFont* pFont = GetFont((uint32)CleoReadInt(pScript));
    CleoWriteInt(pScript, pFont ? GetFontHeight(pFont) : 0);
    return 0;
}

// 0B6D=4,render %4d% = create_font %1d% height %2d% flags %3d%
static int8 CmdCreateFont(CRunningScript* pScript)
{
    std::string face = ReadString(pScript);
    int32 height = CleoReadInt(pScript);
    uint32 flags = (uint32)CleoReadInt(pScript);
    if (face.empty())
        face = "Arial";
    uint32 handle = 0;
    tFont* pFont = new tFont;
    pFont->flags = flags;
    // d3dfont's point size at 96 dpi
    int32 pixels = height * 96 / 72;
    if (pFont->font.Create(-pixels, 0, flags & FONT_BOLD ? 700 : 400, FONT_CHARSET_DEFAULT, FONT_QUALITY_ANTIALIASED, face.c_str()))
        handle = ScriptMemoryAllocate(FONT_STRUCT_SIZE);
    if (handle)
    {
        pFont->font.SetColorTags(true);
        s_Fonts[handle] = pFont;
        float lineHeight = (float)GetFontHeight(pFont);
        uint32 value;
        memcpy(&value, &lineHeight, sizeof(value));
        ScriptMemoryWrite(handle + FONT_HEIGHT_OFFSET, 4, value);
    }
    else
        delete pFont;
    CleoWriteInt(pScript, handle);
    return 0;
}

// 0B6E=1,render release_font %1d%
static int8 CmdReleaseFont(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    bool bResult = GetFont(handle) != NULL;
    FreeFont(handle);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B6F=5,render font %1d% draw_text %2d% pos %3d% %4d% color %5d%
static int8 CmdDrawText(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(DRAW_TEXT);
    command.handle = (uint32)CleoReadInt(pScript);
    command.text = ToUtf8(ReadString(pScript).c_str());
    command.x = (float)CleoReadInt(pScript);
    command.y = (float)CleoReadInt(pScript);
    command.color = (uint32)CleoReadInt(pScript);
    return 0;
}

// 0B70=7,render draw_polygon_pos %1d% %2d% size %3d% %4d% corners %5d% rotation %6d% color %7d%
static int8 CmdDrawPolygon(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(DRAW_POLYGON);
    command.x = (float)CleoReadInt(pScript);
    command.y = (float)CleoReadInt(pScript);
    command.w = (float)CleoReadInt(pScript);
    command.h = (float)CleoReadInt(pScript);
    command.count = CleoReadInt(pScript);
    command.value = CleoReadFloat(pScript) * (PI / 180.0f);
    command.color = (uint32)CleoReadInt(pScript);
    return 0;
}

// 0B71=2,render %2d% = load_texture_from_file %1d%
static int8 CmdLoadTexture(CRunningScript* pScript)
{
    std::string path = ReadString(pScript);
    GuiImage image;
    uint32 handle = !path.empty() && GuiLoadImage(path.c_str(), image) ? NewTexture(image) : 0;
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

// 0C8C=3,render %3d% = load_texture_from_file_in_memory %1d% size %2d%
static int8 CmdLoadTextureFromMemory(CRunningScript* pScript)
{
    uint32 address = (uint32)CleoReadInt(pScript);
    int32 size = CleoReadInt(pScript);
    const uint8* pData = size > 0 ? (const uint8*)ScriptMemoryGet(address, size, NULL, false) : NULL;
    GuiImage image;
    uint32 handle = pData && GuiLoadImageFromMemory(pData, size, image) ? NewTexture(image) : 0;
    CleoWriteInt(pScript, handle);
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

// 0B72=1,render release_texture %1d%
static int8 CmdReleaseTexture(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    bool bResult = GetTexture(handle) != NULL;
    FreeTexture(handle);
    CleoSetCondResult(pScript, bResult);
    return 0;
}

// 0B73=7,render draw_texture %1d% pos %2d% %3d% size %4d% %5d% rotation %6d% color %7d%
static int8 CmdDrawTexture(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    float x = (float)CleoReadInt(pScript);
    float y = (float)CleoReadInt(pScript);
    int32 w = CleoReadInt(pScript);
    int32 h = CleoReadInt(pScript);
    float rotation = CleoReadFloat(pScript);
    uint32 color = (uint32)CleoReadInt(pScript);
    const tTexture* pTexture = GetTexture(handle);
    if (!pTexture)
        return 0;
    tDrawCommand& command = NewDrawCommand(DRAW_TEXTURE);
    command.handle = handle;
    command.x = x;
    command.y = y;
    // 0 is the texture's own size
    command.w = (float)(w ? w : pTexture->width);
    command.h = (float)(h ? h : pTexture->height);
    command.value = rotation * (PI / 180.0f);
    command.color = color;
    return 0;
}

// 0C3B=1,render begin %1d%: d3d's primitive types, 1 points to 6 a triangle fan
static int8 CmdBegin(CRunningScript* pScript)
{
    NewDrawCommand(DRAW_BEGIN).count = CleoReadInt(pScript);
    return 0;
}

// 0C3C=0,render end
static int8 CmdEnd(CRunningScript* pScript)
{
    NewDrawCommand(DRAW_END);
    return 0;
}

// 0C3D=1,render color %1d%
static int8 CmdColor(CRunningScript* pScript)
{
    NewDrawCommand(DRAW_COLOR).color = (uint32)CleoReadInt(pScript);
    return 0;
}

// 0C3E=2,render vertex %1d% %2d%
// 0C3F=2,render set_texture_coords %1d% %2d%
static int8 CmdVertex(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(CRunningScript::LastCommand == 0x0C3E ? DRAW_VERTEX : DRAW_TEXTURE_COORDS);
    command.x = CleoReadFloat(pScript);
    command.y = CleoReadFloat(pScript);
    return 0;
}

// 0C40=1,render bind_texture %1d%
static int8 CmdBindTexture(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    if (handle)
        NewDrawCommand(DRAW_BIND_TEXTURE).handle = handle;
    CleoSetCondResult(pScript, handle != 0);
    return 0;
}

// 0C41=2,%2d% = get_texture_struct %1d%
// 0C42=2,%2d% = get_texture_sprite %1d%
// d3d's texture and sprite: the handle stands for both
static int8 CmdGetTextureObject(CRunningScript* pScript)
{
    uint32 handle = (uint32)CleoReadInt(pScript);
    uint32 result = GetTexture(handle) ? handle : 0;
    CleoWriteInt(pScript, result);
    CleoSetCondResult(pScript, result != 0);
    return 0;
}

// 0C43=3,get_texture_size %1d% %2d% %3d%
static int8 CmdGetTextureSize(CRunningScript* pScript)
{
    const tTexture* pTexture = GetTexture((uint32)CleoReadInt(pScript));
    CleoWriteInt(pScript, pTexture ? pTexture->width : 0);
    CleoWriteInt(pScript, pTexture ? pTexture->height : 0);
    CleoSetCondResult(pScript, pTexture != NULL);
    return 0;
}

// 0C44=2,render set_render_state %1d% value %2d%
static int8 CmdSetRenderState(CRunningScript* pScript)
{
    tDrawCommand& command = NewDrawCommand(DRAW_RENDER_STATE);
    command.count = CleoReadInt(pScript);
    command.color2 = (uint32)CleoReadInt(pScript);
    return 0;
}

// the queue's drawing

struct tVertex
{
    float x, y, u, v;
    uint32 color;
};

static void DrawVertices(rw::PrimitiveType type, const tVertex* pVertices, int32 count, rw::Raster* pRaster)
{
    static rw::RWDEVICE::Im2DVertex aVertices[MAX_PRIMITIVE_VERTICES];
    if (count <= 0)
        return;
    count = SDL_min(count, (int32)MAX_PRIMITIVE_VERTICES);
    for (int32 i = 0; i < count; i++)
        GuiSetVertex(aVertices[i], pVertices[i].x, pVertices[i].y, pVertices[i].u, pVertices[i].v, pVertices[i].color);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRaster);
    rw::im2d::RenderPrimitive(type, aVertices, count);
}

static void DrawBox(float x, float y, float w, float h, uint32 color)
{
    tVertex aVertices[4] = {{x, y, 0.0f, 0.0f, color}, {x + w, y, 0.0f, 0.0f, color}, {x, y + h, 0.0f, 0.0f, color}, {x + w, y + h, 0.0f, 0.0f, color}};
    DrawVertices(rw::PRIMTYPETRISTRIP, aVertices, 4, NULL);
}

static void DrawFontText(tFont* pFont, const std::string& text, float x, float y, uint32 color)
{
    uint32 black = color & 0xFF000000;
    RECT rect = {(LONG)x, (LONG)y, (LONG)x, (LONG)y};
    if (pFont->flags & FONT_BORDER)
    {
        for (int32 dy = 0; dy <= 2; dy++)
        {
            for (int32 dx = 0; dx <= 2; dx++)
            {
                if (dx == 1 && dy == 1)
                    continue;
                RECT border = rect;
                OffsetRect(&border, dx, dy);
                pFont->font.DrawTextPlain(text.c_str(), -1, &border, DT_NOCLIP, black);
            }
        }
        OffsetRect(&rect, 1, 1);
    }
    if (pFont->flags & FONT_SHADOW)
    {
        RECT shadow = rect;
        OffsetRect(&shadow, 1, 1);
        pFont->font.DrawTextPlain(text.c_str(), -1, &shadow, DT_NOCLIP, black);
    }
    pFont->font.DrawTextA(true, text.c_str(), -1, &rect, DT_NOCLIP, color);
}

static void DrawTexture(const tDrawCommand& command)
{
    const tTexture* pTexture = GetTexture(command.handle);
    if (!pTexture)
        return;
    // rotated about its middle, as d3dx's sprite transform did
    float cx = command.x + command.w * 0.5f, cy = command.y + command.h * 0.5f;
    float c = cosf(command.value), s = sinf(command.value);
    float ax[4] = {-0.5f, 0.5f, -0.5f, 0.5f};
    float ay[4] = {-0.5f, -0.5f, 0.5f, 0.5f};
    tVertex aVertices[4];
    for (int32 i = 0; i < 4; i++)
    {
        float px = ax[i] * command.w, py = ay[i] * command.h;
        aVertices[i] = {cx + px * c - py * s, cy + px * s + py * c, ax[i] + 0.5f, ay[i] + 0.5f, command.color};
    }
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    DrawVertices(rw::PRIMTYPETRISTRIP, aVertices, 4, pTexture->pTexture->raster);
}

// d3d's render states that have a librw one
static int32 GetRwRenderState(int32 state)
{
    switch (state)
    {
        case 7:
            return rw::ZTESTENABLE;
        case 14:
            return rw::ZWRITEENABLE;
        case 19:
            return rw::SRCBLEND;
        case 20:
            return rw::DESTBLEND;
        case 22:
            return rw::CULLMODE;
        case 27:
            return rw::VERTEXALPHA;
        case 28:
            return rw::FOGENABLE;
    }
    return -1;
}

static void Render(bool bDraw)
{
    if (bDraw && !s_DrawCommands.empty())
    {
        std::vector<std::pair<int32, uint32>> savedStates;
        std::vector<tVertex> vertices;
        bool bPrimitive = false;
        int32 primitiveType = 0;
        uint32 color = 0xFFFFFFFF;
        float u = 0.0f, v = 0.0f;
        rw::Raster* pPrimitiveRaster = NULL;
        rw::SetRenderState(rw::VERTEXALPHA, TRUE);
        for (const tDrawCommand& command : s_DrawCommands)
        {
            switch (command.type)
            {
                case DRAW_BOX:
                    if (command.count < 1)
                        DrawBox(command.x, command.y, command.w, command.h, command.color);
                    else
                    {
                        float b = (float)command.count;
                        DrawBox(command.x, command.y, command.w, b, command.color2);
                        DrawBox(command.x, command.y + command.h - b, command.w, b, command.color2);
                        DrawBox(command.x, command.y + b, b, command.h - b * 2.0f, command.color2);
                        DrawBox(command.x + command.w - b, command.y + b, b, command.h - b * 2.0f, command.color2);
                        DrawBox(command.x + b, command.y + b, command.w - b * 2.0f, command.h - b * 2.0f, command.color);
                    }
                    break;
                case DRAW_TEXT:
                    if (tFont* pFont = GetFont(command.handle))
                        DrawFontText(pFont, command.text, command.x, command.y, command.color);
                    break;
                case DRAW_LINE:
                {
                    // a quad the width across the line
                    float dx = command.w - command.x, dy = command.h - command.y;
                    float length = sqrtf(dx * dx + dy * dy);
                    if (length <= 0.0f)
                        break;
                    float nx = -dy / length * command.value * 0.5f, ny = dx / length * command.value * 0.5f;
                    tVertex aVertices[4] = {{command.x + nx, command.y + ny, 0.0f, 0.0f, command.color},
                                            {command.w + nx, command.h + ny, 0.0f, 0.0f, command.color},
                                            {command.x - nx, command.y - ny, 0.0f, 0.0f, command.color},
                                            {command.w - nx, command.h - ny, 0.0f, 0.0f, command.color}};
                    DrawVertices(rw::PRIMTYPETRISTRIP, aVertices, 4, NULL);
                    break;
                }
                case DRAW_POLYGON:
                {
                    // a fan about the position, corners + 1 points round to close it
                    if (command.count <= 0)
                        break;
                    std::vector<tVertex> fan;
                    fan.push_back({command.x, command.y, 0.0f, 0.0f, command.color});
                    float step = 2.0f * PI / command.count;
                    for (int32 i = command.count; i >= 0 && (int32)fan.size() < MAX_PRIMITIVE_VERTICES; i--)
                    {
                        float angle = i * step + command.value;
                        fan.push_back({command.x - cosf(angle) * command.w * 0.5f, command.y - sinf(angle) * command.h * 0.5f, 0.0f, 0.0f, command.color});
                    }
                    DrawVertices(rw::PRIMTYPETRIFAN, fan.data(), (int32)fan.size(), NULL);
                    break;
                }
                case DRAW_TEXTURE:
                    DrawTexture(command);
                    break;
                case DRAW_BEGIN:
                    bPrimitive = command.count >= 1 && command.count <= 6;
                    primitiveType = command.count;
                    vertices.clear();
                    break;
                case DRAW_END:
                    if (bPrimitive)
                    {
                        static const rw::PrimitiveType aTypes[7] = {rw::PRIMTYPENONE,    rw::PRIMTYPEPOINTLIST, rw::PRIMTYPELINELIST, rw::PRIMTYPEPOLYLINE,
                                                                    rw::PRIMTYPETRILIST, rw::PRIMTYPETRISTRIP,  rw::PRIMTYPETRIFAN};
                        DrawVertices(aTypes[primitiveType], vertices.data(), (int32)vertices.size(), pPrimitiveRaster);
                    }
                    bPrimitive = false;
                    pPrimitiveRaster = NULL;
                    vertices.clear();
                    break;
                case DRAW_VERTEX:
                    if (bPrimitive && vertices.size() < MAX_PRIMITIVE_VERTICES)
                        vertices.push_back({command.x, command.y, u, v, color});
                    break;
                case DRAW_TEXTURE_COORDS:
                    u = command.x;
                    v = command.y;
                    break;
                case DRAW_COLOR:
                    color = command.color;
                    break;
                case DRAW_BIND_TEXTURE:
                    if (bPrimitive)
                    {
                        const tTexture* pTexture = GetTexture(command.handle);
                        pPrimitiveRaster = pTexture ? pTexture->pTexture->raster : NULL;
                    }
                    break;
                case DRAW_RENDER_STATE:
                {
                    int32 state = GetRwRenderState(command.count);
                    if (state < 0)
                        break;
                    bool bSaved = false;
                    for (auto& saved : savedStates)
                        bSaved |= saved.first == state;
                    if (!bSaved)
                        savedStates.push_back({state, rw::GetRenderState(state)});
                    rw::SetRenderState(state, command.color2);
                    break;
                }
            }
        }
        // the frame's states back, the cursor's drawn after
        for (auto it = savedStates.rbegin(); it != savedStates.rend(); ++it)
            rw::SetRenderState(it->first, it->second);
        rw::SetRenderState(rw::VERTEXALPHA, TRUE);
        rw::SetRenderStatePtr(rw::TEXTURERASTER, NULL);
    }
    s_DrawCommands.clear();
    if (bDraw)
        RenderDialogs();
}

// lifecycle

static void RegisterSampFuncsCommands()
{
    // what isn't done reads its arguments and does nothing
    for (const tOpcodeInfo& info : s_aOpcodes)
        CleoRegisterCommand(info.command, NotSupported);

    CleoRegisterCommand(0x0AF6, CmdForceSpawn);
    CleoRegisterCommand(0x0AF8, CmdAddMessageToChat);
    CleoRegisterCommand(0x0AF9, CmdSendChat);
    CleoRegisterCommand(0x0AFA, CmdIsSampAvailable);
    CleoRegisterCommand(0x0AFB, CmdRequestClass);
    CleoRegisterCommand(0x0AFC, CmdSendScmEvent);
    CleoRegisterCommand(0x0AFD, CmdSetSpecialAction);
    CleoRegisterCommand(0x0AFE, CmdSendDeathByPlayer);
    CleoRegisterCommand(0x0AFF, CmdGetCarById);
    CleoRegisterCommand(0x0B20, CmdGetPlayerCharById);
    CleoRegisterCommand(0x0B21, CmdIsChatInputVisible);
    CleoRegisterCommand(0x0B22, CmdSetSendRate);
    CleoRegisterCommand(0x0B23, CmdIsPlayerConnected);
    CleoRegisterCommand(0x0B25, CmdGetPlayerHealth);
    CleoRegisterCommand(0x0B26, CmdGetPlayerArmour);
    CleoRegisterCommand(0x0B27, CmdSetGameState);
    CleoRegisterCommand(0x0B28, CmdDisconnect);
    CleoRegisterCommand(0x0B29, CmdSetMyNickname);
    CleoRegisterCommand(0x0B2A, CmdGetPlayerPing);
    CleoRegisterCommand(0x0B2B, CmdGetPlayerId);
    CleoRegisterCommand(0x0B2C, CmdGetCarId);
    CleoRegisterCommand(0x0B2F, CmdGetStreamedOutPlayerCoords);
    CleoRegisterCommand(0x0B30, CmdSendEnterCar);
    CleoRegisterCommand(0x0B31, CmdSendExitCar);
    CleoRegisterCommand(0x0B32, CmdSendSpawn);
    CleoRegisterCommand(0x0B33, CmdSendDamageCar);
    CleoRegisterCommand(0x0B34, CmdRegisterChatCommand);
    CleoRegisterCommand(0x0B35, CmdGetCommandParams);
    CleoRegisterCommand(0x0B36, CmdGetPlayerNickname);
    CleoRegisterCommand(0x0B37, CmdGetPlayerColor);
    CleoRegisterCommand(0x0B38, CmdConnect);
    CleoRegisterCommand(0x0B39, CmdGetServerAddress);
    CleoRegisterCommand(0x0B3A, CmdGetServerName);
    CleoRegisterCommand(0x0B3B, CmdShowDialog);
    CleoRegisterCommand(0x0B3C, CmdHasDialogResponded);
    CleoRegisterCommand(0x0B3D, CmdNewBitStream);
    CleoRegisterCommand(0x0B3E, CmdDeleteBitStream);
    CleoRegisterCommand(0x0B3F, CmdResetBitStream);
    CleoRegisterCommand(0x0B40, CmdWriteBitStream);
    CleoRegisterCommand(0x0B41, CmdSendRpcWithParams);
    CleoRegisterCommand(0x0B42, CmdSendPacketWithParams);
    CleoRegisterCommand(0x0B43, CmdCommandReturn);
    CleoRegisterCommand(0x0B44, CmdCreateLabel);
    CleoRegisterCommand(0x0B45, CmdDeleteLabel);
    CleoRegisterCommand(0x0B46, CmdDoesLabelExist);
    CleoRegisterCommand(0x0B47, CmdCloseDialogWithButton);
    CleoRegisterCommand(0x0B48, CmdGetDialogListItem);
    CleoRegisterCommand(0x0B49, CmdSelectDialogListItem);
    CleoRegisterCommand(0x0B4A, CmdGetDialogEditboxText);
    CleoRegisterCommand(0x0B4B, CmdSetDialogEditboxText);
    CleoRegisterCommand(0x0B4C, CmdIsDialogActive);
    CleoRegisterCommand(0x0B4D, CmdGetDialogStyle);
    CleoRegisterCommand(0x0B4E, CmdGetDialogId);
    CleoRegisterCommand(0x0B4F, CmdGetGameState);
    CleoRegisterCommand(0x0B50, CmdGetObjectById);
    CleoRegisterCommand(0x0B51, CmdGetPickupById);
    CleoRegisterCommand(0x0B52, CmdGetObjectId);
    CleoRegisterCommand(0x0B53, CmdGetPickupId);
    CleoRegisterCommand(0x0B54, CmdGetDialogListItemsCount);
    CleoRegisterCommand(0x0B55, CmdWorldToScreen);
    CleoRegisterCommand(0x0B56, CmdSetButton);
    CleoRegisterCommand(0x0B57, CmdGetPlayerAnimation);
    CleoRegisterCommand(0x0B58, CmdGetAnimationName);
    CleoRegisterCommand(0x0B59, CmdGetAnimationId);
    CleoRegisterCommand(0x0B5A, CmdGetScreenResolution);
    CleoRegisterCommand(0x0B5B, CmdGetDialogListItemText);
    CleoRegisterCommand(0x0B5C, CmdIsPlayerPaused);
    CleoRegisterCommand(0x0B5D, CmdSetCursorVisibility);
    CleoRegisterCommand(0x0B5E, CmdGetCursorCoords);
    CleoRegisterCommand(0x0B5F, CmdWindowToGameScreen);
    CleoRegisterCommand(0x0B60, CmdGameToWindowScreen);
    CleoRegisterCommand(0x0B61, CmdIsMyPlayerSpawned);
    CleoRegisterCommand(0x0B62, CmdGetPlayerSpecialAction);
    CleoRegisterCommand(0x0B63, CmdUnregisterChatCommand);
    CleoRegisterCommand(0x0B64, CmdIsPlayerNpc);
    CleoRegisterCommand(0x0B65, CmdGetPlayerScore);
    CleoRegisterCommand(0x0B66, CmdHexToArgb);
    CleoRegisterCommand(0x0B67, CmdArgbToHex);
    CleoRegisterCommand(0x0B74, CmdSetChatLine);
    CleoRegisterCommand(0x0B75, CmdGetChatLine);
    CleoRegisterCommand(0x0B76, CmdSetChatInputText);
    CleoRegisterCommand(0x0B77, CmdGetChatInputText);
    CleoRegisterCommand(0x0B78, CmdLogToConsole);
    CleoRegisterCommand(0x0B79, CmdSetChatInputVisibility);
    CleoRegisterCommand(0x0B8A, CmdSendRpcBitStream);
    CleoRegisterCommand(0x0B8B, CmdSendPacketBitStream);
    CleoRegisterCommand(0x0B8C, CmdIsCursorActive);
    CleoRegisterCommand(0x0B8D, CmdSetCursorMode);
    CleoRegisterCommand(0x0B8E, CmdGetCursorMode);
    CleoRegisterCommand(0x0B8F, CmdScreenToWorld);
    CleoRegisterCommand(0x0BBA, CmdStoreOnFootData);
    CleoRegisterCommand(0x0BBB, CmdStoreInCarData);
    CleoRegisterCommand(0x0BBC, CmdStorePassengerData);
    CleoRegisterCommand(0x0BBD, CmdStoreTrailerData);
    CleoRegisterCommand(0x0BBE, CmdStoreAimData);
    CleoRegisterCommand(0x0BBF, CmdSendRconCommand);
    CleoRegisterCommand(0x0BC0, CmdSendOnFootData);
    CleoRegisterCommand(0x0BC1, CmdSendInCarData);
    CleoRegisterCommand(0x0BC2, CmdSendPassengerData);
    CleoRegisterCommand(0x0BC3, CmdSendAimData);
    CleoRegisterCommand(0x0BC4, CmdSendBulletData);
    CleoRegisterCommand(0x0BC5, CmdSendTrailerData);
    CleoRegisterCommand(0x0BC6, CmdSendUnoccupiedData);
    CleoRegisterCommand(0x0BC7, CmdSendSpectatorData);
    CleoRegisterCommand(0x0BC8, CmdSendClickPlayer);
    CleoRegisterCommand(0x0BC9, CmdSendDialogResponse);
    CleoRegisterCommand(0x0BCA, CmdSendClickTextDraw);
    CleoRegisterCommand(0x0BCB, CmdSendGiveDamage);
    CleoRegisterCommand(0x0BCC, CmdSendTakeDamage);
    CleoRegisterCommand(0x0BCD, CmdSendEditObject);
    CleoRegisterCommand(0x0BCE, CmdSendEditAttachedObject);
    CleoRegisterCommand(0x0BCF, CmdSendInteriorChange);
    CleoRegisterCommand(0x0BD0, CmdSendRequestSpawn);
    CleoRegisterCommand(0x0BD1, CmdSendPickedUpPickup);
    CleoRegisterCommand(0x0BD2, CmdSendMenuSelectRow);
    CleoRegisterCommand(0x0BD3, CmdSendQuitMenu);
    CleoRegisterCommand(0x0BD4, CmdSendCarDestroyed);
    CleoRegisterCommand(0x0BD5, CmdIsScoreboardVisible);
    CleoRegisterCommand(0x0BD6, CmdSetScoreboardVisibility);
    CleoRegisterCommand(0x0BD7, CmdGetDialogContent);
    CleoRegisterCommand(0x0BD8, CmdGetDialogTitle);
    CleoRegisterCommand(0x0BD9, CmdSetDialogClientside);
    CleoRegisterCommand(0x0BDA, CmdIsDialogClientside);
    CleoRegisterCommand(0x0BDB, CmdIsChatVisible);
    CleoRegisterCommand(0x0BDC, CmdGetChatDisplayMode);
    CleoRegisterCommand(0x0BDD, CmdSetChatDisplayMode);
    CleoRegisterCommand(0x0BDE, CmdPauseScript);
    CleoRegisterCommand(0x0BDF, CmdResumeScript);
    CleoRegisterCommand(0x0BE0, CmdHookReturn);
    CleoRegisterCommand(0x0BE1, CmdSetHook);
    CleoRegisterCommand(0x0BE2, CmdSetHook);
    CleoRegisterCommand(0x0BE3, CmdSetHook);
    CleoRegisterCommand(0x0BE4, CmdSetHook);
    CleoRegisterCommand(0x0BE5, CmdGetHookParam);
    CleoRegisterCommand(0x0BE6, CmdSetHookParam);
    CleoRegisterCommand(0x0BE7, CmdReadBitStream);
    CleoRegisterCommand(0x0BE8, CmdReadBitStreamArray);
    CleoRegisterCommand(0x0BE9, CmdBitStreamOffset);
    CleoRegisterCommand(0x0BEA, CmdBitStreamOffset);
    CleoRegisterCommand(0x0BEB, CmdBitStreamOffset);
    CleoRegisterCommand(0x0BEC, CmdBitStreamOffset);
    CleoRegisterCommand(0x0BED, CmdBitStreamOffset);
    CleoRegisterCommand(0x0BEE, CmdBitStreamInfo);
    CleoRegisterCommand(0x0BEF, CmdBitStreamInfo);
    CleoRegisterCommand(0x0BF0, CmdBitStreamInfo);
    CleoRegisterCommand(0x0BF1, CmdBitStreamInfo);
    CleoRegisterCommand(0x0BF2, CmdBitStreamInfo);
    CleoRegisterCommand(0x0BF3, CmdGetBitStreamData);
    CleoRegisterCommand(0x0BF4, CmdDecodeBitStreamString);
    CleoRegisterCommand(0x0BF5, CmdEncodeBitStreamString);
    CleoRegisterCommand(0x0BF6, CmdEmulateIncomingRpc);
    CleoRegisterCommand(0x0BF7, CmdEmulateIncomingPacket);
    CleoRegisterCommand(0x0BF8, CmdGetNetName);
    CleoRegisterCommand(0x0BF9, CmdGetNetName);
    CleoRegisterCommand(0x0BFA, CmdPushLocals);
    CleoRegisterCommand(0x0BFB, CmdPopLocals);
    CleoRegisterCommand(0x0BFC, CmdSetGlobalVariable);
    CleoRegisterCommand(0x0BFD, CmdGetGlobalVariable);
    CleoRegisterCommand(0x0BFE, CmdGetTickCount);
    CleoRegisterCommand(0x0BFF, CmdProcessLineOfSight);
    CleoRegisterCommand(0x0C00, CmdAbs);
    CleoRegisterCommand(0x0C01, CmdMathFunction);
    CleoRegisterCommand(0x0C02, CmdMathFunction);
    CleoRegisterCommand(0x0C03, CmdMathFunction);
    CleoRegisterCommand(0x0C04, CmdMathFunction);
    CleoRegisterCommand(0x0C05, CmdMathFunction);
    CleoRegisterCommand(0x0C06, CmdMathFunction);
    CleoRegisterCommand(0x0C07, CmdMathFunction);
    CleoRegisterCommand(0x0C08, CmdMathFunction);
    CleoRegisterCommand(0x0C09, CmdPow);
    CleoRegisterCommand(0x0C0A, CmdMathFunction);
    CleoRegisterCommand(0x0C0B, CmdMathFunction);
    CleoRegisterCommand(0x0C0C, CmdReadMemoryWithOffset);
    CleoRegisterCommand(0x0C0D, CmdWriteMemoryWithOffset);
    CleoRegisterCommand(0x0C0E, CmdReadArrayElement);
    CleoRegisterCommand(0x0C0F, CmdWriteArrayElement);
    CleoRegisterCommand(0x0C10, CmdMemCopy);
    CleoRegisterCommand(0x0C11, CmdMemFill);
    CleoRegisterCommand(0x0C12, CmdMemCompare);
    CleoRegisterCommand(0x0C13, CmdStrCopy);
    CleoRegisterCommand(0x0C14, CmdStrEqual);
    CleoRegisterCommand(0x0C15, CmdStrCat);
    CleoRegisterCommand(0x0C16, CmdStrTok);
    CleoRegisterCommand(0x0C17, CmdStrLen);
    CleoRegisterCommand(0x0C18, CmdStrSearch);
    CleoRegisterCommand(0x0C19, CmdStrSpan);
    CleoRegisterCommand(0x0C1A, CmdAtoi);
    CleoRegisterCommand(0x0C1B, CmdAtof);
    CleoRegisterCommand(0x0C1C, CmdItoa);
    CleoRegisterCommand(0x0C1D, CmdReadArrayElement);
    CleoRegisterCommand(0x0C1E, CmdWriteArrayElement);
    CleoRegisterCommand(0x0C1F, CmdGetElementPointer);
    CleoRegisterCommand(0x0C20, CmdWriteStringToElement);
    CleoRegisterCommand(0x0C21, CmdStrEqual);
    CleoRegisterCommand(0x0C22, CmdBinToHex);
    CleoRegisterCommand(0x0C23, CmdHexToBin);
    CleoRegisterCommand(0x0C24, CmdStrNCopy);
    CleoRegisterCommand(0x0C25, CmdStrNEqual);
    CleoRegisterCommand(0x0C26, CmdStrTransform);
    CleoRegisterCommand(0x0C27, CmdStrCat);
    CleoRegisterCommand(0x0C28, CmdStrTransform);
    CleoRegisterCommand(0x0C29, CmdStrSearch);
    CleoRegisterCommand(0x0C2A, CmdStrChr);
    CleoRegisterCommand(0x0C2B, CmdStrSearch);
    CleoRegisterCommand(0x0C2C, CmdStrChr);
    CleoRegisterCommand(0x0C2D, CmdStrTransform);
    CleoRegisterCommand(0x0C2E, CmdStrSpan);
    CleoRegisterCommand(0x0C2F, CmdStrToL);
    CleoRegisterCommand(0x0C30, CmdMatrixToQuat);
    CleoRegisterCommand(0x0C31, CmdQuatToMatrix);
    CleoRegisterCommand(0x0C32, CmdAxesToQuat);
    CleoRegisterCommand(0x0C33, CmdQuatToAxes);
    CleoRegisterCommand(0x0C34, CmdRegisterGlobalFunction);
    CleoRegisterCommand(0x0C35, CmdCallGlobalFunction);
    CleoRegisterCommand(0x0C36, CmdGlobalFunctionReturn);
    CleoRegisterCommand(0x0C37, CmdIsGlobalFunctionRegistered);
    CleoRegisterCommand(0x0C38, CmdGetGlobalFunctionOrigin);
    CleoRegisterCommand(0x0C39, CmdUnregisterGlobalFunction);
    CleoRegisterCommand(0x0C3A, CmdStringPointer);
    CleoRegisterCommand(0x0C45, CmdCreateLabelWithId);
    CleoRegisterCommand(0x0C46, CmdGetLabelParams);
    CleoRegisterCommand(0x0C47, CmdSetLabelText);
    CleoRegisterCommand(0x0C48, CmdCreateTextDraw);
    CleoRegisterCommand(0x0C49, CmdSetTextDrawBox);
    CleoRegisterCommand(0x0C4A, CmdSetTextDrawAlignment);
    CleoRegisterCommand(0x0C4B, CmdSetTextDrawProportional);
    CleoRegisterCommand(0x0C4C, CmdSetTextDrawStyle);
    CleoRegisterCommand(0x0C4D, CmdSetTextDrawShadow);
    CleoRegisterCommand(0x0C4E, CmdSetTextDrawOutline);
    CleoRegisterCommand(0x0C4F, CmdSetTextDrawModel);
    CleoRegisterCommand(0x0C50, CmdSetTextDrawText);
    CleoRegisterCommand(0x0C51, CmdSetTextDrawPosition);
    CleoRegisterCommand(0x0C52, CmdSetTextDrawLetter);
    CleoRegisterCommand(0x0C53, CmdGetTextDrawBox);
    CleoRegisterCommand(0x0C54, CmdGetTextDrawAlignment);
    CleoRegisterCommand(0x0C55, CmdGetTextDrawProportional);
    CleoRegisterCommand(0x0C56, CmdGetTextDrawStyle);
    CleoRegisterCommand(0x0C57, CmdGetTextDrawShadow);
    CleoRegisterCommand(0x0C58, CmdGetTextDrawOutline);
    CleoRegisterCommand(0x0C59, CmdGetTextDrawModel);
    CleoRegisterCommand(0x0C5A, CmdGetTextDrawText);
    CleoRegisterCommand(0x0C5B, CmdGetTextDrawPosition);
    CleoRegisterCommand(0x0C5C, CmdGetTextDrawLetter);
    CleoRegisterCommand(0x0C5D, CmdDoesTextDrawExist);
    CleoRegisterCommand(0x0C5E, CmdDeleteTextDraw);
    CleoRegisterCommand(0x0C5F, CmdDoesGlobalVariableExist);
    CleoRegisterCommand(0x0C60, CmdSetGlobalVariableScope);
    CleoRegisterCommand(0x0C61, CmdGetGlobalVariableScope);
    CleoRegisterCommand(0x0C62, CmdExecuteConsoleCommand);
    CleoRegisterCommand(0x0C63, CmdRegisterConsoleCommand);
    CleoRegisterCommand(0x0C64, CmdUnregisterConsoleCommand);
    CleoRegisterCommand(0x0C65, CmdDownloadFile);
    CleoRegisterCommand(0x0C66, CmdGetDownloadState);
    CleoRegisterCommand(0x0C67, CmdGetEnvironmentVariable);
    CleoRegisterCommand(0x0C68, CmdUnicodeToAnsi);
    CleoRegisterCommand(0x0C69, CmdAnsiToUnicode);
    CleoRegisterCommand(0x0C6A, CmdStartScriptFromLabel);
    CleoRegisterCommand(0x0C6B, CmdStartScriptFromPointer);
    CleoRegisterCommand(0x0C6C, CmdSetScriptLocal);
    CleoRegisterCommand(0x0C6D, CmdGetScriptLocal);
    CleoRegisterCommand(0x0C6E, CmdTerminateStartedScript);
    CleoRegisterCommand(0x0C6F, CmdRestartScript);
    CleoRegisterCommand(0x0C72, CmdSetKeyStatus);
    CleoRegisterCommand(0x0C73, CmdSetCharacterKeyStatus);
    CleoRegisterCommand(0x0C74, CmdCreateTimer);
    CleoRegisterCommand(0x0C75, CmdDeleteTimer);
    CleoRegisterCommand(0x0C76, CmdResetTimer);
    CleoRegisterCommand(0x0C77, CmdSetTimerInterval);
    CleoRegisterCommand(0x0C78, CmdSetTimerStatus);
    CleoRegisterCommand(0x0C79, CmdIsTimerActive);
    CleoRegisterCommand(0x0C7A, CmdGetTimerTime);
    CleoRegisterCommand(0x0C7B, CmdGetTimerTime);
    CleoRegisterCommand(0x0C7C, CmdGetTimerTime);
    CleoRegisterCommand(0x0C7D, CmdReleaseDownload);
    CleoRegisterCommand(0x0C7E, CmdIsConsoleOpen);
    CleoRegisterCommand(0x0C7F, CmdSetChatCommandDescription);
    CleoRegisterCommand(0x0C80, CmdSetConsoleCommandDescription);
    CleoRegisterCommand(0x0C81, CmdForceDrivingSync);
    CleoRegisterCommand(0x0C82, CmdForceUnoccupiedSync);
    CleoRegisterCommand(0x0C83, CmdForceOnFootSync);
    CleoRegisterCommand(0x0C84, CmdForceAimSync);
    CleoRegisterCommand(0x0C85, CmdForceTrailerSync);
    CleoRegisterCommand(0x0C86, CmdForcePassengerSync);
    CleoRegisterCommand(0x0C87, CmdForceStatsSync);
    CleoRegisterCommand(0x0C88, CmdForceWeaponsSync);
    CleoRegisterCommand(0x0C89, CmdKeyJustPressed);
    CleoRegisterCommand(0x0C8A, CmdGetMaxPlayerId);
    CleoRegisterCommand(0x0C8B, CmdGetPlayerCount);
    CleoRegisterCommand(0x0C8D, CmdSetClipboardText);
    CleoRegisterCommand(0x0C8E, CmdGetClipboardText);
    CleoRegisterCommand(0x0C8F, CmdProcessChatInput);
    CleoRegisterCommand(0x0C90, CmdIsChatCommandHooked);
    CleoRegisterCommand(0x0C91, CmdIsConsoleCommandRegistered);
    CleoRegisterCommand(0x0C92, CmdGetCleoVersion);
    CleoRegisterCommand(0x1337, CmdMakeScriptPrivate);
    CleoRegisterCommand(0x0B68, CmdDrawLine);
    CleoRegisterCommand(0x0B69, CmdDrawBox);
    CleoRegisterCommand(0x0B6A, CmdDrawBox);
    CleoRegisterCommand(0x0B6B, CmdGetTextWidth);
    CleoRegisterCommand(0x0B6C, CmdGetFontHeight);
    CleoRegisterCommand(0x0B6D, CmdCreateFont);
    CleoRegisterCommand(0x0B6E, CmdReleaseFont);
    CleoRegisterCommand(0x0B6F, CmdDrawText);
    CleoRegisterCommand(0x0B70, CmdDrawPolygon);
    CleoRegisterCommand(0x0B71, CmdLoadTexture);
    CleoRegisterCommand(0x0B72, CmdReleaseTexture);
    CleoRegisterCommand(0x0B73, CmdDrawTexture);
    CleoRegisterCommand(0x0B80, CmdCreateDialog);
    CleoRegisterCommand(0x0B81, CmdPopDialogEvent);
    CleoRegisterCommand(0x0B82, CmdAddTextControl);
    CleoRegisterCommand(0x0B83, CmdAddTextControl);
    CleoRegisterCommand(0x0B84, CmdSetDialogRect);
    CleoRegisterCommand(0x0B85, CmdGetDialogRect);
    CleoRegisterCommand(0x0B86, CmdSetDialogFlag);
    CleoRegisterCommand(0x0B87, CmdGetDialogFlag);
    CleoRegisterCommand(0x0B88, CmdAddTextControl);
    CleoRegisterCommand(0x0B89, CmdGetControlText);
    CleoRegisterCommand(0x0B90, CmdSetControlVisible);
    CleoRegisterCommand(0x0B91, CmdAddTextControl);
    CleoRegisterCommand(0x0B92, CmdIsCheckBoxChecked);
    CleoRegisterCommand(0x0B93, CmdSetDialogColor);
    CleoRegisterCommand(0x0B94, CmdSetControlText);
    CleoRegisterCommand(0x0B95, CmdIsControlVisible);
    CleoRegisterCommand(0x0B96, CmdAddSlider);
    CleoRegisterCommand(0x0B97, CmdGetSliderValue);
    CleoRegisterCommand(0x0B98, CmdSetSliderValue);
    CleoRegisterCommand(0x0B99, CmdAddListBox);
    CleoRegisterCommand(0x0B9A, CmdInsertListBoxItem);
    CleoRegisterCommand(0x0B9B, CmdGetListBoxSelected);
    CleoRegisterCommand(0x0B9C, CmdDeleteListBoxItem);
    CleoRegisterCommand(0x0B9D, CmdGetListBoxItem);
    CleoRegisterCommand(0x0B9E, CmdSetCheckBoxChecked);
    CleoRegisterCommand(0x0B9F, CmdSetDialogFlag);
    CleoRegisterCommand(0x0BA0, CmdGetDialogFlag);
    CleoRegisterCommand(0x0BA1, CmdSetDialogFlag);
    CleoRegisterCommand(0x0BA2, CmdGetDialogFlag);
    CleoRegisterCommand(0x0BA3, CmdDeleteControl);
    CleoRegisterCommand(0x0BA4, CmdDeleteDialog);
    CleoRegisterCommand(0x0BA5, CmdFocusControl);
    CleoRegisterCommand(0x0BA6, CmdSetControlRect);
    CleoRegisterCommand(0x0BA7, CmdGetControlRect);
    CleoRegisterCommand(0x0BA8, CmdSetControlRect);
    CleoRegisterCommand(0x0BA9, CmdGetControlRect);
    CleoRegisterCommand(0x0BAA, CmdSetCheckBoxColor);
    CleoRegisterCommand(0x0BAB, CmdGetDialogFlag);
    CleoRegisterCommand(0x0C3B, CmdBegin);
    CleoRegisterCommand(0x0C3C, CmdEnd);
    CleoRegisterCommand(0x0C3D, CmdColor);
    CleoRegisterCommand(0x0C3E, CmdVertex);
    CleoRegisterCommand(0x0C3F, CmdVertex);
    CleoRegisterCommand(0x0C40, CmdBindTexture);
    CleoRegisterCommand(0x0C41, CmdGetTextureObject);
    CleoRegisterCommand(0x0C42, CmdGetTextureObject);
    CleoRegisterCommand(0x0C43, CmdGetTextureSize);
    CleoRegisterCommand(0x0C44, CmdSetRenderState);
    CleoRegisterCommand(0x0C8C, CmdLoadTextureFromMemory);
}

void SampFuncsInit()
{
    static bool s_bRegistered;
    if (!s_bRegistered)
        RegisterSampFuncsCommands();
    s_bRegistered = true;
    RakHookSetHandler(OnRakHook);
    GuiSetScriptHooks(Render, DialogsMsgProc);
}

void SampFuncsProcess()
{
    // the samp gui comes and goes with the connection
    if (pCmdWindow)
        pCmdWindow->SetCommandHook(OnChatCommand);
    if (pDialog)
        pDialog->SetClientResponseHandler(OnClientDialogResponse);
    UpdateKeys();
    ProcessTimers();
}

template <typename T>
static void EraseScript(std::map<std::string, T>& items, CRunningScript* pScript)
{
    for (auto it = items.begin(); it != items.end();)
    {
        if (it->second.pScript == pScript)
            it = items.erase(it);
        else
            ++it;
    }
}

void SampFuncsScriptEnded(CRunningScript* pScript)
{
    EraseScript(s_ChatCommands, pScript);
    EraseScript(s_GlobalFunctions, pScript);
    std::vector<std::string> commands;
    for (auto& it : s_ConsoleCommands)
    {
        if (it.second.pScript == pScript)
            commands.push_back(it.first);
    }
    for (const std::string& name : commands)
        RemoveConsoleCommand(name);
    for (auto it = s_Timers.begin(); it != s_Timers.end();)
    {
        if (it->second.pScript == pScript)
            it = s_Timers.erase(it);
        else
            ++it;
    }
    for (auto& it : s_GlobalVariables)
    {
        if (it.second.pOwner == pScript)
            it.second.pOwner = NULL;
        it.second.scopes.erase(pScript);
    }
    std::vector<uint32> dialogs;
    for (auto& it : s_Dialogs)
    {
        if (it.second->pScript == pScript)
            dialogs.push_back(it.first);
    }
    for (uint32 handle : dialogs)
        FreeDialog(handle);
    s_StartedScripts.erase(pScript);
    s_ScriptData.erase(pScript);
}

void SampFuncsShutdown()
{
    RakHookSetHandler(NULL);
    GuiSetScriptHooks(NULL, NULL);
    s_DrawCommands.clear();
    while (!s_Dialogs.empty())
        FreeDialog(s_Dialogs.begin()->first);
    while (!s_Fonts.empty())
        FreeFont(s_Fonts.begin()->first);
    while (!s_Textures.empty())
        FreeTexture(s_Textures.begin()->first);
    for (auto& it : s_Downloads)
        it.second->bAbort = true;
    s_Downloads.clear();
    while (!s_BitStreams.empty())
        FreeBitStreamHandle(s_BitStreams.begin()->first);
    for (uint32& address : s_aStringSlotAddresses)
    {
        if (address)
            ScriptMemoryUnmap(address);
        address = 0;
    }
    if (s_nCommandParamsAddress)
        ScriptMemoryUnmap(s_nCommandParamsAddress);
    s_nCommandParamsAddress = 0;
    if (s_nTokenCopyAddress)
        ScriptMemoryUnmap(s_nTokenCopyAddress);
    s_nTokenCopyAddress = 0;
    s_nTokenAddress = 0;
    std::vector<std::string> commands;
    for (auto& it : s_ConsoleCommands)
        commands.push_back(it.first);
    for (const std::string& name : commands)
        RemoveConsoleCommand(name);
    s_ChatCommands.clear();
    s_GlobalFunctions.clear();
    s_FunctionReturns.clear();
    s_GlobalVariables.clear();
    s_Timers.clear();
    s_StartedScripts.clear();
    s_ScriptData.clear();
}
