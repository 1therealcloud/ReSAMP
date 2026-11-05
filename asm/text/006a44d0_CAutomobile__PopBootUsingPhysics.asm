.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
public CAutomobile__PopBootUsingPhysics
public loc_6a44fa
public loc_6a4505
.text segment byte public use32 'CODE'
CAutomobile__PopBootUsingPhysics:
push esi
push edi
mov edi, ecx
lea esi, [edi + 05A0h]
push 1
mov ecx, esi
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
sub eax, 0
je short loc_6a44fa
sub eax, 2
je short loc_6a4505
mov dword ptr [edi + 05E4h], 0C0000000h
pop edi
pop esi
ret
loc_6a44fa:
push 1
push 1
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6a4505:
push 3
push 1
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [edi + 05E4h], 0C0000000h
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
