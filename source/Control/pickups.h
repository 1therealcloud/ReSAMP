// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "../Weapons/WeaponInfo.h"

class CEntity;
class CMsgPickup;
class CObject;
class CPlayerPed;
class CVehicle;

#define NUMPICKUPS 620
#define NUMPICKUPMESSAGES 16
#define NUMCOLLECTEDPICKUPS 20

// Pickup types (CPickup::Type) and states (CPickup::State), the DWARF's names (Android has them inside CPickup)
enum
{
    PICKUP_NONE,
    PICKUP_IN_SHOP,
    PICKUP_ON_STREET,
    PICKUP_ONCE,
    PICKUP_ONCE_TIMEOUT,
    PICKUP_ONCE_TIMEOUT_SLOW,
    PICKUP_COLLECTABLE1,
    PICKUP_IN_SHOP_OUT_OF_STOCK,
    PICKUP_MONEY,
    PICKUP_MINE_INACTIVE,
    PICKUP_MINE_ARMED,
    PICKUP_NAUTICAL_MINE_INACTIVE,
    PICKUP_NAUTICAL_MINE_ARMED,
    PICKUP_FLOATINGPACKAGE,
    PICKUP_FLOATINGPACKAGE_FLOATING,
    PICKUP_ON_STREET_SLOW,
    PICKUP_ASSET_REVENUE,
    PICKUP_PROPERTY_LOCKED,
    PICKUP_PROPERTY_FORSALE,
    PICKUP_MONEY_DOESNTDISAPPEAR,
    PICKUP_SNAPSHOT,
    PICKUP_2P,
    PICKUP_ONCE_FOR_MISSION
};

enum
{
    PUSTATE_ON,
    PUSTATE_OFF
};

class CPickup
{
public:
    float CurrentValue;
    CObject* pObject;
    int32 MonetaryValue;
    uint32 RegenerationTime;
    int16 CoorsX;
    int16 CoorsY;
    int16 CoorsZ;
    uint16 MoneyPerDay;
    uint16 MI;
    uint16 ReferenceIndex;
    uint8 Type;
    uint8 State : 1;
    uint8 bNoAmmo : 1;
    uint8 bHelpMessageDisplayed : 1;
    uint8 bIsPickupNearby : 1;
    uint8 TextIndex : 3;

    bool Update(CPlayerPed* pPlayerPed, CVehicle* pPlayerVehicle, int32 PlayerNum);
    void Remove();
    void GetRidOfObjects();
    void ProcessGunShot(CVector* pStart, CVector* pEnd);
    void GiveUsAPickUpObject(CObject** ppObject, int32 ForcedObjectIndex);
    void SendUpdateToClients();
    void ProcessUpdateFromServer(CMsgPickup*);
    void ExtractAmmoFromPickup(CPlayerPed* pPlayerPed);
    void SetCoors(CVector NewCoordinates)
    {
        CoorsX = NewCoordinates.x * 8.0f;
        CoorsY = NewCoordinates.y * 8.0f;
        CoorsZ = NewCoordinates.z * 8.0f;
    }
    CVector GetCoors()
    {
        return CVector(CoorsX / 8.0f, CoorsY / 8.0f, CoorsZ / 8.0f);
    }
    float GetCoorsX()
    {
        return CoorsX / 8.0f;
    }
    float GetCoorsY()
    {
        return CoorsY / 8.0f;
    }
    float GetCoorsZ()
    {
        return CoorsZ / 8.0f;
    }
    bool IsPickUpCloseEnoughForObjects();
    bool PickUpShouldBeInvisible();
    static int32 FindTextIndexForString(char* pString);
    static char* FindStringForTextIndex(int32 TextIndex);
};

struct CPickupMessage
{
    float ScreenX;
    float ScreenY;
    eWeaponType WeaponType;
    float ScaleX;
    float ScaleY;
    uint8 R;
    uint8 G;
    uint8 B;
    uint8 A;
    uint8 bOutOfStock : 1;
    uint8 bInsertAmountInString : 1;
    uint8 MessageNumber;
    uint32 Amount;
    char* pGxtString; // PC text is 8-bit
};

class CPickups
{
public:
    static CPickup aPickUps[NUMPICKUPS];
    static CPickupMessage aMessages[NUMPICKUPMESSAGES];
    static uint16 NumMessages;
    static int32 aPickUpsCollected[NUMCOLLECTEDPICKUPS];
    static uint16 CollectedPickUpIndex;
    static bool bPickUpcamActivated;
    static CEntity* pPlayerVehicle;
    static CVector StaticCamCoors;
    static uint32 StaticCamStartTime;
    static int32 PlayerOnWeaponPickup;
    static uint8 DisplayHelpMessage;
    static void Init();
    static void ReInit();
    static void Update();
    static int32 GenerateNewOne(CVector Coors, uint32 ModelIndex, uint8 Type, uint32 ArgMonetaryValue, uint32 ArgMoneyPerDay, bool bPingOutOfPlayer, char* pString);
    static int32 GenerateNewOne_WeaponType(CVector Coors, eWeaponType WeaponType, uint8 Type, uint32 Value, bool bPingOutOfPlayer, char* pString);
    static bool TryToMerge_WeaponType(CVector Coors, eWeaponType WeaponType, uint8 Type, uint32 Value, bool bPingOutOfPlayer);
    static int32 ModelForWeapon(eWeaponType WeaponType);
    static eWeaponType WeaponForModel(int32 MI);
    static bool IsPickUpPickedUp(int32 PickUpNum);
    static void RemovePickUp(int32 PickUpNum);
    static int32 FindColourIndexForWeaponMI(int32);
    static void RegisterLineEffect(CVector, uint8, uint8, uint8, float, float, bool, bool);
    static void DoPickUpEffects(CEntity* pEntity);
    static void DoMoneyEffects(CEntity* pEntity);
    static void DoMineEffects(CEntity* pEntity);
    static void DoCollectableEffects(CEntity* pEntity);
    static void RenderPickUpText();
    static void CreatePickupCoorsCloseToCoors(float InX, float InY, float InZ, float* pResultX, float* pResultY, float* pResultZ);
    static bool TestForPickupsInBubble(CVector TestCoors, float Radius);
    static bool GivePlayerGoodiesWithPickUpMI(uint16 MI, int32 Player);
    static void PassTime(uint32 MilliSeconds);
    static void AddToCollectedPickupsArray(int32 ArrayIndex);
    static int32 GetNewUniquePickupIndex(int32 ArrayIndex);
    static int32 GetUniquePickupIndex(int32 ArrayIndex);
    static int32 GetActualPickupIndex(int32 Index);
    static bool Save();
    static bool Load();
    static void CreateSomeMoney(CVector PickUpCoors, int32 Amount);
    static CPickup* FindPickUpForThisObject(CObject* pObj);
    static void RemoveUnnecessaryPickups(const CVector& Centre, float Radius);
    static void SendUpdateToClients();
    static void ProcessUpdateFromServer(uint8*);
    static bool PlayerCanPickUpThisWeaponTypeAtThisMoment(eWeaponType WeaponType);
};
