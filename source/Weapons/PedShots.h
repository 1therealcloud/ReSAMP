#pragma once
#include "../Maths/Vector.h"
#include "WeaponInfo.h"

class CEntity;
class CPed;
class CColPoint;

// sa-mp's PedBulletData for a remote shot: where it was synced to hit, on what
struct ShotData
{
    CVector vecOrigin, vecTarget, vecOffset;
    CEntity* pEntity;
};

// lag compensation mode from InitGame, the shot hooks stay once a lag compensated server installed them
void SetShotCompMode(int iLagComp);
bool ShotHooksInstalled();
// the hand the local player's next shot goes from, its twin weapons' left one's too, around CWeapon::Fire
void SetLocalShotHand(bool bLHand);
