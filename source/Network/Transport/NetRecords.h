#pragma once

#include "Synchronization.h"

// what a server and the game call things by, and the records they come in: as sa-mp 0.3.7 has them on the wire

#define NETGAME_VERSION 4057            // 0.3.7
#define NETGAME_CLIENT_VERSION_STRING "0.3.7-R5"
// joined with on a server with models of its own, which only go to this one (CustomModels.h)
#define NETGAME_DL_VERSION 4062
#define NETGAME_DL_CLIENT_VERSION_STRING "0.3.DL-R1"

#define MAX_PLAYERS 1004
#define MAX_VEHICLES 2000
#define MAX_OBJECTS 1000
#define MAX_PICKUPS 4096
#define MAX_TEXT_DRAWS 2048
#define MAX_PLAYER_TEXT_DRAWS 256
#define MAX_LABELS 2048
#define MAX_GANG_ZONES 1024
#define MAX_MENUS 128
#define MAX_ACTORS 1000
#define MAX_MAP_ICONS 100
#define MAX_PLAYER_NAME 24
#define INVALID_PLAYER_ID 0xFFFF
#define INVALID_VEHICLE_ID 0xFFFF
#define INVALID_OBJECT_ID 0xFFFF
#define INVALID_ACTOR_ID 0xFFFF

#define MAX_MENU_ITEMS 12
#define MAX_MENU_LINE 32
#define MAX_COLUMNS 2
#define MAX_TEXT_DRAW_LINE 800

#pragma pack(push, 1)

// SetSpawnInfo's and RequestClass's, but for the custom skin: 0.3.DL has it behind iSkin
struct PLAYER_SPAWN_INFO
{
    uint8_t byteTeam;
    int32_t iSkin;
    uint8_t unk;
    CVector vecPos;
    float fRotation;
    int32_t iSpawnWeapons[3];
    int32_t iSpawnWeaponsAmmo[3];
    int32_t iCustomSkin;            // 0 none
};

// WorldVehicleAdd's: 40 byte record and 23 bytes of tuning
struct NEW_VEHICLE
{
    uint16_t VehicleId;
    int32_t iVehicleType;
    CVector vecPos;
    float fRotation;
    int8_t aColor1;            // signed on every target, -1 is random
    int8_t aColor2;
    float fHealth;
    uint8_t byteInterior;
    uint32_t dwDoorDamageStatus;
    uint32_t dwPanelDamageStatus;
    uint8_t byteLightDamageStatus;
    uint8_t byteTireDamageStatus;
    uint8_t byteAddSiren;
    uint8_t byteModSlots[14];
    uint8_t bytePaintjob;
    int32_t cColor1;
    int32_t cColor2;
};

struct PICKUP
{
    int32_t iModel;
    int32_t iType;
    float fX;
    float fY;
    float fZ;
};

// ScrModelInfo's (0.3.DL)
struct NET_MODEL_INFO
{
    uint32 dwIndex;
    uint32 dwCount;
    uint8 byteType; // CUSTOM_MODEL_
    int32 iWorld;   // the virtual world it's for, -1 all
    int32 iBase;
    int32 iModel;
    uint32 dwDff; // the files' crc32
    uint32 dwTxd;
    uint32 dwDffSize;
    uint32 dwTxdSize;
    uint8 byteTimeOn; // an object only there between these hours, unless they're the same
    uint8 byteTimeOff;
};

struct NEW_ACTOR
{
    uint16_t wActorID;
    int32_t iSkinID;
    CVector vecPos;
    float fRotation;
    float fHealth;
    uint8_t bInvulnerable;
};

struct NET_ATTACHED_OBJECT
{
    int32_t iModel;
    int32_t iBone;            // 1..18
    CVector vecOffset;
    CVector vecRot;            // degrees
    CVector vecScale;
    uint32_t dwMaterialColor1;            // abgr, 0 is none
    uint32_t dwMaterialColor2;
};

// InitMenu's interaction block. only bMenu and bRow are sent (13 dwords), the padding keeps sa-mp's 64 byte block
struct MENU_INT
{
    int32_t bMenu;
    int32_t bRow[MAX_MENU_ITEMS];
    int32_t bPadding[8 - ((MAX_MENU_ITEMS + 1) % 8)];
};

// flag bits of TEXT_DRAW_TRANSMIT::byteFlags, explicit masks instead of compiler bitfields
#define TD_FLAG_BOX 0x01
#define TD_FLAG_LEFT 0x02
#define TD_FLAG_RIGHT 0x04
#define TD_FLAG_CENTER 0x08
#define TD_FLAG_PROPORTIONAL 0x10

struct TEXT_DRAW_TRANSMIT
{
    uint8_t byteFlags;
    float fLetterWidth;
    float fLetterHeight;
    uint32_t dwLetterColor;
    float fLineWidth;
    float fLineHeight;
    uint32_t dwBoxColor;
    uint8_t byteShadow;
    uint8_t byteOutline;
    uint32_t dwBackgroundColor;
    uint8_t byteStyle;
    uint8_t byteSelectable;
    float fX;
    float fY;
    int16_t wModelID;
    CVector vecRot;
    float fZoom;
    int16_t wColor1;            // -1 is the model's own colour
    int16_t wColor2;
};

#pragma pack(pop)

VALIDATE_SIZE(PLAYER_SPAWN_INFO, 50);
VALIDATE_SIZE(NEW_VEHICLE, 63);
VALIDATE_SIZE(PICKUP, 20);
VALIDATE_SIZE(NEW_ACTOR, 27);
VALIDATE_SIZE(NET_MODEL_INFO, 39);
VALIDATE_SIZE(NET_ATTACHED_OBJECT, 52);
VALIDATE_SIZE(MENU_INT, 64);
VALIDATE_SIZE(TEXT_DRAW_TRANSMIT, 63);
