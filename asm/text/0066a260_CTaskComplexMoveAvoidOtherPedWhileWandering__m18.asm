.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern g_ikChainMan:byte
public CTaskComplexMoveAvoidOtherPedWhileWandering__m18
public loc_66a2a4
public loc_66a2b2
.text segment byte public use32 'CODE'
CTaskComplexMoveAvoidOtherPedWhileWandering__m18:
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push edi
push edx
mov edx, dword ptr [esp + 014h]
mov edi, ecx
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push edx
push esi
call dword ptr [eax + 018h]
test al, al
je short loc_66a2b2
test byte ptr [edi + 05Ch], 1
je short loc_66a2a4
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_66a2a4
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_66a2a4:
and dword ptr [esi + 0478h], 0FFFFFFBFh
pop edi
mov al, 1
pop esi
ret 0Ch
loc_66a2b2:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
