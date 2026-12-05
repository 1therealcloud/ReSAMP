#pragma once
#include "../Maths/Vector.h"
#include "../Weapons/WeaponInfo.h"

class CEntity;
class CPed;
class CColPoint;

// sa-mp's PedBulletData for a remote shot: where it was synced to hit, on what
struct NetShotData
{
    CVector vecOrigin, vecTarget, vecOffset;
    CEntity *pEntity;
};

// lag compensation mode from InitGame, the shot hooks stay once a lag compensated server installed them
void NetSetShotCompMode(int iLagComp);
bool NetShotHooksInstalled();
// sa-mp's CPed::FireWeapon, pData for a remote ped's synced shot
void NetPedFireWeapon(CPed *pPed, const NetShotData *pData);
