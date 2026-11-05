.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
public _ZN4CPed16SetCurrentWeaponEi
public loc_5e6228
public loc_5e623b
public loc_5e6270
.text segment byte public use32 'CODE'
_ZN4CPed16SetCurrentWeaponEi:
push ebx
mov ebx, dword ptr [esp + 8]
cmp ebx, -1
push esi
mov esi, ecx
je short loc_5e6270
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
test eax, eax
je short loc_5e6228
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
loc_5e6228:
mov eax, dword ptr [esi + 0480h]
test eax, eax
mov byte ptr [esi + 0718h], bl
je short loc_5e623b
mov byte ptr [eax + 020h], bl
loc_5e623b:
imul ebx, ebx, 01Ch
mov eax, dword ptr [ebx + esi*1 + 05A0h]
test eax, eax
je short loc_5e6270
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov eax, dword ptr [edx + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
loc_5e6270:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
