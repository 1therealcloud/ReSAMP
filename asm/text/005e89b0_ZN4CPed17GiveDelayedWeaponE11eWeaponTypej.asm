.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
extern sub_5e0360:near
extern sub_5e8910:near
public _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
public loc_5e89e9
public loc_5e8a0d
.text segment byte public use32 'CODE'
_ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e89e9
cmp eax, 1
je short loc_5e89e9
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
je short loc_5e89e9
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_5e89e9
cmp byte ptr [eax + 018h], 6
jne short loc_5e89e9
push 1
mov ecx, esi
call near ptr sub_5e0360
loc_5e89e9:
cmp dword ptr [esi + 0710h], 037h
jne short loc_5e8a0d
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0714h], ecx
mov ecx, esi
mov dword ptr [esi + 0710h], eax
call near ptr sub_5e8910
loc_5e8a0d:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
