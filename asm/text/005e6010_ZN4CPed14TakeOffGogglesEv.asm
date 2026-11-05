.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed18RemoveGogglesModelEv:near
public _ZN4CPed14TakeOffGogglesEv
public loc_5e603d
public loc_5e6074
public loc_5e6075
.text segment byte public use32 'CODE'
_ZN4CPed14TakeOffGogglesEv:
push esi
push edi
push 1
push 02Dh
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
imul eax, eax, 01Ch
lea edi, [eax + esi*1 + 05A0h]
add esp, 8
test edi, edi
je short loc_5e6075
mov eax, dword ptr [edi]
cmp eax, 02Dh
je short loc_5e603d
cmp eax, 02Ch
jne short loc_5e6075
loc_5e603d:
push ebx
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebx, dword ptr [eax + 0Ch]
add esp, 8
mov ecx, esi
call near ptr _ZN4CPed18RemoveGogglesModelEv
mov byte ptr [edi + 015h], 0
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
lea edx, [ecx + esi*1 + 05A0h]
cmp edi, edx
jne short loc_5e6074
push ebx
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
loc_5e6074:
pop ebx
loc_5e6075:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
