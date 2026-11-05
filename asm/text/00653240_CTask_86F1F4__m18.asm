.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTask_86F1F4__m18
public loc_653257
public loc_65327b
.text segment byte public use32 'CODE'
CTask_86F1F4__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_653257
cmp eax, 2
je short loc_653257
xor al, al
pop esi
ret 0Ch
loc_653257:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_65327b
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 010h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_65327b:
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
