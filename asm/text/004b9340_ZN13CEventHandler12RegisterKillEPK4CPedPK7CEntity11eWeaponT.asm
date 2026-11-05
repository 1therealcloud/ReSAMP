.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPedGroups20RegisterKillByPlayerEv:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi:near
extern _ZN7CDarkel23RegisterKillNotByPlayerEPK4CPed11eWeaponType:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858c80:byte
extern unk_b7ced8:byte
extern unk_b7cee0:byte
public _ZN13CEventHandler12RegisterKillEPK4CPedPK7CEntity11eWeaponTypeb
public loc_4b93b9
public loc_4b93e6
public loc_4b93f5
.text segment byte public use32 'CODE'
_ZN13CEventHandler12RegisterKillEPK4CPedPK7CEntity11eWeaponTypeb:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
je near ptr loc_4b93f5
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je near ptr loc_4b93e6
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_4b93b9
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b93b9
cmp esi, edi
je short loc_4b93b9
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr [esp + 018h]
imul eax, eax, 0190h
add dword ptr [eax + unk_b7ced8], 0Ah
fld dword ptr [eax + unk_b7cee0]
fadd dword ptr ds:[unk_858c80]
fstp dword ptr [eax + unk_b7cee0]
mov ecx, dword ptr [esi + 0598h]
mov eax, dword ptr [esp + 014h]
push ecx
push edx
push eax
push edi
call near ptr _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
add esp, 010h
pop esi
pop edi
jmp near ptr _ZN10CPedGroups20RegisterKillByPlayerEv
loc_4b93b9:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_4b93e6
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp esi, eax
jne short loc_4b93e6
push 03F800000h
push 079h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
pop esi
pop edi
ret
loc_4b93e6:
mov edx, dword ptr [esp + 014h]
push edx
push edi
call near ptr _ZN7CDarkel23RegisterKillNotByPlayerEPK4CPed11eWeaponType
add esp, 8
pop esi
loc_4b93f5:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
