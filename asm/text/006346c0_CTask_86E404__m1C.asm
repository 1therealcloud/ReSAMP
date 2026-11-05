.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public CTask_86E404__m1C
public loc_6346e4
.text segment byte public use32 'CODE'
CTask_86E404__m1C:
push esi
mov esi, dword ptr [esp + 8]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_6346e4
push 01F4h
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_6346e4:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
