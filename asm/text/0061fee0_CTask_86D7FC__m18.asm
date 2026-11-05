.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTask_86D7FC__m18
public loc_61ff06
public loc_61ff0c
public loc_61ff26
.text segment byte public use32 'CODE'
CTask_86D7FC__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_61ff0c
cmp eax, 2
je short loc_61ff0c
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_61ff06
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 01Ch], 0C0800000h
loc_61ff06:
xor al, al
pop esi
ret 0Ch
loc_61ff0c:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_61ff26
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_61ff26:
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
