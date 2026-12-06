#pragma once

#include "dma.h"

extern uint16 MI_HARVESTERBODYPART1;
extern uint16 MI_HARVESTERBODYPART2;
extern uint16 MI_HARVESTERBODYPART3;
extern uint16 MI_HARVESTERBODYPART4;
extern uint16 MI_GRASSHOUSE;
extern uint16 MI_GRASSPLANT;
extern uint16 MI_MONEY;
extern uint16 MI_NITRO_BOTTLE_SMALL;
extern uint16 MI_NITRO_BOTTLE_LARGE;
extern uint16 MI_NITRO_BOTTLE_DOUBLE;
extern uint16 MI_HYDRAULICS;
extern uint16 MI_STEREO_UPGRADE;
extern uint16 MI_OFFROAD_WHEEL;
extern uint16 MI_PICKUP_ADRENALINE;
extern uint16 MI_PICKUP_BODYARMOUR;
extern uint16 MI_PICKUP_HEALTH;
extern uint16 MI_PICKUP_PROPERTY;
extern uint16 MI_PICKUP_PROPERTY_FORSALE;
extern uint16 MI_PICKUP_KILLFRENZY;
extern uint16 MI_PICKUP_2P_KILLFRENZY;
extern uint16 MI_PICKUP_BONUS;
extern uint16 MI_PICKUP_CLOTHES;
extern uint16 MI_OYSTER;
extern uint16 MI_HORSESHOE;
extern uint16 MI_PICKUP_INFO;
extern uint16 MI_PICKUP_BRIBE;
extern uint16 MI_PICKUP_CAMERA;
extern uint16 MI_PICKUP_REVENUE;
extern uint16 MI_PICKUP_SAVEGAME;
extern uint16 MI_JELLYFISH;
extern uint16 MI_JELLYFISH01;
extern uint16 MI_COLLECTABLE1;
extern uint16 MI_CARMINE;
extern uint16 MI_NAUTICALMINE;
extern uint16 MI_BRIEFCASE;
extern uint16 MI_BEACHBALL;
extern uint16 MI_BUOY;
extern uint16 MI_ROADWORKBARRIER1;
extern uint16 MI_ROADBLOCKFUCKEDCAR1;
extern uint16 MI_ROADBLOCKFUCKEDCAR2;
extern uint16 MI_BEACHBALL;
extern uint16 MI_BEACHTOWEL01;
extern uint16 MI_BEACHTOWEL04;
extern uint16 MI_SAMSITE;
extern uint16 MI_SAMSITE2;
extern uint16 MI_TRAINCROSSING;
// Android calls these MI_FIRE_HYDRANT, MI_MLAMPPOST, MI_SINGLESTREETLIGHTS1 to 3, MI_DOUBLESTREETLIGHTS, MI_TRAINCROSSING1, MI_MAGNOCRANE,
// MI_CRANETROLLEY and MI_QUARRYCRANE_ARM: these are the binary's names for them
extern uint16 miFireHydrant;
extern uint16 MI_PARKINGMETER;
extern uint16 miParkingmeterG;
extern uint16 miMagnocrane5SFS;
extern uint16 miBonyrdwindsock;
extern uint16 miMlamppost;
extern uint16 miLamppost1;
extern uint16 miLamppost2;
extern uint16 miLamppost3;
extern uint16 miDoublestreetlight1;
extern uint16 miTraincross1;
extern uint16 miMagnoCrane03;
extern uint16 miTwrCraneM02;
extern uint16 miQuarryCranearm;
// Android's MI_RCBOMB
extern uint16 miRcbomb;
// Android's MI_IMY_SHASH_WALL
extern uint16 miImySmashWall;
extern uint16 MI_GRASSHOUSE;
// Android's MI_GANG_SMOKE
extern uint16 miCjCiggy;
// Android's name for it, which PedGroup.cpp and TaskGangs.cpp read
#define MI_GANG_SMOKE miCjCiggy
extern uint16 MI_RHYMESBOOK;
extern uint16 MI_TRAFFICLIGHTS;
extern uint16 MI_ESCALATORSTEP;
extern uint16 MI_ESCALATORSTEP8;
extern uint16 MI_TRAFFICLIGHTS_VERTICAL;
extern uint16 MI_TRAFFICLIGHTS_MIAMI;
extern uint16 MI_TRAFFICLIGHTS_VEGAS;
extern uint16 MI_TRAFFICLIGHTS_TWOVERTICAL;
extern uint16 MI_TRAFFICLIGHTS_3;
extern uint16 MI_TRAFFICLIGHTS_4;
extern uint16 MI_TRAFFICLIGHTS_5;
extern uint16 MI_TRAFFICLIGHTS_GAY;
extern uint16 MI_PHONEBOOTH1;
extern uint16 MI_FLARE;
extern uint16 MI_OBJECTFORMAGNOCRANE1;
extern uint16 MI_OBJECTFORMAGNOCRANE2;
extern uint16 MI_OBJECTFORMAGNOCRANE3;
extern uint16 MI_OBJECTFORMAGNOCRANE4;
extern uint16 MI_OBJECTFORMAGNOCRANE5;
extern uint16 MI_OBJECTFORBUILDINGSITECRANE1;
extern uint16 MI_CRANE_HARNESS;
extern uint16 MI_CRANE_MAGNET;
extern uint16 MI_QUARY_ROCK1;
extern uint16 MI_QUARY_ROCK2;
extern uint16 MI_QUARY_ROCK3;
extern uint16 MI_DEAD_TIED_COP;
extern uint16 MI_WRECKING_BALL;
extern uint16 MI_WONG_DISH;
extern uint16 MI_KMB_ROCK;
extern uint16 MI_KMB_PLANK;
extern uint16 MI_KMB_BOMB;
extern uint16 MI_MINI_MAGNET;
extern uint16 MI_PARKBENCH;
extern uint16 miWastebin;
extern uint16 miBin1;
extern uint16 miPostbox1;
extern uint16 miNewsstand1;
extern uint16 miTrafficcone;
extern uint16 miDump1;
extern uint16 miBussign1;
extern uint16 miNoparkingsign;
extern uint16 miPhonesign;
extern uint16 miBollardlight;
extern uint16 miParktable1;
extern uint16 miTelgrphpole02;
extern uint16 miRoadworkbarrier;
extern uint16 miStreetlamp1;
extern uint16 miStreetlamp2;
// Android's MI_GANG_DRINK
extern uint16 miCjBearBottle;
// Android's name for it, which PedGroup.cpp and TaskGangs.cpp read
#define MI_GANG_DRINK miCjBearBottle
extern uint16 MI_POOL_CUE_BALL;

