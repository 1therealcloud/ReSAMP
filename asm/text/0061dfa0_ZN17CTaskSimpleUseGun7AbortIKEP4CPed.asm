.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
public loc_61dfd2
public loc_61dff5
public loc_61dff9
public loc_61e01f
public loc_61e023
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun7AbortIKEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov al, byte ptr [edi + 039h]
test al, al
je short loc_61dff9
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_61dfd2
push 0FAh
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_61dfd2:
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_61dff5
push 0FAh
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_61dff5:
mov byte ptr [edi + 039h], 0
loc_61dff9:
mov al, byte ptr [edi + 03Ah]
test al, al
je short loc_61e023
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_61e01f
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_61e01f:
mov byte ptr [edi + 03Ah], 0
loc_61e023:
mov eax, dword ptr [esi + 0528h]
and eax, 0FFFFFFEFh
pop edi
mov dword ptr [esi + 0528h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
