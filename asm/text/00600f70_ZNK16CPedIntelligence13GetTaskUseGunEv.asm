.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _ZNK16CPedIntelligence13GetTaskUseGunEv
public loc_600fa3
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence13GetTaskUseGunEv:
push esi
lea esi, [ecx + 4]
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_600fa3
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F9h
jne short loc_600fa3
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
pop esi
ret
loc_600fa3:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
