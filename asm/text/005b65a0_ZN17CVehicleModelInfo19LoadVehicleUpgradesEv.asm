.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ComponentLinks__setLink:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc:near
extern _ZN17CVehicleModelInfo15AddWheelUpgradeEii:near
extern _ZN17CVehicleModelInfo16ms_upgradeWheelsE:byte
extern _ZN17CVehicleModelInfo17ms_linkedUpgradesE:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _strtok:near
extern aD:byte
extern aDataCarmods_da:byte
extern aEnd_0:byte
extern aLink:byte
extern aMods:byte
extern aR:byte
extern aStereo:byte
extern aWheel:byte
extern modelName:byte
extern sscanf:near
extern strncmp:near
extern unk_b4e474:byte
public _ZN17CVehicleModelInfo19LoadVehicleUpgradesEv
public loc_5b65f0
public loc_5b6629
public loc_5b664a
public loc_5b666f
public loc_5b6687
public loc_5b66e0
public loc_5b671e
public loc_5b6764
public loc_5b679f
public loc_5b67f7
public loc_5b6863
public loc_5b6879
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19LoadVehicleUpgradesEv:
sub esp, 018h
push ebx
push esi
push edi
push offset aR
xor edi, edi
push offset aDataCarmods_da
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 014h], 02C0920h
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
xor eax, eax
mov dword ptr ds:[_ZN17CVehicleModelInfo16ms_upgradeWheelsE], eax
push ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr ds:[unk_b4e474], eax
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 0Ch
cmp esi, edi
je near ptr loc_5b6879
push ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b65f0:
mov al, byte ptr [esi]
cmp al, 023h
je near ptr loc_5b6863
test al, al
je near ptr loc_5b6863
cmp dword ptr [esp + 018h], edi
jne short loc_5b666f
push 4
push esi
push offset aLink
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b6629
mov dword ptr [esp + 018h], 1
jmp near ptr loc_5b6863
loc_5b6629:
push 4
push esi
push offset aMods
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b664a
mov dword ptr [esp + 018h], 2
jmp near ptr loc_5b6863
loc_5b664a:
push 5
push esi
push offset aWheel
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne near ptr loc_5b6863
mov dword ptr [esp + 018h], 3
jmp near ptr loc_5b6863
loc_5b666f:
push 3
push esi
push offset aEnd_0
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b6687
mov dword ptr [esp + 018h], edi
loc_5b6687:
mov eax, dword ptr [esp + 018h]
dec eax
je near ptr loc_5b67f7
dec eax
je near ptr loc_5b671e
dec eax
jne near ptr loc_5b6863
lea ecx, [esp + 020h]
push ecx
push offset aD
push esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr sscanf
lea edx, [esp + 01Ch]
push edx
push esi
call near ptr _strtok
lea eax, [esp + 024h]
push eax
push edi
call near ptr _strtok
mov esi, eax
add esp, 01Ch
cmp esi, edi
je near ptr loc_5b6863
jmp short loc_5b66e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b66e0:
lea ecx, [esp + 014h]
push ecx
push esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
push esi
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 020h]
push edx
push eax
call near ptr _ZN17CVehicleModelInfo15AddWheelUpgradeEii
lea ecx, [esp + 018h]
push ecx
push edi
call near ptr _strtok
mov esi, eax
add esp, 010h
cmp esi, edi
jne short loc_5b66e0
jmp near ptr loc_5b6863
loc_5b671e:
lea edx, [esp + 010h]
push edx
push esi
call near ptr _strtok
add esp, 8
cmp eax, edi
je near ptr loc_5b6863
lea ecx, [esp + 014h]
push ecx
push eax
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
lea edx, [esp + 018h]
push edx
push 0
mov ebp, eax
call near ptr _strtok
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5b679f
lea ebx, [ebp + 02D6h]
loc_5b6764:
lea eax, [esp + 014h]
push eax
push esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
push esi
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
mov cx, word ptr [esp + 014h]
lea edx, [esp + 010h]
push edx
mov word ptr [ebx], cx
push 0
inc edi
add ebx, 2
call near ptr _strtok
mov esi, eax
add esp, 8
test esi, esi
jne short loc_5b6764
mov ebx, dword ptr [esp + 024h]
loc_5b679f:
lea eax, [esp + 014h]
push eax
push offset modelName
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
push offset modelName
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
mov cx, word ptr [esp + 014h]
lea edx, [esp + 014h]
push edx
push offset aStereo
mov word ptr [ebp + edi*2 + 02D6h], cx
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
push offset aStereo
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
mov ax, word ptr [esp + 014h]
mov word ptr [ebp + edi*2 + 02D8h], ax
jmp short loc_5b6863
loc_5b67f7:
lea ecx, [esp + 010h]
or eax, 0FFFFFFFFh
push ecx
push esi
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], eax
call near ptr _strtok
mov esi, eax
add esp, 8
cmp esi, edi
je short loc_5b6863
lea edx, [esp + 01Ch]
push edx
push esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
push esi
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
lea eax, [esp + 010h]
push eax
push edi
call near ptr _strtok
lea ecx, [esp + 01Ch]
mov esi, eax
push ecx
push esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 010h
push esi
mov ecx, eax
call near ptr _ZN16CAtomicModelInfo24SetupVehicleUpgradeFlagsEPKc
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
mov ecx, offset _ZN17CVehicleModelInfo17ms_linkedUpgradesE
call near ptr ComponentLinks__setLink
loc_5b6863:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
xor edi, edi
add esp, 4
cmp esi, edi
jne near ptr loc_5b65f0
pop ebp
loc_5b6879:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
