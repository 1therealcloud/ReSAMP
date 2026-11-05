.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleBeHit__m18
public loc_6208bc
public loc_6208c2
public loc_6208d4
public loc_6208ee
.text segment byte public use32 'CODE'
CTaskSimpleBeHit__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push esi
mov esi, ecx
je short loc_6208c2
cmp eax, 2
je short loc_6208c2
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_6208bc
test byte ptr [eax + 02Eh], 1
jne short loc_6208bc
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 024h]
mov dword ptr [eax + 01Ch], 0C0800000h
loc_6208bc:
xor al, al
pop esi
ret 0Ch
loc_6208c2:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_6208d4
mov edx, dword ptr [ecx]
call dword ptr [edx + 8]
cmp eax, 03Eh
jl short loc_6208bc
loc_6208d4:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_6208ee
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 024h], 0
loc_6208ee:
mov byte ptr [esi + 0Ch], 1
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
