.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed18RemoveGogglesModelEv:near
extern _ZN7CWeapon8ShutdownEv:near
public CPed__ClearWeapon
public loc_5e62fe
public loc_5e630f
public loc_5e6316
public loc_5e6317
.text segment byte public use32 'CODE'
CPed__ClearWeapon:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 1
push edi
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
cmp eax, -1
je short loc_5e6317
mov ecx, eax
imul ecx, ecx, 01Ch
push ebx
lea ebx, [ecx + esi*1 + 05A0h]
cmp dword ptr [ebx], edi
jne short loc_5e6316
movsx edx, byte ptr [esi + 0718h]
cmp edx, eax
jne short loc_5e62fe
push 1
push 0
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_5e62fe:
mov ecx, ebx
call near ptr _ZN7CWeapon8ShutdownEv
cmp edi, 02Ch
je short loc_5e630f
cmp edi, 02Dh
jne short loc_5e6316
loc_5e630f:
mov ecx, esi
call near ptr _ZN4CPed18RemoveGogglesModelEv
loc_5e6316:
pop ebx
loc_5e6317:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
