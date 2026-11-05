.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public CTaskComplexAvoidEntity__m20
public loc_66ad9a
public loc_66ad9b
.text segment byte public use32 'CODE'
CTaskComplexAvoidEntity__m20:
test byte ptr [ecx + 050h], 1
je short loc_66ad9b
push esi
mov esi, dword ptr [esp + 8]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66ad9a
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66ad9a:
pop esi
loc_66ad9b:
xor eax, eax
ret 4
.text ends
end
