.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
public _ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb
public loc_609723
public loc_609729
public loc_609731
public loc_6097b4
public loc_6097c4
public loc_6097cf
public loc_6097d8
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23DoesPlayerWantNewWeaponE11eWeaponTypeb:
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0598h]
test eax, eax
jne short loc_609723
push eax
jmp short loc_609729
loc_609723:
cmp eax, 1
jne short loc_609731
push eax
loc_609729:
call near ptr _ZN4CPad6GetPadEi
add esp, 4
loc_609731:
mov ebx, dword ptr [esp + 014h]
push 1
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, dword ptr [eax + 014h]
mov eax, ebp
imul eax, eax, 01Ch
mov esi, dword ptr [eax + edi*1 + 05A0h]
add esp, 8
cmp esi, ebx
je near ptr loc_6097d8
test esi, esi
je short loc_6097d8
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_6097cf
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je short loc_6097b4
movsx ecx, byte ptr [edi + 0718h]
cmp ecx, ebp
jne short loc_6097b4
push esi
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 018h]
shr edx, 1
add esp, 8
test dl, 1
je short loc_6097b4
push esi
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push esi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
shr eax, 1
add esp, 8
test al, 1
je short loc_6097cf
loc_6097b4:
mov eax, dword ptr [edi + 0530h]
cmp eax, 010h
je short loc_6097c4
cmp eax, 016h
jne short loc_6097d8
loc_6097c4:
movsx ecx, byte ptr [edi + 0718h]
cmp ebp, ecx
jne short loc_6097d8
loc_6097cf:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 8
loc_6097d8:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
