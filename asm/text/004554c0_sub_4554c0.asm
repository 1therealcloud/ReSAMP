.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
public sub_4554c0
public loc_4554f5
.text segment byte public use32 'CODE'
sub_4554c0:
mov eax, dword ptr [esp + 4]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 018h]
shr ecx, 1
add esp, 8
test cl, 1
jne short loc_4554f5
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 047Ch]
add esp, 4
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je short loc_4554f5
xor al, al
ret
loc_4554f5:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
