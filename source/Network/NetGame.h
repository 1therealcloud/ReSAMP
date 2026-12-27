#pragma once

#include "../Core/Maths/Vector.h"
#include "Transport/NetRecords.h"

class CPlayerPool;
class CNetVehiclePool;
class CNetObjectPool;
class CPickupPool;
class CTextDrawPool;
class CLabelPool;
class CGangZonePool;
class CMenuPool;
class CActorPool;
class CEntity;
struct CNetMessage;

enum eNetGameState
{
    GAMESTATE_NONE = 0,
    GAMESTATE_WAIT_CONNECT = 1,
    GAMESTATE_CONNECTING = 2,
    GAMESTATE_AWAIT_JOIN = 6,
    GAMESTATE_CONNECTED = 5,
    GAMESTATE_RESTARTING = 11,
};

// server settings received with InitGame
struct NETGAME_SETTINGS
{
    bool bUseCJWalk;
    float fWorldBoundaries[4]; // max x, min x, max y, min y
    float fGravity;
    bool bDisableEnterExits;
    uint32 bVehicleFriendlyFire; // read as 4 bytes
    bool bHoldTime;
    float fNameTagDrawDistance;
    bool bManualVehicleEngineAndLight;
    uint8 byteWorldTime_Hour;
    uint8 byteWorldTime_Minute;
    uint8 byteWeather;
    int iShowPlayerMarkers;
    bool bShowNameTags;
    int iLagCompensation;
};

class CNetGame
{
public:
    CNetGame(const char* szHostOrIp, int iPort, const char* szPlayerName, const char* szPass);
    ~CNetGame();

    void Process();
    void ProcessGameStuff();

    CPlayerPool* GetPlayerPool()
    {
        return m_pPlayerPool;
    }
    CNetVehiclePool* GetVehiclePool()
    {
        return m_pVehiclePool;
    }
    CNetObjectPool* GetObjectPool()
    {
        return m_pObjectPool;
    }
    CPickupPool* GetPickupPool()
    {
        return m_pPickupPool;
    }
    CTextDrawPool* GetTextDrawPool()
    {
        return m_pTextDrawPool;
    }
    CLabelPool* GetLabelPool()
    {
        return m_pLabelPool;
    }
    CGangZonePool* GetGangZonePool()
    {
        return m_pGangZonePool;
    }
    CMenuPool* GetMenuPool()
    {
        return m_pMenuPool;
    }
    CActorPool* GetActorPool()
    {
        return m_pActorPool;
    }
    NETGAME_SETTINGS* GetSettings()
    {
        return &m_Settings;
    }

    int GetGameState()
    {
        return m_iGameState;
    }
    void SetGameState(int iState)
    {
        m_iGameState = iState;
    }
    const char* GetHostName()
    {
        return m_szHostName;
    }
    const char* GetHostOrIp()
    {
        return m_szHostOrIp;
    }
    int GetPort()
    {
        return m_iPort;
    }
    void Reconnect(const char* szHostOrIp, int iPort);
    // stays off the server until Reconnect
    void Disconnect();
    void SetPassword(const char* szPass);
    void SetHostName(const char* szName);
    bool GetLanMode()
    {
        return m_bLanMode;
    }
    void SetLanMode(bool bLanMode)
    {
        m_bLanMode = bLanMode;
    }

    void InitPools();
    void ResetVehiclePool();
    void ResetObjectPool();
    void ResetPickupPool();
    void ResetMenuPool();
    void ResetTextDrawPool();
    void ResetGangZonePool();
    void ResetLabelPool();
    void ResetActorPool();
    void ShutdownForGameModeRestart();

    void ResetMapIcons();
    void SetMapIcon(uint8 byteIndex, float fX, float fY, float fZ, uint8 byteIcon, uint32 dwColor, int iStyle);
    void DisableMapIcon(uint8 byteIndex);

    void UpdatePlayerScoresAndPings();
    void ToggleNameTagStatus();
    bool ShowNameTagStatus()
    {
        return m_bShowNameTagStatus;
    }

    uint32 GetTime();

    // what the players send, as it comes or once what it's for is there (CRpcQueue)
    void ProcessSync(const CNetMessage& packet);

    // shared settings toggled by rpcs
    bool m_bDisableVehicleCollisions;
    // sa-mp's CGame::SetMaxStats: the skill stats stay as set at startup, also offline
    static bool ms_bStatsLocked;
    // PlayerPlaySound 1 silences the wind and city noise as an interior would, until sound 0
    static bool ms_bOutdoorAmbienceDisabled;
    bool m_bZoneNames;
    int m_iSpawnsAvailable;
    bool m_bUpdateCameraTarget;

private:
    void UpdateNetwork();
    void Connect();
    void SpawnScreen();
    void ApplyHeldWorldTime();

    void OnAuthKey(const CNetMessage& packet);
    void OnConnected(const CNetMessage& packet);
    void OnConnectionLost();
    void OnDisconnected();
    void LeaveServer();

    CPlayerPool* m_pPlayerPool;
    CNetVehiclePool* m_pVehiclePool;
    CNetObjectPool* m_pObjectPool;
    CPickupPool* m_pPickupPool;
    CTextDrawPool* m_pTextDrawPool;
    CLabelPool* m_pLabelPool;
    CGangZonePool* m_pGangZonePool;
    CMenuPool* m_pMenuPool;
    CActorPool* m_pActorPool;

    NETGAME_SETTINGS m_Settings;
    int m_iGameState;
    uint32 m_dwLastConnectAttempt;
    uint32 m_dwLastScoreUpdate;
    // utf-8
    char m_szHostName[256 * 4 + 1];
    char m_szHostOrIp[256];
    int m_iPort;
    bool m_bLanMode;
    bool m_bShowNameTagStatus;
    int m_iMapIcons[MAX_MAP_ICONS]; // radar blip handles, 0 when unused
};

extern CNetGame* pNetGame;

// nick, connect, disconnect and reconnect of the console
void NetInitCommands();

// startup and per frame entry points called by the engine
void NetGameStartup();
// -c -h -p -n [-z] on the command line
bool NetIsNetworkLaunch();
// false (after telling the user) when a file the client loads from the game folder is missing
bool NetCheckClientFiles();
void NetGameProcess();
void NetGameProcessFrame();
void NetGameProcessPedsAfterPreRender();
void NetGameShutdown();

// raknet statistics text for the gui's net stats window
bool NetGetStatsHeader(char* buffer, int size);
void NetGetStatisticsString(char* buffer, int size);
// the server's raknet statistics (SrvNetStats) for the gui's server stats window: asked for, then the last
// ones with how many came since the start and the tick the last came at
struct RakNetStatisticsStruct;
bool NetRequestServerStats();
const RakNetStatisticsStruct& NetGetServerStats(uint32* serial, uint32* tick);

// sa-mp's FindInRay camera distance
float DistanceToCamera(CEntity* pEntity);

// chat entry points used by the gui input box
void NetSendChat(const char* szText);
void NetSendCommand(const char* szCommand);
void NetSendRcon(const char* szCommand);

// sa-mp's CAudio::Play: ambience tracks, one-off sounds and the mission audio slot by sound id
void NetPlaySound(int iSound, const CVector& vecPos);
