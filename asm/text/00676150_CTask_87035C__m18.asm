.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public CTask_87035C__m18
public loc_67617e
public loc_676184
.text segment byte public use32 'CODE'
CTask_87035C__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_676184
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_67617e
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_67617e:
mov al, 1
pop esi
ret 0Ch
loc_676184:
mov byte ptr [esi + 036h], 1
xor al, al
pop esi
ret 0Ch
db 090h,090h
.text ends
end
