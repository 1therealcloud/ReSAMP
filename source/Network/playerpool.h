#pragma once

#include "netgame.h"

#include <string>

class CLocalPlayer;
class CRemotePlayer;
class CPed;

// sa-mp's PlayerColors: rgba by player id, the default palette until the server sets one
void NetResetPlayerColors();
void NetSetPlayerColor(uint32 dwIndex, uint32 dwColor);
// also the radar colour lookup: 1004..1006 are sa-mp's fixed blip colours, anything else is returned as is
uint32 NetGetPlayerColor(uint32 dwIndex);

// per-player scoreboard info (sa-mp's CPlayerInfo, renamed to avoid the engine's CPlayerInfo)
class CNetPlayerInfo
{
public:
    CNetPlayerInfo(const char* szName, bool bIsNPC);
    ~CNetPlayerInfo();

    CRemotePlayer* GetRemotePlayer()
    {
        return m_pRemotePlayer;
    }
    const char* GetName()
    {
        return m_strName.c_str();
    }
    void SetName(const char* szName)
    {
        m_strName = szName;
    }
    int GetScore()
    {
        return m_iScore;
    }
    void SetScore(int iScore)
    {
        m_iScore = iScore;
    }
    uint32 GetPing()
    {
        return m_dwPing;
    }
    void SetPing(uint32 dwPing)
    {
        m_dwPing = dwPing;
    }
    bool IsNPC()
    {
        return m_bIsNPC;
    }

private:
    CRemotePlayer* m_pRemotePlayer;
    std::string m_strName;
    int m_iScore;
    uint32 m_dwPing;
    bool m_bIsNPC;
};

class CPlayerPool
{
public:
    CPlayerPool();
    ~CPlayerPool();

    bool Process();

    bool New(uint16 wPlayerID, const char* szPlayerName, bool bIsNPC);
    bool Delete(uint16 wPlayerID, uint8 byteReason);

    CLocalPlayer* GetLocalPlayer()
    {
        return m_pLocalPlayer;
    }
    uint16 GetLocalPlayerID()
    {
        return m_wLocalPlayerID;
    }
    void SetLocalPlayerID(uint16 wID)
    {
        m_wLocalPlayerID = wID;
    }
    const char* GetLocalPlayerName()
    {
        return m_strLocalPlayerName.c_str();
    }
    void SetLocalPlayerName(const char* szName)
    {
        m_strLocalPlayerName = szName;
    }
    int GetLocalPlayerScore()
    {
        return m_iLocalPlayerScore;
    }
    void SetLocalPlayerScore(int iScore)
    {
        m_iLocalPlayerScore = iScore;
    }
    uint32 GetLocalPlayerPing()
    {
        return m_dwLocalPlayerPing;
    }
    void SetLocalPlayerPing(uint32 dwPing)
    {
        m_dwLocalPlayerPing = dwPing;
    }

    bool GetSlotState(uint16 wPlayerID)
    {
        return wPlayerID < MAX_PLAYERS && m_bPlayerSlotState[wPlayerID];
    }
    CRemotePlayer* GetAt(uint16 wPlayerID);
    // the ped of remote player wPlayerID, null when there is none
    CPed* GetRemotePlayerPed(uint16 wPlayerID);

    const char* GetPlayerName(uint16 wPlayerID);
    void SetPlayerName(uint16 wPlayerID, const char* szName);
    int GetPlayerScore(uint16 wPlayerID);
    void SetPlayerScore(uint16 wPlayerID, int iScore);
    uint32 GetPlayerPing(uint16 wPlayerID);
    void SetPlayerPing(uint16 wPlayerID, uint32 dwPing);
    bool IsNPC(uint16 wPlayerID);

    // player id for an engine ped (local player included), INVALID_PLAYER_ID when none
    uint16 FindRemotePlayerIDFromPed(CPed* pPed);
    CRemotePlayer* FindRemotePlayerFromPed(CPed* pPed);

    int GetLastPlayerId()
    {
        return m_iLastPlayerId;
    }
    void UpdateLastPlayerId();
    void DeactivateAll();

private:
    uint16 m_wLocalPlayerID;
    std::string m_strLocalPlayerName;
    CLocalPlayer* m_pLocalPlayer;
    int m_iLocalPlayerScore;
    uint32 m_dwLocalPlayerPing;
    int m_iLastPlayerId;
    CNetPlayerInfo* m_pPlayers[MAX_PLAYERS];
    bool m_bPlayerSlotState[MAX_PLAYERS];
};
