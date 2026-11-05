.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern g_ikChainMan:byte
public dummy_661290
public loc_6612b8
.text segment byte public use32 'CODE'
dummy_661290:
push esi
mov esi, dword ptr [esp + 8]
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_6612b8
push 01F4h
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_6612b8:
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
