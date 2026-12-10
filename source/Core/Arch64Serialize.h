// save-game structures as PC writes them, with each pointer stored as a 32-bit value, so 64-bit builds read and
// write PC's 32-bit save format and saves move between builds
#pragma once


#include "../Maths/Vector.h"
#include "../Maths/matrix.h"
#include "../Weapons/Weapon.h"
#include "dma.h"

#include <stddef.h>
#include <string.h>

typedef uint32 fakePtr;

// CMatrix as saved (CVehicleSaveStructure's m_Matrix): the RwMatrix pointer as a plain 32-bit value
struct CMatrixSerialize
{
    float xx, yx, zx, pad1;
    float xy, yy, zy, pad2;
    float xz, yz, zz, pad3;
    float tx, ty, tz, pad4;
    fakePtr m_pRwMat;
    uint32 m_owner;
};

// CWeapon as saved (CPedSaveStructure's m_WeaponSlots): its effect system's pointer as a plain 32-bit value
class CWeaponSaveStructure
{
public:
    eWeaponType m_eWeaponType;
    eWeaponState m_eState;
    int32 m_nAmmoInClip;
    int32 m_nAmmoTotal;
    uint32 m_nTimer;
    bool m_bFirstPersonWeaponModeSelected;
    bool m_bDontPlaceInHand;
    fakePtr m_pWeaponFxSys;
};

// sRadarTrace as saved: pEntryExit holds the entry-exit's pool index + 1 when it's saved
typedef struct
{
    uint32 nColour;
    int32 PoolIndex;
    CVector position;
    uint16 ReferenceIndex;
    float fBlipMarkerScale;
    int16 nBlipScale;
    fakePtr pEntryExit;
    int8 nBlipSprite;
    uint8 bBright : 1;
    uint8 bTrackingBlip : 1;
    uint8 bShortRange : 1;
    uint8 bFriendly : 1;
    uint8 bBlipRemain : 1;
    uint8 bBlipFade : 1;
    uint8 nCoordBlipAppearance : 2;
    uint8 nBlipDisplayFlag : 2;
    uint8 BlipType : 4;
} sRadarTraceSerialize;

// CPickup as saved: the object pointer only says whether there was one (CPickups::Load makes it again)
class CPickupSerialize
{
public:
    float CurrentValue;
    fakePtr pObject;
    int32 MonetaryValue;
    uint32 RegenerationTime;
    int16 CoorsX, CoorsY, CoorsZ;
    uint16 MoneyPerDay;
    uint16 MI;
    uint16 ReferenceIndex;
    uint8 Type;
    uint8 State : 1;
    uint8 bNoAmmo : 1;
    uint8 bHelpMessageDisplayed : 1;
    uint8 bIsPickupNearby : 1;
    uint8 TextIndex : 3;
};

static_assert(sizeof(CMatrixSerialize) == 0x48, "CMatrix is 0x48 bytes in PC's saves");
static_assert(sizeof(CWeaponSaveStructure) == 0x1c, "CWeapon is 0x1c bytes in PC's saves");
static_assert(sizeof(sRadarTraceSerialize) == 0x28, "sRadarTrace is 0x28 bytes in PC's saves");
static_assert(sizeof(CPickupSerialize) == 0x20, "CPickup is 0x20 bytes in PC's saves");

