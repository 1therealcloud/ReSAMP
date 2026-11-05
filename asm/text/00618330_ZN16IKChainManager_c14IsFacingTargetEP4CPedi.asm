.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern dummy_633C70:near
extern sub_617e60:near
public _ZN16IKChainManager_c14IsFacingTargetEP4CPedi
public loc_618369
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c14IsFacingTargetEP4CPedi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_618369
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_618369
mov ecx, eax
call near ptr dummy_633C70
mov ecx, eax
call near ptr sub_617e60
ret 8
loc_618369:
xor al, al
ret 8
db 090h,090h
.text ends
end
