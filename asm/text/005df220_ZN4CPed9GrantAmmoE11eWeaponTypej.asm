.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
public _ZN4CPed9GrantAmmoE11eWeaponTypej
public loc_5df260
public loc_5df27d
.text segment byte public use32 'CODE'
_ZN4CPed9GrantAmmoE11eWeaponTypej:
mov eax, dword ptr [esp + 4]
push esi
push 1
push eax
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
cmp eax, -1
je short loc_5df27d
mov ecx, dword ptr [esp + 0Ch]
imul eax, eax, 01Ch
add eax, esi
mov esi, dword ptr [eax + 05ACh]
add esi, ecx
mov ecx, esi
cmp ecx, 01869Fh
mov dword ptr [eax + 05ACh], esi
jl short loc_5df260
mov ecx, 01869Fh
loc_5df260:
cmp dword ptr [eax + 05A4h], 3
mov dword ptr [eax + 05ACh], ecx
jne short loc_5df27d
test ecx, ecx
jle short loc_5df27d
mov dword ptr [eax + 05A4h], 0
loc_5df27d:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
