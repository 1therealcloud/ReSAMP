.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _ZN16IKChainManager_c9IsLookingEP4CPed
public loc_6181bd
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c9IsLookingEP4CPed:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_6181bd
xor al, al
ret 4
loc_6181bd:
push 0
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
setne al
ret 4
db 090h,090h
.text ends
end
