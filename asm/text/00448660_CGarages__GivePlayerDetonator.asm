.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
public CGarages__GivePlayerDetonator
public loc_4486b3
.text segment byte public use32 'CODE'
CGarages__GivePlayerDetonator:
push ebx
push esi
push -1
call near ptr _Z13FindPlayerPedi
push 1
push 028h
mov esi, eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebx, dword ptr [eax + 014h]
add esp, 0Ch
push 1
push 1
push 028h
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov eax, ebx
imul eax, eax, 01Ch
mov dword ptr [esi + eax*1 + 05A4h], 0
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 020h], bl
cmp dword ptr [esi + 070Ch], 037h
je short loc_4486b3
mov dword ptr [esi + 070Ch], 028h
loc_4486b3:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