void TestModelIndices();
// Android's MI_LOUNGE_WOOD_UP, MI_LOUNGE_TOWEL_UP, MI_LOUNGE_WOOD_DN, MI_LOTION, MI_BEACHTOWEL02 and MI_BEACHTOWEL03
extern uint16 miLoungeWoodUp;
extern uint16 miLoungeTowelUp;
extern uint16 miLoungeWoodDn;
extern uint16 miLotion;
extern uint16 miBeachtowel02;
extern uint16 miBeachtowel03;

// InitModelIndices's other indices. The mi* ones are the binary's names; Android's are in the comments
extern uint16 miDocCraneCab0;   // Android's MODELID_CRANE_1
extern uint16 miDocCraneCab01;  // Android's MODELID_CRANE_2
extern uint16 miDocCraneCab02;  // Android's MODELID_CRANE_3
extern uint16 miDocCraneCab03;  // Android's MODELID_CRANE_4
extern uint16 miBoatcraneleg0;  // Android's MODELID_CRANE_5
extern uint16 miLODnetopa0;     // Android's MODELID_CRANE_6
extern uint16 miMallFans;       // Android's MI_MALLFAN
extern uint16 miHtlFanRotateNt; // Android's MI_HOTELFAN_NIGHT
extern uint16 miHtlFanRotateDy; // Android's MI_HOTELFAN_DAY
extern uint16 miHotroomfan;     // Android's MI_HOTROOMFAN
extern uint16 MI_TELLY;
extern uint16 MI_GLASS1;
extern uint16 MI_GLASS8;
extern uint16 MI_EXPLODINGBARREL;
extern uint16 MI_PICKUP_INFO;
extern uint16 MI_PICKUP_BONUS;
extern uint16 MI_PICKUP_BRIBE;
extern uint16 MI_PICKUP_KILLFRENZY;
extern uint16 MI_PICKUP_CAMERA;
extern uint16 miGunPara; // Android's MI_PICKUP_PARACHUTE
extern uint16 MI_PICKUP_REVENUE;
extern uint16 MI_PICKUP_SAVEGAME;
extern uint16 MI_PICKUP_CLOTHES;
extern uint16 mi2player;  // Android's MI_PICKUP_2P_COOP
extern uint16 miParaPack; // Android's MI_PARACHUTE_BACKPACK
extern uint16 MI_OYSTER;
extern uint16 MI_HORSESHOE;
extern uint16 miLamppost1_1;     // Android's MI_LAMPPOST1
extern uint16 miLittlehaPolice;  // Android's MI_LITTLEHA_POLICE
extern uint16 miTrafficlight1_0; // Android's MI_TRAFFICLIGHT01
extern uint16 miOdLightbeam;     // Android's MI_LIGHTBEAM
extern uint16 miApRadar101;      // Android's MI_AIRPORTRADAR
extern uint16 miSandcastle1;     // Android's MI_SANDCASTLE1
extern uint16 miSandcastle2;     // Android's MI_SANDCASTLE2
extern uint16 miFish1single;     // Android's MI_FISH1SINGLE
extern uint16 miFish1s;          // Android's MI_FISH1S
extern uint16 miFish2single;     // Android's MI_FISH2SINGLE
extern uint16 miFish2s;          // Android's MI_FISH2S
extern uint16 miFish3single;     // Android's MI_FISH3SINGLE
extern uint16 miFish3s;          // Android's MI_FISH3S
extern uint16 miTurtle;          // Android's MI_TURTLE
extern uint16 miDolphin;         // Android's MI_DOLPHIN
extern uint16 miShark;           // Android's MI_SHARK
extern uint16 miSubmarine;       // Android's MI_SUBMARINE
extern uint16 miBlimpNight;      // Android's MI_BLIMP_NIGHT
extern uint16 miBlimpDay;        // Android's MI_BLIMP_DAY
extern uint16 miYtMainBody;      // Android's MI_YT_MAIN_BODY
extern uint16 miYtMainBody2;     // Android's MI_YT_MAIN_BODY2
extern uint16 miBballCol;        // Android's MI_BASKETBALL
extern uint16 miPunchbagnu;      // Android's MI_PUNCHBAG
extern uint16 miImyBbox;         // Android's MI_IMY_GRAY_CRATE
extern uint16 miBarBarrier10;    // Android's MI_FENCE
extern uint16 miBarBarrier12;    // Android's MI_FENCE2
extern uint16 miBomb;            // Android's MI_FREEFALL_BOMB
extern uint16 miAbCarcass;       // Android's MI_HANGING_CARCASS
extern uint16 miKmbAtm3;         // Android's MI_ATM

inline bool IsMIMagnet(uint32 MI)
{
    return MI == MI_CRANE_MAGNET || MI == MI_CRANE_HARNESS || MI == MI_MINI_MAGNET || MI == MI_WRECKING_BALL ? true : false;
}
