.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public CTask_86FAF4__m18
public loc_66113e
public loc_661155
.text segment byte public use32 'CODE'
CTask_86FAF4__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_661155
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_66113e
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_66113e:
mov ecx, dword ptr [esp + 8]
mov al, 1
mov byte ptr [esi + 02Ah], al
mov dword ptr [ecx + 0128h], 0
pop esi
ret 0Ch
loc_661155:
mov byte ptr [esi + 029h], 1
xor al, al
pop esi
ret 0Ch
db 090h
.text ends
end
