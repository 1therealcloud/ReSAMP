.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
public _ZN4CPed7SetAmmoE11eWeaponTypej
public loc_5df2c6
public loc_5df2d8
public loc_5df2f5
.text segment byte public use32 'CODE'
_ZN4CPed7SetAmmoE11eWeaponTypej:
mov eax, dword ptr [esp + 4]
push esi
push 1
push eax
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
cmp eax, -1
je short loc_5df2f5
mov ecx, dword ptr [esp + 0Ch]
imul eax, eax, 01Ch
add eax, esi
cmp ecx, 01869Fh
mov dword ptr [eax + 05ACh], ecx
jl short loc_5df2c6
mov ecx, 01869Fh
loc_5df2c6:
mov edx, dword ptr [eax + 05A8h]
cmp ecx, edx
mov dword ptr [eax + 05ACh], ecx
jge short loc_5df2d8
mov edx, ecx
loc_5df2d8:
mov dword ptr [eax + 05A8h], edx
cmp dword ptr [eax + 05A4h], 3
jne short loc_5df2f5
test ecx, ecx
jle short loc_5df2f5
mov dword ptr [eax + 05A4h], 0
loc_5df2f5:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
