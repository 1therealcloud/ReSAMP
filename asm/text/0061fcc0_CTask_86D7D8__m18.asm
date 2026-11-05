.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTask_86D7D8__m18
public loc_61fce6
public loc_61fcec
public loc_61fd06
.text segment byte public use32 'CODE'
CTask_86D7D8__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_61fcec
cmp eax, 2
je short loc_61fcec
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_61fce6
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [eax + 01Ch], 0C0800000h
loc_61fce6:
xor al, al
pop esi
ret 0Ch
loc_61fcec:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_61fd06
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_61fd06:
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
