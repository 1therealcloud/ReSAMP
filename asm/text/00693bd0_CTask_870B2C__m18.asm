.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern sub_6930f0:near
public CTask_870B2C__m18
public loc_693bef
public loc_693bf5
public loc_693c19
.text segment byte public use32 'CODE'
CTask_870B2C__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_693bf5
cmp eax, 2
je short loc_693bf5
mov esi, dword ptr [esi + 038h]
test esi, esi
je short loc_693bef
mov dword ptr [esi + 01Ch], 0C0800000h
loc_693bef:
xor al, al
pop esi
ret 0Ch
loc_693bf5:
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_693c19
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 038h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 038h], 0
loc_693c19:
mov eax, dword ptr [esp + 8]
push 1
push eax
mov ecx, esi
call near ptr sub_6930f0
mov byte ptr [esi + 034h], 1
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
