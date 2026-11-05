.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStencilShadows__Process:near
extern FrontEndMenuManager:byte
extern TheCamera:byte
extern ThePaths:byte
extern _ZN10CCollision6UpdateEv:near
extern _ZN10CCullZones6UpdateEv:near
extern _ZN10CGameLogic6UpdateEv:near
extern _ZN10CSetPieces6UpdateEv:near
extern _ZN10CSkidmarks6UpdateEv:near
extern _ZN10CSpecialFX6UpdateEv:near
extern _ZN10CStreaming6UpdateEv:near
extern _ZN10CTimeCycle20m_CurrentStoredValueE:byte
extern _ZN10CTimeCycle6UpdateEv:near
extern _ZN11CAudioZones6UpdateEb7CVector:near
extern _ZN11CPopulation6UpdateEb:near
extern _ZN11CRoadBlocks18GenerateRoadBlocksEv:near
extern _ZN11CTheScripts7ProcessEv:near
extern _ZN11CWaterLevel14PreRenderWaterEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN12CCutsceneMgr6UpdateEv:near
extern _ZN12CFireManager6UpdateEv:near
extern _ZN12CLoadMonitor10BeginFrameEv:near
extern _ZN12CLoadMonitor8EndFrameEv:near
extern _ZN12CMenuManager7ProcessEv:near
extern _ZN12CPostEffects6UpdateEv:near
extern _ZN12CUserDisplay7ProcessEv:near
extern _ZN13CCreepingFire6UpdateEv:near
extern _ZN13CMovingThings6UpdateEv:near
extern _ZN13CWaterCannons6UpdateEv:near
extern _ZN14BreakManager_c6UpdateEf:near
extern _ZN14CConversations6UpdateEv:near
extern _ZN14CWindModifiers6NumberE:byte
extern _ZN15ProcObjectMan_c6UpdateEv:near
extern _ZN17CEntryExitManager6UpdateEv:near
extern _ZN17CStuntJumpManager6UpdateEv:near
extern _ZN17CTheCarGenerators7ProcessEv:near
extern _ZN17InteriorManager_c6UpdateEv:near
extern _ZN18CInterestingEvents21ScanForNearbyEntitiesEv:near
extern _ZN22WaterCreatureManager_c6UpdateEf:near
extern _ZN23CCustomBuildingRenderer6UpdateEv:near
extern _ZN25CPedToPlayerConversations6UpdateEv:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN4Fx_c6UpdateEP8RwCameraf:near
extern _ZN5CFont12InitPerFrameEv:near
extern _ZN5CHeli11UpdateHelisEv:near
extern _ZN6CBirds6UpdateEv:near
extern _ZN6CCheat8DoCheatsEv:near
extern _ZN6CClock6UpdateEv:near
extern _ZN6CCover6UpdateEv:near
extern _ZN6CGlass6UpdateEv:near
extern _ZN6CRopes6UpdateEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer21bSkipProcessThisFrameE:byte
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern _ZN6CTrain12UpdateTrainsEv:near
extern _ZN6CWorld7ProcessEv:near
extern _ZN7CBridge6UpdateEv:near
extern _ZN7CCamera11ProcessFadeEv:near
extern _ZN7CCamera7ProcessEv:near
extern _ZN7CClouds6UpdateEv:near
extern _ZN7CCranes12UpdateCranesEv:near
extern _ZN7CDarkel6UpdateEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay6UpdateEv:near
extern _ZN7CWanted15UpdateEachFrameEv:near
extern _ZN7CWeapon13UpdateWeaponsEv:near
extern _ZN8CCarCtrl17RemoveDistantCarsEv:near
extern _ZN8CCarCtrl18GenerateRandomCarsEv:near
extern _ZN8CCarCtrl23PruneVehiclesOfInterestEv:near
extern _ZN8CCarCtrl27RemoveCarsIfThePoolGetsFullEv:near
extern _ZN8CCoronas12DoSunAndMoonEv:near
extern _ZN8CCoronas6UpdateEv:near
extern _ZN8CGarages6UpdateEv:near
extern _ZN8CPickups6UpdateEv:near
extern _ZN8CShadows22UpdatePermanentShadowsEv:near
extern _ZN8CWeather6UpdateEv:near
extern _ZN9CGangWars6UpdateEv:near
extern _ZN9CPathFind15UpdateStreamingEb:near
extern _ZN9CPlantMgr6UpdateERK7CVector:near
extern _ZN9CPopCycle6UpdateEv:near
extern _ZN9CSprite2d12InitPerFrameEv:near
extern _ZN9CSprite2d16SetRecipNearClipEv:near
extern _ZN9CTheZones6UpdateEv:near
extern _replayNotInProgress:near
extern gFireManager:byte
extern g_InterestingEvents:byte
extern g_LoadMonitor:byte
extern g_breakMan:byte
extern g_fx:byte
extern g_interiorMan:byte
extern g_procObjMan:byte
extern g_waterCreatureMan:byte
extern sub_710b50:near
extern unk_858b38:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f97c:byte
extern unk_b79f50:byte
extern unk_b79f90:byte
extern unk_c0b184:byte
public _ZN5CGame7ProcessEv
public loc_53bf49
public loc_53bf61
public loc_53bf66
public loc_53c052
public loc_53c05c
public loc_53c06f
public loc_53c07c
public loc_53c0d5
public loc_53c0f6
public loc_53c10b
public loc_53c110
public loc_53c127
public loc_53c153
public loc_53c158
public loc_53c1a5
public loc_53c1aa
public loc_53c1c6
public loc_53c1d5
public loc_53c234
.text segment byte public use32 'CODE'
_ZN5CGame7ProcessEv:
sub esp, 0Ch
push ebx
push esi
push edi
call near ptr _ZN4CPad10UpdatePadsEv
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10BeginFrameEv
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
xor edx, edx
mov eax, esi
div ecx
mov edi, eax
call near ptr _ZN10CStreaming6UpdateEv
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
mov eax, esi
xor edx, edx
div ecx
mov esi, eax
sub esi, edi
call near ptr _ZN12CCutsceneMgr6UpdateEv
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
test al, al
jne short loc_53bf49
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_53bf49
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager7ProcessEv
loc_53bf49:
call near ptr _ZN9CTheZones6UpdateEv
call near ptr _ZN6CCover6UpdateEv
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_53bf61
add eax, 030h
jmp short loc_53bf66
loc_53bf61:
mov eax, offset unk_b6f02c
loc_53bf66:
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN11CAudioZones6UpdateEb7CVector
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
add esp, 010h
test al, al
mov dword ptr ds:[_ZN14CWindModifiers6NumberE], 0
jne near ptr loc_53c234
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne near ptr loc_53c234
call near ptr _ZN9CSprite2d16SetRecipNearClipEv
call near ptr _ZN9CSprite2d12InitPerFrameEv
call near ptr _ZN5CFont12InitPerFrameEv
call near ptr _ZN6CCheat8DoCheatsEv
call near ptr _ZN6CClock6UpdateEv
call near ptr _ZN8CWeather6UpdateEv
call near ptr _ZN11CTheScripts7ProcessEv
call near ptr _ZN10CCollision6UpdateEv
push 0
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind15UpdateStreamingEb
call near ptr _ZN6CTrain12UpdateTrainsEv
call near ptr _ZN5CHeli11UpdateHelisEv
call near ptr _ZN7CDarkel6UpdateEv
call near ptr _ZN10CSkidmarks6UpdateEv
call near ptr _ZN6CGlass6UpdateEv
call near ptr _ZN7CWanted15UpdateEachFrameEv
call near ptr _ZN13CCreepingFire6UpdateEv
call near ptr _ZN10CSetPieces6UpdateEv
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager6UpdateEv
cmp esi, 4
mov ebx, 1
jae short loc_53c052
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
xor edx, edx
mov eax, esi
div ecx
push ebx
mov edi, eax
call near ptr _ZN11CPopulation6UpdateEb
add esp, 4
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
mov eax, esi
xor edx, edx
div ecx
mov esi, eax
sub esi, edi
jmp short loc_53c05c
loc_53c052:
push 0
call near ptr _ZN11CPopulation6UpdateEb
add esp, 4
loc_53c05c:
call near ptr _ZN7CWeapon13UpdateWeaponsEv
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne short loc_53c06f
call near ptr _ZN17CTheCarGenerators7ProcessEv
loc_53c06f:
cmp byte ptr ds:[_ZN7CReplay4ModeE], bl
je short loc_53c07c
call near ptr _ZN7CCranes12UpdateCranesEv
loc_53c07c:
call near ptr _ZN7CClouds6UpdateEv
call near ptr _ZN13CMovingThings6UpdateEv
call near ptr _ZN13CWaterCannons6UpdateEv
call near ptr _ZN12CUserDisplay7ProcessEv
call near ptr _ZN7CReplay6UpdateEv
call near ptr _ZN6CWorld7ProcessEv
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndFrameEv
mov al, byte ptr ds:[_ZN6CTimer21bSkipProcessThisFrameE]
test al, al
jne short loc_53c0d5
call near ptr _ZN8CPickups6UpdateEv
call near ptr _ZN8CCarCtrl23PruneVehiclesOfInterestEv
call near ptr _ZN8CGarages6UpdateEv
call near ptr _ZN17CEntryExitManager6UpdateEv
call near ptr _ZN17CStuntJumpManager6UpdateEv
call near ptr _ZN6CBirds6UpdateEv
call near ptr _ZN10CSpecialFX6UpdateEv
call near ptr _ZN6CRopes6UpdateEv
loc_53c0d5:
call near ptr _ZN12CPostEffects6UpdateEv
call near ptr _ZN10CTimeCycle6UpdateEv
call near ptr _ZN9CPopCycle6UpdateEv
test byte ptr ds:[unk_c0b184], bl
je short loc_53c0f6
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents21ScanForNearbyEntitiesEv
loc_53c0f6:
call near ptr _replayNotInProgress
test al, al
mov ecx, offset TheCamera
je short loc_53c10b
call near ptr _ZN7CCamera7ProcessEv
jmp short loc_53c110
loc_53c10b:
call near ptr _ZN7CCamera11ProcessFadeEv
loc_53c110:
call near ptr _ZN10CCullZones6UpdateEv
cmp byte ptr ds:[_ZN7CReplay4ModeE], bl
je short loc_53c127
call near ptr _ZN10CGameLogic6UpdateEv
call near ptr _ZN9CGangWars6UpdateEv
loc_53c127:
call near ptr _ZN14CConversations6UpdateEv
call near ptr _ZN25CPedToPlayerConversations6UpdateEv
call near ptr _ZN7CBridge6UpdateEv
call near ptr _ZN8CCoronas12DoSunAndMoonEv
call near ptr _ZN8CCoronas6UpdateEv
call near ptr _ZN8CShadows22UpdatePermanentShadowsEv
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_53c153
add eax, 030h
jmp short loc_53c158
loc_53c153:
mov eax, offset unk_b6f02c
loc_53c158:
push eax
call near ptr _ZN9CPlantMgr6UpdateERK7CVector
call near ptr _ZN23CCustomBuildingRenderer6UpdateEv
mov eax, dword ptr ds:[_ZN10CTimeCycle20m_CurrentStoredValueE]
fld dword ptr [eax*4 + unk_b79f90]
lea edx, [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
push edx
mov dword ptr [esp + 01Ch], 0BFC00000h
fstp dword ptr [esp + 014h]
fld dword ptr [eax*4 + unk_b79f50]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 018h]
call near ptr sub_710b50
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 8
test eax, eax
je short loc_53c1a5
add eax, 030h
jmp short loc_53c1aa
loc_53c1a5:
mov eax, offset unk_b6f02c
loc_53c1aa:
push eax
call near ptr CStencilShadows__Process
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
je short loc_53c1d5
cmp esi, 4
jae short loc_53c1c6
call near ptr _ZN8CCarCtrl18GenerateRandomCarsEv
loc_53c1c6:
call near ptr _ZN11CRoadBlocks18GenerateRoadBlocksEv
call near ptr _ZN8CCarCtrl17RemoveDistantCarsEv
call near ptr _ZN8CCarCtrl27RemoveCarsIfThePoolGetsFullEv
loc_53c1d5:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr ds:[unk_b6f97c]
fmul dword ptr ds:[unk_858b38]
push ecx
mov ecx, offset g_fx
fstp dword ptr [esp]
push eax
call near ptr _ZN4Fx_c6UpdateEP8RwCameraf
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c6UpdateEf
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c6UpdateEv
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_c6UpdateEv
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
push ecx
mov ecx, offset g_waterCreatureMan
fstp dword ptr [esp]
call near ptr _ZN22WaterCreatureManager_c6UpdateEf
loc_53c234:
pop edi
pop esi
pop ebx
add esp, 0Ch
jmp near ptr _ZN11CWaterLevel14PreRenderWaterEv
db 090h
.text ends
end
