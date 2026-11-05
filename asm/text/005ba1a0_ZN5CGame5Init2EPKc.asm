.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _Z13LoadingScreenPKcS0_S0_:near
extern _Z16TestModelIndicesv:near
extern _ZN10CPedGroups4InitEv:near
extern _ZN10CSkidmarks4InitEv:near
extern _ZN10CSpecialFX4InitEv:near
extern _ZN10CStreaming15LoadInitialPedsEv:near
extern _ZN10CStreaming18LoadInitialWeaponsEv:near
extern _ZN10CStreaming19LoadInitialVehiclesEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CPlayerInfo14LoadPlayerSkinEv:near
extern _ZN11CPlayerInfo5ClearEv:near
extern _ZN11CPopulation10InitialiseEv:near
extern _ZN11CRoadBlocks4InitEv:near
extern _ZN11CTheScripts4InitEv:near
extern _ZN11CWaterLevel20WaterLevelInitialiseEv:near
extern _ZN12CAnimManager13LoadAnimFilesEv:near
extern _ZN13CMovingThings4InitEv:near
extern _ZN13CWaterCannons4InitEv:near
extern _ZN14CWeaponEffects4InitEv:near
extern _ZN17CEntryExitManager22PostEntryExitsCreationEv:near
extern _ZN18CCustomCarPlateMgr10InitialiseEv:near
extern _ZN22CInformGroupEventQueue4InitEv:near
extern _ZN24CInformFriendsEventQueue4InitEv:near
extern _ZN4CPed10InitialiseEv:near
extern _ZN5CDraw15ms_fLODDistanceE:byte
extern _ZN5CDraw6SetFOVEf:near
extern _ZN5CHeli9InitHelisEv:near
extern _ZN6CClock10InitialiseEj:near
extern _ZN6CGangs10InitialiseEv:near
extern _ZN6CGlass4InitEv:near
extern _ZN6CRadar10InitialiseEv:near
extern _ZN6CRadar12LoadTexturesEv:near
extern _ZN6CRopes4InitEv:near
extern _ZN6CStats4InitEv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CBridge4InitEv:near
extern _ZN7CClouds4InitEv:near
extern _ZN7CCranes10InitCranesEv:near
extern _ZN7CDarkel4InitEv:near
extern _ZN7CReplay4InitEv:near
extern _ZN7CWeapon17InitialiseWeaponsEv:near
extern _ZN8CClothes4InitEv:near
extern _ZN8CCoronas4InitEv:near
extern _ZN8CCredits13bCreditsGoingE:byte
extern _ZN8CGarages17Init_AfterRestartEv:near
extern _ZN8CGridRef4InitEv:near
extern _ZN8CShadows4InitEv:near
extern _ZN9CPathFind15PreparePathDataEv:near
extern _ZN9CRenderer4InitEv:near
extern _ZN9CShopping4InitEv:near
extern _ZN9CTheZones16PostZoneCreationEv:near
extern aAddParticles:byte
extern aLoadAnimations:byte
extern aLoadScripts:byte
extern aLoadingTheGame:byte
extern aPedInit:byte
extern aSetupGameVaria:byte
extern aSetupPaths:byte
extern aSetupStreaming:byte
extern aSetupWater:byte
public _ZN5CGame5Init2EPKc
public loc_5ba1e0
public loc_5ba241
.text segment byte public use32 'CODE'
_ZN5CGame5Init2EPKc:
push esi
push 0
push offset aAddParticles
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN9CTheZones16PostZoneCreationEv
call near ptr _ZN17CEntryExitManager22PostEntryExitsCreationEv
push 0
push offset aSetupPaths
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 018h
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind15PreparePathDataEv
mov esi, offset _ZN6CWorld7PlayersE
nop
loc_5ba1e0:
mov ecx, esi
call near ptr _ZN11CPlayerInfo5ClearEv
add esi, 0190h
cmp esi, offset _ZN6CWorld11ms_aSectorsE
jl short loc_5ba1e0
mov ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo14LoadPlayerSkinEv
call near ptr _Z16TestModelIndicesv
push 0
push offset aSetupWater
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN8CClothes4InitEv
call near ptr _ZN11CWaterLevel20WaterLevelInitialiseEv
push 042F00000h
call near ptr _ZN5CDraw6SetFOVEf
add esp, 010h
mov dword ptr ds:[_ZN5CDraw15ms_fLODDistanceE], 043FA0000h
call near ptr _ZN18CCustomCarPlateMgr10InitialiseEv
test al, al
pop esi
jne short loc_5ba241
ret
loc_5ba241:
push 0
push offset aSetupStreaming
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN10CStreaming19LoadInitialVehiclesEv
call near ptr _ZN10CStreaming15LoadInitialPedsEv
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push 0
push offset aLoadAnimations
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN12CAnimManager13LoadAnimFilesEv
push 0
push offset aSetupStreaming
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN10CStreaming18LoadInitialWeaponsEv
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
push 0
push offset aPedInit
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN4CPed10InitialiseEv
call near ptr _ZN9CRenderer4InitEv
push 0
push offset aSetupGameVaria
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 044h
call near ptr _ZN6CRadar10InitialiseEv
call near ptr _ZN6CRadar12LoadTexturesEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN7CWeapon17InitialiseWeaponsEv
call near ptr _ZN11CRoadBlocks4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN11CPopulation10InitialiseEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
mov byte ptr ds:[_ZN6CWorld13PlayerInFocusE], 0
call near ptr _ZN8CCoronas4InitEv
call near ptr _ZN8CShadows4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN14CWeaponEffects4InitEv
call near ptr _ZN10CSkidmarks4InitEv
call near ptr _ZN6CGlass4InitEv
call near ptr _ZN8CGarages17Init_AfterRestartEv
push 0
push offset aLoadScripts
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN11CTheScripts4InitEv
call near ptr _ZN6CGangs10InitialiseEv
push 0
push offset aSetupGameVaria
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 048h
push 03E8h
call near ptr _ZN6CClock10InitialiseEj
call near ptr _ZN5CHeli9InitHelisEv
call near ptr _ZN7CCranes10InitCranesEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN13CMovingThings4InitEv
call near ptr _ZN7CDarkel4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN8CGridRef4InitEv
call near ptr _ZN6CStats4InitEv
call near ptr _ZN7CClouds4InitEv
call near ptr _ZN10CSpecialFX4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
call near ptr _ZN6CRopes4InitEv
call near ptr _ZN13CWaterCannons4InitEv
call near ptr _ZN7CBridge4InitEv
call near ptr _ZN10CPedGroups4InitEv
call near ptr _ZN24CInformFriendsEventQueue4InitEv
call near ptr _ZN22CInformGroupEventQueue4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
mov byte ptr ds:[_ZN8CCredits13bCreditsGoingE], 0
call near ptr _ZN7CReplay4InitEv
call near ptr _ZN9CShopping4InitEv
push 0
push 0
push 0
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 040h
mov al, 1
ret
db 090h,090h,090h,090h
.text ends
end
