.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public dummy_66A230
public loc_66a25a
public loc_66a25b
.text segment byte public use32 'CODE'
dummy_66A230:
test byte ptr [ecx + 05Ch], 1
je short loc_66a25b
push esi
mov esi, dword ptr [esp + 8]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66a25a
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66a25a:
pop esi
loc_66a25b:
ret 4
db 090h,090h
.text ends
end
