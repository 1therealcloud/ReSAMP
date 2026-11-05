.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public sub_600fb0
public loc_600fe3
.text segment byte public use32 'CODE'
sub_600fb0:
push esi
lea esi, [ecx + 4]
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_600fe3
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FAh
jne short loc_600fe3
push 0
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
pop esi
ret
loc_600fe3:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
