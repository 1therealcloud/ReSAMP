.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17RemoveWeaponAnimsEif:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN7CDarkel10WeaponTypeE:byte
extern _ZN7CDarkel21AmmoInterruptedWeaponE:byte
extern _ZN7CDarkel21InterruptedWeaponTypeE:byte
extern _ZN7CDarkel29InterruptedWeaponTypeSelectedE:byte
public _ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv
public loc_43d7b6
public loc_43d7bf
public loc_43d7e2
public loc_43d8ad
public loc_43d8f3
public loc_43d979
public loc_43d99d
public loc_43d9db
.text segment byte public use32 'CODE'
_ZN7CDarkel33DealWithWeaponChangeAtEndOfFrenzyEv:
push ebx
push edi
mov edi, dword ptr ds:[_ZN7CDarkel10WeaponTypeE]
xor ebx, ebx
cmp edi, 034h
jne short loc_43d7b6
mov edi, 01Ch
jmp short loc_43d7bf
loc_43d7b6:
cmp edi, 02Fh
jge near ptr loc_43d8f3
loc_43d7bf:
mov eax, dword ptr ds:[_ZN7CDarkel21InterruptedWeaponTypeE]
cmp eax, ebx
je short loc_43d7e2
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 8
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_43d7e2:
push esi
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movzx esi, byte ptr [eax + 014h]
add esp, 8
imul esi, esi, 01Ch
push 1
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + esi*1 + 05A0h]
add esp, 4
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed17RemoveWeaponModelEi
push -1
call near ptr _Z13FindPlayerPedi
push -1
mov dword ptr [eax + esi*1 + 05A0h], ebx
call near ptr _Z13FindPlayerPedi
push -1
mov dword ptr [eax + esi*1 + 05ACh], ebx
call near ptr _Z13FindPlayerPedi
push -1
mov dword ptr [eax + esi*1 + 05A8h], ebx
call near ptr _Z13FindPlayerPedi
add esp, 010h
push 0C47A0000h
push edi
push -1
mov dword ptr [eax + esi*1 + 05A4h], ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed17RemoveWeaponAnimsEif
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 0Ch]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 8
cmp word ptr [eax + 8], bx
jle short loc_43d8ad
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 8
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_43d8ad:
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr ds:[_ZN7CDarkel29InterruptedWeaponTypeSelectedE]
mov esi, dword ptr [eax + 0480h]
push 1
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov al, byte ptr [eax + 014h]
add esp, 0Ch
mov byte ptr [esi + 020h], al
mov ecx, dword ptr ds:[_ZN7CDarkel21AmmoInterruptedWeaponE]
mov edx, dword ptr ds:[_ZN7CDarkel21InterruptedWeaponTypeE]
push 1
push ecx
push edx
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
pop esi
loc_43d8f3:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_43d9db
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 0Ch
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed17RemoveWeaponModelEi
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0610h]
add esp, 4
cmp ecx, ebx
push -1
jne short loc_43d979
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
push -1
mov byte ptr [edx + 020h], bl
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
movsx eax, byte ptr [eax + 020h]
add esp, 8
push eax
jmp short loc_43d99d
loc_43d979:
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
push -1
mov byte ptr [ecx + 020h], 4
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
movsx edx, byte ptr [eax + 020h]
add esp, 8
push edx
loc_43d99d:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, eax
add esp, 4
call near ptr _ZN4CPed16SetCurrentWeaponEi
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
add esp, 4
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
loc_43d9db:
pop edi
pop ebx
ret
db 090h,090h
.text ends
end
