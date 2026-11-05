.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z:near
extern ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z:near
extern CPed__GetWantedLevel:near
extern CScriptEngine__cleanUpThisObject:near
extern CTaskSimpleCarSetPedInVehicle__ctor:near
extern CTaskSimpleCarSetPedInVehicle__dtor:near
extern CTaskSimpleCarSetPedInVehicle__m1C:near
extern CTheScripts__IsVehicleStopped:near
extern CWeather__forceWeather:near
extern ScriptParams:byte
extern ThePaths:byte
extern TheText:byte
extern _CPool_CObject__atHandle:near
extern _CPool_CPed__handleOf:near
extern _ZN11CPlayerInfo14MakePlayerSafeEbf:near
extern _ZN11CPopulation20ms_nTotalMissionPedsE:byte
extern _ZN11CTheScripts14CleanUpThisPedEP4CPed:near
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN11CTheScripts14UpsideDownCarsE:byte
extern _ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle:near
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN11CTheScripts31bAddNextMessageToPreviousBriefsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CCivilianPedC2E8ePedTypej:near
extern _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:near
extern _ZN13CEmergencyPedC2Ejj:near
extern _ZN14CRunningScript15StoreParametersEs:near
extern _ZN14CRunningScript17CollectParametersEs:near
extern _ZN14CRunningScript17UpdateCompareFlagEh:near
extern _ZN14CRunningScript22CharInAreaCheckCommandEi:near
extern _ZN14CRunningScript23ReadTextLabelFromScriptEPch:near
extern _ZN14CRunningScript46GetCorrectPedModelIndexForEmergencyServiceTypeEiPi:near
extern _ZN15CMissionCleanup15AddEntityToListEih:near
extern _ZN15CMissionCleanup20RemoveEntityFromListEih:near
extern _ZN19CUpsideDownCarCheck13AddCarToCheckEi:near
extern _ZN19CUpsideDownCarCheck18RemoveCarFromCheckEi:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN4CPednwEj:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCopPedC2E8eCopType:near
extern _ZN7CWanted21SetMaximumWantedLevelEi:near
extern _ZN8CCarCtrl20CarDensityMultiplierE:byte
extern _ZN8CWeather14ReleaseWeatherEv:near
extern _ZN8CWeather15ForceWeatherNowEs:near
extern _ZN9CMessages20AddMessageWithNumberEPKcPtjtiiiiiib:near
extern _ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii:near
extern _ZN9CMessages25AddMessageJumpQWithNumberEPtjtiiiiiib:near
extern _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_47d210:near
extern sub_487a20:near
extern sub_488ec0:near
extern unk_858b3c:byte
extern unk_858c80:byte
extern unk_859014:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
extern unk_a43c88:byte
extern unk_a43c8c:byte
public _ZN14CRunningScript23ProcessCommands400To499Ei
public @@opcode_0190
public @@opcode_0191
public @@opcode_01A1
public @@opcode_01AB
public @@opcode_01AD
public @@opcode_01B2
public loc_47d366
public @@opcode_01B4
public loc_47d40e
public @@opcode_01B5
public @@opcode_01B6
public @@opcode_01B7
public @@opcode_01B9
public loc_47d4f8
public loc_47d517
public loc_47d520
public loc_47d540
public loc_47d548
public @@opcode_01BB
public loc_47d58e
public loc_47d591
public @@opcode_01BC
public loc_47d628
public @@opcode_01BD
public @@opcode_01C0
public @@opcode_01C1
public loc_47d6ff
public @@opcode_01C2
public @@opcode_01C3
public @@opcode_01C4
public loc_47d7cb
public @@opcode_01C5
public loc_47d7ec
public loc_47d7fd
public @@opcode_01C7
public loc_47d81e
public loc_47d82f
public @@opcode_01C8
public loc_47d8af
public loc_47d8ed
public loc_47d921
public loc_47d923
public loc_47d95e
public loc_47d974
public loc_47d9f5
public @@opcode_01E3
public @@opcode_01E4
public @@opcode_01E5
public @@opcode_01E7
public loc_47dbc9
public loc_47dbe8
public loc_47dc07
public @@opcode_01E8
public loc_47dcad
public loc_47dccc
public loc_47dceb
public @@opcode_01E9
public @@opcode_01EA
public loc_47dd97
public loc_47dda5
public @@opcode_01EB
public @@opcode_01EC
public loc_47de5d
public loc_47de84
public @@opcode_01F0
public @@opcode_01F3
public loc_47df00
public loc_47df13
public loc_47df18
public loc_47df1e
public @@opcode_default_04
public @@opcode_table_04
public @@opcode_xlat_table_04
.text segment byte public use32 'CODE'
_ZN14CRunningScript23ProcessCommands400To499Ei:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_47d210
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 058h
push ebx
push esi
mov esi, ecx
lea ecx, [eax - 0190h]
cmp ecx, 063h
push edi
db 0Fh,087h,00h,0Dh,00h,00h ; ja 0x47df40
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x47dfe0]
dd offset @@opcode_xlat_table_04
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x47df58]
dd offset @@opcode_table_04
@@opcode_0190:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
push edx
mov ecx, offset _ZN11CTheScripts14UpsideDownCarsE
call near ptr _ZN19CUpsideDownCarCheck13AddCarToCheckEi
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_0191:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
push eax
mov ecx, offset _ZN11CTheScripts14UpsideDownCarsE
call near ptr _ZN19CUpsideDownCarCheck18RemoveCarFromCheckEi
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01A1:
push eax
mov ecx, esi
call near ptr _ZN14CRunningScript22CharInAreaCheckCommandEi
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01AB:
push eax
mov ecx, esi
call near ptr sub_488ec0
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01AD:
push eax
mov ecx, esi
call near ptr sub_487a20
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B2:
push 3
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
push ecx
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
mov edx, dword ptr ds:[unk_a43c80]
push 1
mov esi, eax
mov eax, dword ptr ds:[unk_a43c7c]
push edx
push eax
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov ecx, esi
mov ebx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_47d366
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 020h], bl
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
loc_47d366:
push ebx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je near ptr loc_47dda5
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je near ptr loc_47dda5
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B4:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov eax, dword ptr ds:[unk_a43c7c]
imul ecx, ecx, 0190h
add ecx, offset _ZN6CWorld7PlayersE
test eax, eax
push 041200000h
je short loc_47d40e
push 0
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
loc_47d40e:
push 1
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B5:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
xor ecx, ecx
mov cx, word ptr ds:[ScriptParams]
push ecx
call near ptr CWeather__forceWeather
add esp, 4
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B6:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
xor edx, edx
mov dx, word ptr ds:[ScriptParams]
push edx
call near ptr _ZN8CWeather15ForceWeatherNowEs
add esp, 4
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B7:
call near ptr _ZN8CWeather14ReleaseWeatherEv
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01B9:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push eax
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
mov esi, eax
mov eax, dword ptr ds:[unk_a43c7c]
test eax, eax
jne short loc_47d517
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_47d4f8
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 020h], 0
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
loc_47d4f8:
push 0
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
loc_47d517:
xor ebx, ebx
lea edi, [esi + 05A0h]
nop
loc_47d520:
mov edx, dword ptr ds:[unk_a43c7c]
cmp dword ptr [edi], edx
jne short loc_47d548
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_47d540
mov eax, dword ptr [esi + 0480h]
mov byte ptr [eax + 020h], bl
jmp short loc_47d548
loc_47d540:
push ebx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_47d548:
inc ebx
add edi, 01Ch
cmp ebx, 0Dh
jb short loc_47d520
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01BB:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
push ecx
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
call near ptr _CPool_CObject__atHandle
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_47d58e
lea eax, [ecx + 030h]
jmp short loc_47d591
loc_47d58e:
add eax, 4
loc_47d591:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[ScriptParams], ecx
push 3
mov ecx, esi
mov dword ptr ds:[unk_a43c7c], edx
mov dword ptr ds:[unk_a43c80], eax
call near ptr _ZN14CRunningScript15StoreParametersEs
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01BC:
push 4
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push edx
call near ptr _CPool_CObject__atHandle
mov edx, dword ptr ds:[unk_a43c84]
mov ecx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 074h], edx
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[unk_859014]
mov esi, eax
mov eax, dword ptr ds:[unk_a43c7c]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], ecx
fnstsw ax
test ah, 041h
jp short loc_47d628
mov eax, ecx
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 07Ch]
add esp, 8
loc_47d628:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], ecx
push 0
mov dword ptr [esp + 030h], edx
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esi]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esp + 038h], edx
lea edx, [esp + 038h]
push esi
push edx
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], ecx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
add esp, 8
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01BD:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jmp near ptr loc_47dd97
@@opcode_01C0:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
imul ecx, ecx, 0190h
mov ecx, dword ptr [ecx + _ZN6CWorld7PlayersE]
call near ptr CPed__GetWantedLevel
jmp near ptr loc_47dd97
@@opcode_01C1:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edx
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
push eax
mov byte ptr [esp + 078h], 0
call near ptr CTheScripts__IsVehicleStopped
add esp, 4
test al, al
je short loc_47d6ff
mov byte ptr [esp + 074h], 1
loc_47d6ff:
mov eax, dword ptr [esp + 074h]
push eax
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01C2:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
push ecx
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
push eax
call near ptr _ZN11CTheScripts14CleanUpThisPedEP4CPed
mov al, byte ptr [esi + 0C6h]
add esp, 4
test al, al
je near ptr loc_47d82f
push 2
jmp near ptr loc_47d81e
@@opcode_01C3:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
push eax
call near ptr _ZN11CTheScripts18CleanUpThisVehicleEP8CVehicle
mov al, byte ptr [esi + 0C6h]
add esp, 4
test al, al
je short loc_47d7fd
push 1
jmp short loc_47d7ec
@@opcode_01C4:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push edx
call near ptr _CPool_CObject__atHandle
push eax
call near ptr CScriptEngine__cleanUpThisObject
mov al, byte ptr [esi + 0C6h]
add esp, 4
test al, al
je short loc_47d7cb
mov eax, dword ptr ds:[ScriptParams]
push 3
push eax
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup20RemoveEntityFromListEih
loc_47d7cb:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01C5:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 2
loc_47d7ec:
mov ecx, dword ptr ds:[ScriptParams]
push ecx
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup20RemoveEntityFromListEih
loc_47d7fd:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01C7:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 3
loc_47d81e:
mov edx, dword ptr ds:[ScriptParams]
push edx
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup20RemoveEntityFromListEih
loc_47d82f:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01C8:
push 4
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
mov ecx, dword ptr ds:[unk_a43c7c]
push offset unk_a43c80
push ecx
mov ecx, esi
mov ebx, eax
call near ptr _ZN14CRunningScript46GetCorrectPedModelIndexForEmergencyServiceTypeEiPi
mov eax, dword ptr ds:[unk_a43c7c]
cmp eax, 6
jne short loc_47d8af
push 07C4h
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov dword ptr [esp + 06Ch], 0
je near ptr loc_47d921
mov edx, dword ptr ds:[unk_a43c80]
push edx
mov ecx, eax
call near ptr _ZN7CCopPedC2E8eCopType
jmp short loc_47d923
loc_47d8af:
cmp eax, 012h
je short loc_47d8ed
cmp eax, 013h
je short loc_47d8ed
push 079Ch
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov dword ptr [esp + 06Ch], 2
je short loc_47d921
mov ecx, dword ptr ds:[unk_a43c80]
mov edx, dword ptr ds:[unk_a43c7c]
push ecx
push edx
mov ecx, eax
call near ptr _ZN12CCivilianPedC2E8ePedTypej
jmp short loc_47d923
loc_47d8ed:
push 079Ch
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov dword ptr [esp + 06Ch], 1
je short loc_47d921
mov ecx, dword ptr ds:[unk_a43c80]
mov edx, dword ptr ds:[unk_a43c7c]
push ecx
push edx
mov ecx, eax
call near ptr _ZN13CEmergencyPedC2Ejj
jmp short loc_47d923
loc_47d921:
xor eax, eax
loc_47d923:
mov edi, eax
push 2
mov ecx, edi
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr _ZN4CPed16SetCharCreatedByEh
mov edx, dword ptr [edi + 046Ch]
and edx, 07FFFFFFFh
mov dword ptr [edi + 046Ch], edx
test byte ptr [ebx + 0429h], 2
mov eax, edx
je short loc_47d95e
and eax, 0FFFFDFFFh
mov dword ptr [edi + 046Ch], eax
loc_47d95e:
mov ecx, dword ptr ds:[unk_a43c84]
xor eax, eax
test ecx, ecx
jl short loc_47d974
push ecx
push ebx
call near ptr _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
add esp, 8
loc_47d974:
push 0
push eax
push ebx
lea ecx, [esp + 050h]
call near ptr CTaskSimpleCarSetPedInVehicle__ctor
push edi
lea ecx, [esp + 048h]
mov dword ptr [esp + 070h], 3
mov byte ptr [esp + 064h], 1
call near ptr CTaskSimpleCarSetPedInVehicle__m1C
lea ecx, [esp + 044h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr CTaskSimpleCarSetPedInVehicle__dtor
mov ecx, dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE]
inc ecx
push edi
mov dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE], ecx
call near ptr _ZN6CWorld3AddEP7CEntity
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
add esp, 4
push edi
call near ptr _CPool_CPed__handleOf
push 1
mov ecx, esi
mov dword ptr ds:[ScriptParams], eax
call near ptr _ZN14CRunningScript15StoreParametersEs
mov al, byte ptr [esi + 0C6h]
test al, al
je short loc_47d9f5
mov eax, dword ptr ds:[ScriptParams]
push 2
push eax
mov ecx, offset _ZN11CTheScripts14MissionCleanUpE
call near ptr _ZN15CMissionCleanup15AddEntityToListEih
loc_47d9f5:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E3:
push 8
lea ecx, [esp + 024h]
push ecx
mov ecx, esi
call near ptr _ZN14CRunningScript23ReadTextLabelFromScriptEPch
lea edx, [esp + 020h]
push edx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 3
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c80]
mov edx, dword ptr ds:[unk_a43c7c]
push -1
push -1
push -1
push -1
push -1
push eax
dec ecx
push ecx
push edx
push edi
call near ptr _ZN9CMessages23AddBigMessageWithNumberEPtjtiiiiii
add esp, 024h
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E4:
push 8
lea eax, [esp + 024h]
push eax
mov ecx, esi
call near ptr _ZN14CRunningScript23ReadTextLabelFromScriptEPch
lea ecx, [esp + 020h]
push ecx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 3
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov bl, byte ptr ds:[_ZN11CTheScripts31bAddNextMessageToPreviousBriefsE]
mov eax, dword ptr ds:[ScriptParams]
test bl, bl
setne dl
xor ecx, ecx
mov cx, word ptr ds:[unk_a43c80]
push edx
mov edx, dword ptr ds:[unk_a43c7c]
push -1
push -1
push -1
push -1
push -1
push eax
push ecx
push edx
push edi
call near ptr _ZN9CMessages20AddMessageWithNumberEPKcPtjtiiiiiib
add esp, 028h
mov byte ptr ds:[_ZN11CTheScripts31bAddNextMessageToPreviousBriefsE], 1
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E5:
push 8
lea eax, [esp + 024h]
push eax
mov ecx, esi
call near ptr _ZN14CRunningScript23ReadTextLabelFromScriptEPch
lea ecx, [esp + 020h]
push ecx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 3
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov bl, byte ptr ds:[_ZN11CTheScripts31bAddNextMessageToPreviousBriefsE]
mov eax, dword ptr ds:[ScriptParams]
test bl, bl
setne dl
xor ecx, ecx
mov cx, word ptr ds:[unk_a43c80]
push edx
mov edx, dword ptr ds:[unk_a43c7c]
push -1
push -1
push -1
push -1
push -1
push eax
push ecx
push edx
push edi
call near ptr _ZN9CMessages25AddMessageJumpQWithNumberEPtjtiiiiiib
add esp, 028h
mov byte ptr ds:[_ZN11CTheScripts31bAddNextMessageToPreviousBriefsE], 1
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E7:
push 6
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr ds:[unk_a43c84]
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], eax
fcomp dword ptr [esp + 018h]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr ds:[unk_a43c88]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr ds:[unk_a43c8c]
fnstsw ax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 074h], edx
test ah, 041h
jne short loc_47dbc9
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], eax
loc_47dbc9:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_47dbe8
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
loc_47dbe8:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 041h
jne short loc_47dc07
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 074h]
fstp dword ptr [esp + 074h]
mov dword ptr [esp + 0Ch], edx
loc_47dc07:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push 0
push 1
push 0
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 034h]
push eax
push ecx
push edx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E8:
push 6
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr ds:[unk_a43c84]
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], eax
fcomp dword ptr [esp + 018h]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr ds:[unk_a43c88]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr ds:[unk_a43c8c]
fnstsw ax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 074h], edx
test ah, 041h
jne short loc_47dcad
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], eax
loc_47dcad:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_47dccc
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
loc_47dccc:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 074h]
fnstsw ax
test ah, 041h
jne short loc_47dceb
fld dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 074h]
fstp dword ptr [esp + 074h]
mov dword ptr [esp + 0Ch], edx
loc_47dceb:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push 0
push 1
push 1
push eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 034h]
push eax
push ecx
push edx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind20SwitchRoadsOffInAreaEffffffbbb
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01E9:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
movzx ecx, byte ptr [eax + 0484h]
mov dword ptr ds:[ScriptParams], ecx
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript15StoreParametersEs
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01EA:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edx
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
movzx eax, byte ptr [eax + 0488h]
loc_47dd97:
push 1
mov ecx, esi
mov dword ptr ds:[ScriptParams], eax
call near ptr _ZN14CRunningScript15StoreParametersEs
loc_47dda5:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01EB:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE], ecx
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01EC:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push edx
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
test eax, eax
je short loc_47de84
mov ecx, dword ptr ds:[unk_a43c7c]
test ecx, ecx
mov ecx, dword ptr [eax + 040h]
je short loc_47de5d
or ecx, 1
mov dword ptr [eax + 040h], ecx
mov ecx, dword ptr [eax + 0384h]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [eax + 08Ch]
fld dword ptr [ecx + 0Ch]
fmul dword ptr ds:[unk_858c80]
fstp dword ptr [eax + 090h]
fld dword ptr [ecx + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 0A0h]
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
loc_47de5d:
and ecx, 0FFFFFFFEh
mov dword ptr [eax + 040h], ecx
mov ecx, dword ptr [eax + 0384h]
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 08Ch], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 090h], edx
mov ecx, dword ptr [ecx + 024h]
mov dword ptr [eax + 0A0h], ecx
loc_47de84:
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01F0:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
push edx
call near ptr _ZN7CWanted21SetMaximumWantedLevelEi
add esp, 4
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_01F3:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
mov cl, byte ptr [eax + 0B9h]
test cl, cl
mov byte ptr [esp + 074h], 1
jbe short loc_47df1e
movzx ecx, cl
test ecx, ecx
jbe short loc_47df1e
lea edx, [eax + 0BCh]
mov edi, edi
loc_47df00:
mov eax, dword ptr [edx]
test eax, eax
je short loc_47df18
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 1
je short loc_47df13
cmp al, 2
jne short loc_47df18
loc_47df13:
mov byte ptr [esp + 074h], 0
loc_47df18:
add edx, 4
dec ecx
jne short loc_47df00
loc_47df1e:
mov ecx, dword ptr [esp + 074h]
push ecx
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
mov ecx, dword ptr [esp + 064h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 064h
ret 4
@@opcode_default_04:
mov ecx, dword ptr [esp + 064h]
pop edi
pop esi
or al, 0FFh
mov dword ptr fs:[0], ecx
pop ebx
add esp, 064h
ret 4
mov edi, edi
@@opcode_table_04:
dd offset @@opcode_0190
dd offset @@opcode_0191
dd offset @@opcode_01A1
dd offset @@opcode_01AB
dd offset @@opcode_01AD
dd offset @@opcode_01B2
dd offset @@opcode_01B4
dd offset @@opcode_01B5
dd offset @@opcode_01B6
dd offset @@opcode_01B7
dd offset @@opcode_01B9
dd offset @@opcode_01BB
dd offset @@opcode_01BC
dd offset @@opcode_01BD
dd offset @@opcode_01C0
dd offset @@opcode_01C1
dd offset @@opcode_01C2
dd offset @@opcode_01C3
dd offset @@opcode_01C4
dd offset @@opcode_01C5
dd offset @@opcode_01C7
dd offset @@opcode_01C8
dd offset @@opcode_01E3
dd offset @@opcode_01E4
dd offset @@opcode_01E5
dd offset @@opcode_01E7
dd offset @@opcode_01E8
dd offset @@opcode_01E9
dd offset @@opcode_01EA
dd offset @@opcode_01EB
dd offset @@opcode_01EC
dd offset @@opcode_01F0
dd offset @@opcode_01F3
dd offset @@opcode_default_04
@@opcode_xlat_table_04:
db 00h,01h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h
db 021h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,03h,03h,04h,04h,04h
db 04h,021h,05h,021h,06h,07h,08h,09h,021h,0Ah,021h,0Bh,0Ch,0Dh,021h,021h
db 0Eh,0Fh,010h,011h,012h,013h,021h,014h,015h,021h,021h,021h,021h,021h,021h,021h
db 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h
db 021h,021h,021h,016h,017h,018h,021h,019h,01Ah,01Bh,01Ch,01Dh,01Eh,021h,021h,021h
db 01Fh,021h,021h,020h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
