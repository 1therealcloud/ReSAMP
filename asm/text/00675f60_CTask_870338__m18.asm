.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public CTask_870338__m18
public loc_675f8e
public loc_675faf
.text segment byte public use32 'CODE'
CTask_870338__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_675faf
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_675f8e
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_675f8e:
mov eax, dword ptr [esp + 8]
mov eax, dword ptr [eax + 047Ch]
add eax, 0238h
mov byte ptr [eax + 0Ch], 1
mov byte ptr [eax + 0Dh], 0
mov byte ptr [eax + 0Eh], 0
mov al, 1
pop esi
ret 0Ch
loc_675faf:
mov byte ptr [esi + 02Ah], 1
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
