.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _ZN16IKChainManager_c13IsArmPointingEiP4CPed
public loc_6182cd
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c13IsArmPointingEiP4CPed:
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_6182cd
xor al, al
ret 8
loc_6182cd:
mov ecx, dword ptr [esp + 4]
inc ecx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
setne al
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
