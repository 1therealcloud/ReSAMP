.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleStandUp__m18
public loc_6313b6
public loc_6313d5
public loc_6313db
public loc_6313f0
.text segment byte public use32 'CODE'
CTaskSimpleStandUp__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push esi
mov esi, ecx
jne short loc_6313b6
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6313d5
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
mov al, 1
pop esi
ret 0Ch
loc_6313b6:
cmp eax, 1
jne short loc_6313db
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_6313d5
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_6313d5:
mov al, 1
pop esi
ret 0Ch
loc_6313db:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6313f0
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [eax + 01Ch], 0C0800000h
loc_6313f0:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
