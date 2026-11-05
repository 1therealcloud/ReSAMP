.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern dummy_633C40:near
public _ZN16IKChainManager_c11AbortLookAtEP4CPedi
public loc_6182ad
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c11AbortLookAtEP4CPedi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
push 0
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_6182ad
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, eax
call near ptr dummy_633C40
loc_6182ad:
ret 8
.text ends
end
