.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleShakeFist__m18
public loc_690c2f
public loc_690c35
public loc_690c59
.text segment byte public use32 'CODE'
CTaskSimpleShakeFist__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_690c35
cmp eax, 2
je short loc_690c35
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_690c2f
mov dword ptr [esi + 01Ch], 0C0800000h
loc_690c2f:
xor al, al
pop esi
ret 0Ch
loc_690c35:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_690c59
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_690c59:
mov al, 1
pop esi
ret 0Ch
db 090h
.text ends
end
