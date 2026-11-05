.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern g_ikChainMan:byte
public CTaskSimpleSitIdle__m18
public loc_63120e
public loc_631231
public loc_631237
.text segment byte public use32 'CODE'
CTaskSimpleSitIdle__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_631237
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_63120e
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 010h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_63120e:
mov esi, dword ptr [esp + 8]
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_631231
push 02EEh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_631231:
mov al, 1
pop esi
ret 0Ch
loc_631237:
or eax, 0FFFFFFFFh
mov dword ptr [esi + 0Ch], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 01Ch], 1
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
