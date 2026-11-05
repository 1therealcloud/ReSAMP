.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern CEventLeaderEnteredCarAsDriver__ctor:near
extern _Z13FindPlayerPedi:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPlayerPed15ClearAdrenalineEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle:near
extern _ZN23CEventCopCarBeingStolenD2Ev:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi:near
extern _ZN5CTasknwEj:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CEventnwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CVehicle19ClearGettingInFlagsEh:near
extern _ZN8CVehicle9SetDriverEP4CPed:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern _eh_handler_64b950:near
extern dummy_64F6E0:near
extern nullsub_42:near
extern sub_64f720:near
public _ZN30CTaskSimpleCarSetPedInAsDriver10ProcessPedEP4CPed
public loc_64b984
public loc_64ba7b
public loc_64ba9d
public loc_64baa0
public loc_64bac0
public loc_64bac9
public loc_64bb18
public loc_64bb1a
public loc_64bb50
public loc_64bb53
public loc_64bb8d
public loc_64bbc2
public loc_64bbf4
public loc_64bc0a
public loc_64bc0d
public loc_64bc32
public loc_64bc45
public loc_64bc5c
public loc_64bc65
public loc_64bc68
public loc_64bc7a
public loc_64bc8a
public loc_64bcc8
public loc_64bcd3
public loc_64bd0d
public loc_64bd36
public loc_64bd38
public loc_64bda0
.text segment byte public use32 'CODE'
_ZN30CTaskSimpleCarSetPedInAsDriver10ProcessPedEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_64b950
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 04Ch]
lea ebx, [edi + 058Ch]
mov esi, ecx
mov ecx, dword ptr [ebx]
test ecx, ecx
je short loc_64b984
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_64b984:
mov ecx, dword ptr [esi + 010h]
push ebx
mov dword ptr [ebx], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 0460h]
cmp eax, edi
je near ptr loc_64ba7b
test eax, eax
je near ptr loc_64ba7b
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_64ba7b
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0338h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_64ba7b
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 02C1h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_64ba7b
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + 0460h]
mov eax, dword ptr [eax + 047Ch]
push 033Ah
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_64ba7b
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0460h]
push 1
push ecx
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esi + 010h]
add esp, 8
push eax
push edx
lea ecx, [esp + 01Ch]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov eax, dword ptr [esi + 010h]
mov byte ptr [esp + 021h], 1
mov ecx, dword ptr [eax + 0460h]
push ecx
lea ecx, [esp + 014h]
mov dword ptr [esp + 048h], 0
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
lea ecx, [esp + 010h]
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
loc_64ba7b:
mov edx, dword ptr [edi + 0558h]
mov dword ptr [edi + 055Ch], edx
mov al, byte ptr [esi + 018h]
test al, al
je short loc_64bac9
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_64ba9d
lea eax, [ecx + 030h]
jmp short loc_64baa0
loc_64ba9d:
add eax, 4
loc_64baa0:
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_64bac0
fstp dword ptr [eax + 030h]
mov eax, dword ptr [edi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_64bac9
loc_64bac0:
fstp dword ptr [edi + 4]
fstp dword ptr [edi + 8]
fstp dword ptr [edi + 0Ch]
loc_64bac9:
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebp, eax
add esp, 4
test ebp, ebp
mov ebx, 2
je short loc_64bb50
push edi
lea ecx, [ebp + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_64bb50
mov eax, dword ptr [ebp + 034h]
test eax, eax
jne short loc_64bb50
push 018h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 1
je short loc_64bb18
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr CEventLeaderEnteredCarAsDriver__ctor
jmp short loc_64bb1a
loc_64bb18:
xor eax, eax
loc_64bb1a:
push eax
push edi
lea ecx, [esp + 018h]
mov dword ptr [esp + 04Ch], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea eax, [esp + 010h]
push eax
lea ecx, [ebp + 030h]
mov dword ptr [esp + 048h], ebx
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
or ebp, 0FFFFFFFFh
lea ecx, [esp + 010h]
mov dword ptr [esp + 044h], ebp
call near ptr _ZN16CEventGroupEventD2Ev
jmp short loc_64bb53
loc_64bb50:
or ebp, 0FFFFFFFFh
loc_64bb53:
mov ecx, dword ptr [esi + 010h]
push edi
call near ptr _ZN8CVehicle9SetDriverEP4CPed
mov edx, dword ptr [edi + 046Ch]
or edx, 0100h
mov ecx, edi
mov dword ptr [edi + 046Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64bb8d
mov eax, dword ptr [edi + 0480h]
mov ecx, edi
mov byte ptr [eax + 08Dh], 1
call near ptr _ZN10CPlayerPed15ClearAdrenalineEv
loc_64bb8d:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64bbc2
mov ecx, dword ptr [esi + 010h]
mov al, byte ptr [ecx + 042Ah]
db 084h,0C3h ; test bl, al
jne short loc_64bbc2
or al, bl
push ebp
mov byte ptr [ecx + 042Ah], al
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + 010h]
push eax
push ecx
push 6
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 010h
loc_64bbc2:
mov ecx, edi
call near ptr nullsub_42
push 0
mov ecx, edi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 05Ch]
and dword ptr [edi + 01Ch], 0FFFFFFFEh
mov eax, dword ptr [esi + 010h]
db 066h,081h,0B8h,05Ch,04h,00h,00h,0FFh,0FFh ; cmp word ptr [eax + 0x45c], 0xffff
jne short loc_64bbf4
mov word ptr [eax + 045Ch], 03A98h
loc_64bbf4:
mov eax, dword ptr [esi + 010h]
test byte ptr [eax + 042Dh], bl
mov cl, byte ptr [eax + 0428h]
jne short loc_64bc0a
or cl, 010h
jmp short loc_64bc0d
loc_64bc0a:
and cl, 0EFh
loc_64bc0d:
mov byte ptr [eax + 0428h], cl
push 032h
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov eax, dword ptr [esi + 010h]
je short loc_64bc32
mov cl, byte ptr [eax + 036h]
and cl, 7
jmp short loc_64bc65
loc_64bc32:
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 010h
jne short loc_64bc45
cmp byte ptr [edi + 0484h], bl
jne short loc_64bc68
loc_64bc45:
cmp dword ptr [eax + 0594h], 6
jne short loc_64bc5c
mov dl, byte ptr [eax + 036h]
and dl, 7
or dl, 038h
mov byte ptr [eax + 036h], dl
jmp short loc_64bc68
loc_64bc5c:
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
loc_64bc65:
mov byte ptr [eax + 036h], cl
loc_64bc68:
xor eax, eax
mov al, byte ptr [esi + 019h]
test al, al
je short loc_64bc7a
mov ecx, dword ptr [esi + 010h]
push eax
call near ptr _ZN8CVehicle19ClearGettingInFlagsEh
loc_64bc7a:
mov cl, byte ptr [esi + 01Ah]
test cl, cl
je short loc_64bc8a
mov eax, dword ptr [esi + 010h]
sub byte ptr [eax + 0485h], cl
loc_64bc8a:
push edi
call near ptr dummy_64F6E0
mov edx, dword ptr [esi + 010h]
push 1
push edi
push edx
call near ptr sub_64f720
add esp, 010h
push 0
mov ecx, edi
call near ptr _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi
mov eax, dword ptr [esi + 010h]
test byte ptr [eax + 0429h], bl
je short loc_64bcc8
cmp word ptr [eax + 022h], 01AFh
je short loc_64bcc8
mov eax, dword ptr [edi + 046Ch]
and eax, 0FFFFDFFFh
jmp short loc_64bcd3
loc_64bcc8:
mov eax, dword ptr [edi + 046Ch]
or eax, 02000h
loc_64bcd3:
mov dword ptr [edi + 046Ch], eax
mov al, byte ptr [esi + 018h]
test al, al
push 060h
jne short loc_64bd0d
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 3
je short loc_64bd36
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push 0
push ecx
push edx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_64bd38
loc_64bd0d:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 4
je short loc_64bd36
mov ecx, dword ptr [esi + 010h]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_64bd38
loc_64bd36:
xor eax, eax
loc_64bd38:
mov ecx, dword ptr [edi + 047Ch]
push 0
push 4
add ecx, 4
push eax
mov dword ptr [esp + 050h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64bda0
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_64bda0
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_64bda0
mov edx, dword ptr [esi + 010h]
push edx
push edi
lea ecx, [esp + 030h]
call near ptr _ZN23CEventCopCarBeingStolenC2EP4CPedP8CVehicle
lea eax, [esp + 028h]
push 0
push eax
mov dword ptr [esp + 04Ch], 5
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov dword ptr [esp + 044h], ebp
call near ptr _ZN23CEventCopCarBeingStolenD2Ev
loc_64bda0:
mov ecx, dword ptr [esp + 03Ch]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 038h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
