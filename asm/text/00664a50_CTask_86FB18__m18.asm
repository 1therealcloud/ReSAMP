.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern g_ikChainMan:byte
public CTask_86FB18__m18
public loc_664a78
.text segment byte public use32 'CODE'
CTask_86FB18__m18:
push esi
mov esi, dword ptr [esp + 8]
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_664a78
push 01F4h
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_664a78:
mov al, 1
pop esi
ret 0Ch
db 090h,090h
.text ends
end
