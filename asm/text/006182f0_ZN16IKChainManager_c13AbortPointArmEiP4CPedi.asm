.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern dummy_633C40:near
public _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
public loc_618321
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c13AbortPointArmEiP4CPedi:
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [esp + 4]
inc ecx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_618321
mov edx, dword ptr [esp + 0Ch]
push edx
mov ecx, eax
call near ptr dummy_633C40
loc_618321:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
