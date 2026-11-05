.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern g_ikChainMan:byte
public CTask_870314__m18
public loc_675d8e
public loc_675db3
public loc_675db9
.text segment byte public use32 'CODE'
CTask_870314__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_675db9
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_675d8e
push 0FAh
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_675d8e:
mov eax, dword ptr [esi + 014h]
test eax, eax
pop edi
je short loc_675db3
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_675db3:
mov al, 1
pop esi
ret 0Ch
loc_675db9:
mov byte ptr [esi + 02Ah], 1
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
