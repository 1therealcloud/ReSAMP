.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern fZero:byte
public CTaskSimpleClimb__m18
public loc_67a2ba
public loc_67a2de
.text segment byte public use32 'CODE'
CTaskSimpleClimb__m18:
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
push edi
mov edi, dword ptr [esp + 018h]
je short loc_67a2ba
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
cmp eax, 047h
jge short loc_67a2ba
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67a2ba
pop edi
xor al, al
pop esi
add esp, 0Ch
ret 0Ch
loc_67a2ba:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_67a2de
push 0
mov dword ptr [eax + 01Ch], 0C0800000h
mov ecx, dword ptr [esi + 02Ch]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 02Ch], 0
loc_67a2de:
add edi, 044h
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [edi], ecx
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edi + 4], edx
mov dword ptr [esp + 010h], 0BD4CCCCDh
mov eax, dword ptr [esp + 010h]
mov dword ptr [edi + 8], eax
mov al, 1
pop edi
mov byte ptr [esi + 8], al
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
