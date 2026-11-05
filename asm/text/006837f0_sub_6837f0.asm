.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern g_ikChainMan:byte
public sub_6837f0
public loc_683818
public loc_68383b
.text segment byte public use32 'CODE'
sub_6837f0:
push esi
mov esi, dword ptr [esp + 8]
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_683818
push 0FAh
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_683818:
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_68383b
push 0FAh
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_68383b:
pop esi
ret 4
db 090h
.text ends
end
