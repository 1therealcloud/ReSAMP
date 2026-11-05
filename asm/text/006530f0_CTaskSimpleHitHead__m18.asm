.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleHitHead__m18
public loc_65310f
public loc_653115
public loc_653139
.text segment byte public use32 'CODE'
CTaskSimpleHitHead__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_653115
cmp eax, 2
je short loc_653115
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_65310f
mov dword ptr [esi + 01Ch], 0C0800000h
loc_65310f:
xor al, al
pop esi
ret 0Ch
loc_653115:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_653139
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_653139:
mov byte ptr [esi + 8], 1
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
