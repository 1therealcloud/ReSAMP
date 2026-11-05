.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTask_86D820__m18
public loc_620432
public loc_62044a
public loc_62046e
public loc_620472
.text segment byte public use32 'CODE'
CTask_86D820__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_620432
cmp eax, 2
je short loc_620432
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_620472
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 0Ch]
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
mov al, 1
pop esi
ret 0Ch
loc_620432:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_62044a
mov edx, dword ptr [ecx]
call dword ptr [edx + 8]
cmp eax, 039h
jge short loc_62044a
xor al, al
pop esi
ret 0Ch
loc_62044a:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_62046e
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 0Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 0Ch], 0
loc_62046e:
mov byte ptr [esi + 019h], 1
loc_620472:
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
