#pragma once

// CWorld::Players slots: the local player and the remote player peds

class CPed;
class CPlayerPed;
class CVector;

// CWorld::Players slots used by remote players
#define FIRST_REMOTE_PLAYER_SLOT 2
#define MAX_PLAYER_SLOTS 210

// the local player's ped (CWorld::Players[0])
CPlayerPed* GetLocalPed();
void SetLocalControllable(bool bControllable);

// remote player peds live in CWorld::Players[2..209]
int AllocPlayerSlot();
void FreePlayerSlot(int iSlot);
CPlayerPed* CreatePlayerPedInSlot(int iSlot, int iSkin, const CVector& vecPos, float fRotation);
void DestroyPlayerPedInSlot(int iSlot);
int FindPlayerSlot(CPed* pPed); // -1 when not a player ped
// sa-mp's CGame::CountUsedPlayerSlots
int CountUsedPlayerSlots();
