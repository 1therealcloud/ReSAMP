.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern Camera:byte
extern TheCamera:byte
extern ThePaths:byte
extern _ZN10CGameLogic17InitAtStartOfGameEv:near
extern _ZN10CSkidmarks5ClearEv:near
extern _ZN10CSpecialFX4InitEv:near
extern _ZN10CStreaming15DisableCopBikesEb:near
extern _ZN10CStreaming28RemoveInappropriatePedModelsEv:near
extern _ZN10CTimeCycle10InitialiseEb:near
extern _ZN11CMenuSystem10InitialiseEv:near
extern _ZN11CPlayerInfo5ClearEv:near
extern _ZN11CPopulation10InitialiseEv:near
extern _ZN11CRoadBlocks4InitEv:near
extern _ZN11CTheScripts15StartTestScriptEv:near
extern _ZN11CTheScripts4InitEv:near
extern _ZN11CTheScripts7ProcessEv:near
extern _ZN12CAudioEngine15ResetStatisticsEv:near
extern _ZN12CFireManager4InitEv:near
extern _ZN12CPostEffects21ScriptResetForEffectsEv:near
extern _ZN12CUserDisplay4InitEv:near
extern _ZN13CMovingThings4InitEv:near
extern _ZN13CWaterCannons4InitEv:near
extern _ZN15ProcObjectMan_c4InitEv:near
extern _ZN17CTheCarGenerators4InitEv:near
extern _ZN17CVehicleRecording4InitEv:near
extern _ZN17InteriorManager_c4InitEv:near
extern _ZN22CRealTimeShadowManager4InitEv:near
extern _ZN22WaterCreatureManager_c4InitEv:near
extern _ZN29CDecisionMakerTypesFileLoader7ReStartEv:near
extern _ZN4CHud12ReInitialiseEv:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed10InitialiseEv:near
extern _ZN5CDraw15ms_fLODDistanceE:byte
extern _ZN5CDraw6SetFOVEf:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CHeli9InitHelisEv:near
extern _ZN6CClock10InitialiseEj:near
extern _ZN6CCover4InitEv:near
extern _ZN6CGangs10InitialiseEv:near
extern _ZN6CGlass4InitEv:near
extern _ZN6CRadar10InitialiseEv:near
extern _ZN6CRopes4InitEv:near
extern _ZN6CStats4InitEv:near
extern _ZN6CTimer10InitialiseEv:near
extern _ZN6CTrain10InitTrainsEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld19bDoingCarCollisionsE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera11SetRwCameraEP8RwCamera:near
extern _ZN7CCamera4InitEv:near
extern _ZN7CCamera7ProcessEv:near
extern _ZN7CCranes10InitCranesEv:near
extern _ZN7CDarkel4InitEv:near
extern _ZN7CWanted25InitialiseStaticVariablesEv:near
extern _ZN7CWeapon17InitialiseWeaponsEv:near
extern _ZN8CCarCtrl6ReInitEv:near
extern _ZN8CGarages17Init_AfterRestartEv:near
extern _ZN8CRestart10InitialiseEv:near
extern _ZN8CWeather4InitEv:near
extern _ZN9CGangWars17InitAtStartOfGameEv:near
extern _ZN9CMessages4InitEv:near
extern _ZN9CPathFind6ReInitEv:near
extern _ZN9CPopCycle10InitialiseEv:near
extern gFireManager:byte
extern g_interiorMan:byte
extern g_procObjMan:byte
extern g_realTimeShadowMan:byte
extern g_waterCreatureMan:byte
extern gbLARiots:byte
extern gbLARiots_NoPoliceCars:byte
extern unk_ba67a8:byte
public _ZN5CGame25ReInitGameObjectVariablesEv
public loc_53bdb0
public loc_53bea1
.text segment byte public use32 'CODE'
_ZN5CGame25ReInitGameObjectVariablesEv:
push ebx
push esi
push edi
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4InitEv
call near ptr _ZN10CGameLogic17InitAtStartOfGameEv
call near ptr _ZN9CGangWars17InitAtStartOfGameEv
call near ptr _ZN7CWanted25InitialiseStaticVariablesEv
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4InitEv
mov eax, dword ptr ds:[Camera]
push eax
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11SetRwCameraEP8RwCamera
call near ptr _ZN10CSkidmarks5ClearEv
call near ptr _ZN8CWeather4InitEv
call near ptr _ZN6CCover4InitEv
call near ptr _ZN12CUserDisplay4InitEv
call near ptr _ZN9CMessages4InitEv
call near ptr _ZN8CRestart10InitialiseEv
call near ptr _ZN12CPostEffects21ScriptResetForEffectsEv
xor ebx, ebx
mov byte ptr ds:[_ZN6CWorld19bDoingCarCollisionsE], bl
call near ptr _ZN4CHud12ReInitialiseEv
call near ptr _ZN6CRadar10InitialiseEv
call near ptr _ZN8CCarCtrl6ReInitEv
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind6ReInitEv
push ebx
call near ptr _ZN10CTimeCycle10InitialiseEb
call near ptr _ZN9CPopCycle10InitialiseEv
push 042F00000h
call near ptr _ZN5CDraw6SetFOVEf
add esp, 8
mov dword ptr ds:[_ZN5CDraw15ms_fLODDistanceE], 043FA0000h
mov dword ptr ds:[_ZN5CGame8currAreaE], ebx
call near ptr _ZN4CPed10InitialiseEv
call near ptr _ZN7CWeapon17InitialiseWeaponsEv
call near ptr _ZN11CPopulation10InitialiseEv
mov esi, offset _ZN6CWorld7PlayersE
mov edi, 2
jmp short loc_53bdb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_53bdb0:
mov ecx, esi
call near ptr _ZN11CPlayerInfo5ClearEv
add esi, 0190h
dec edi
jne short loc_53bdb0
mov byte ptr ds:[_ZN6CWorld13PlayerInFocusE], bl
call near ptr _ZN6CGlass4InitEv
mov byte ptr ds:[gbLARiots_NoPoliceCars], bl
mov byte ptr ds:[gbLARiots], bl
call near ptr _ZN11CTheScripts4InitEv
call near ptr _ZN11CMenuSystem10InitialiseEv
call near ptr _ZN6CGangs10InitialiseEv
call near ptr _ZN6CTimer10InitialiseEv
push 03E8h
call near ptr _ZN6CClock10InitialiseEj
call near ptr _ZN17CTheCarGenerators4InitEv
call near ptr _ZN5CHeli9InitHelisEv
call near ptr _ZN13CMovingThings4InitEv
call near ptr _ZN7CDarkel4InitEv
call near ptr _ZN6CStats4InitEv
call near ptr _ZN8CGarages17Init_AfterRestartEv
call near ptr _ZN11CRoadBlocks4InitEv
push ebx
call near ptr _ZN10CStreaming15DisableCopBikesEb
add esp, 8
call near ptr _ZN10CSpecialFX4InitEv
call near ptr _ZN6CRopes4InitEv
call near ptr _ZN13CWaterCannons4InitEv
call near ptr _ZN29CDecisionMakerTypesFileLoader7ReStartEv
call near ptr _ZN17CVehicleRecording4InitEv
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager4InitEv
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c4InitEv
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c4InitEv
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c4InitEv
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager4InitEv
call near ptr _ZN10CStreaming28RemoveInappropriatePedModelsEv
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine15ResetStatisticsEv
cmp byte ptr ds:[unk_ba67a8], bl
jne short loc_53bea1
call near ptr _ZN7CCranes10InitCranesEv
call near ptr _ZN11CTheScripts15StartTestScriptEv
call near ptr _ZN11CTheScripts7ProcessEv
mov ecx, offset TheCamera
call near ptr _ZN7CCamera7ProcessEv
call near ptr _ZN6CTrain10InitTrainsEv
loc_53bea1:
push 1
push 1
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
push 1
push 1
push 1
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
