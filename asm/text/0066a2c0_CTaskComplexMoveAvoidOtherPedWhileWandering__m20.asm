.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public CTaskComplexMoveAvoidOtherPedWhileWandering__m20
public loc_66a2e2
public loc_66a30b
.text segment byte public use32 'CODE'
CTaskComplexMoveAvoidOtherPedWhileWandering__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne short loc_66a2e2
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop esi
ret 4
loc_66a2e2:
test byte ptr [esi + 05Ch], 1
mov esi, dword ptr [esp + 8]
je short loc_66a30b
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66a30b
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66a30b:
and dword ptr [esi + 0478h], 0FFFFFFBFh
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
