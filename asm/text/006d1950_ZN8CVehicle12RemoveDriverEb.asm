.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed9GrantAmmoE11eWeaponTypej:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_8e66d4:byte
extern unk_8e6814:byte
public _ZN8CVehicle12RemoveDriverEb
public loc_6d197a
public loc_6d1981
public loc_6d19ed
public loc_6d19f6
public loc_6d19fd
public loc_6d1a04
public loc_6d1a29
public loc_6d1a2e
public loc_6d1a36
public loc_6d1a42
.text segment byte public use32 'CODE'
_ZN8CVehicle12RemoveDriverEb:
push ebx
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 036h]
and al, 7
or al, 020h
mov byte ptr [edi + 036h], al
mov al, byte ptr [esp + 010h]
test al, al
jne short loc_6d1981
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je short loc_6d197a
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6d1981
loc_6d197a:
and byte ptr [edi + 0428h], 0EFh
loc_6d1981:
mov ebx, dword ptr [edi + 0460h]
lea esi, [edi + 0460h]
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebx, eax
jne near ptr loc_6d1a36
movsx eax, word ptr [edi + 022h]
cmp eax, 01C9h
je short loc_6d1a04
cmp eax, 0253h
jbe near ptr loc_6d1a36
cmp eax, 0257h
ja short loc_6d1a36
cmp byte ptr ds:[unk_8e6814], 1
jne short loc_6d1a36
mov al, byte ptr [edi + 0428h]
test al, al
jns short loc_6d19fd
push 1
push 019h
mov ecx, ebx
call near ptr _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb
test al, al
mov ecx, dword ptr [esi]
je short loc_6d19ed
push 1
push 5
push 019h
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
jmp short loc_6d19f6
loc_6d19ed:
push 5
push 019h
call near ptr _ZN4CPed9GrantAmmoE11eWeaponTypej
loc_6d19f6:
and byte ptr [edi + 0428h], 07Fh
loc_6d19fd:
push 015Dh
jmp short loc_6d1a2e
loc_6d1a04:
cmp byte ptr ds:[unk_8e66d4], 1
jne short loc_6d1a36
push 1
push 2
mov ecx, ebx
call near ptr _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb
test al, al
je short loc_6d1a29
mov ecx, dword ptr [esi]
push 1
push 1
push 2
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_6d1a29:
push 014Dh
loc_6d1a2e:
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_6d1a36:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6d1a42
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6d1a42:
pop edi
mov dword ptr [esi], 0
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
