.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskSimpleUseGun7AbortIKEP4CPed:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern fZero:byte
public _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
public loc_61e1c1
public loc_61e1d4
public loc_61e1e5
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_61e1c1
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61e1c1
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_61e1c1
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_61e1c1:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_61e1d4
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_61e1d4:
cmp byte ptr [esi + 010h], 6
mov dword ptr [esi + 02Ch], 0
jge short loc_61e1e5
mov byte ptr [esi + 010h], 0
loc_61e1e5:
mov eax, dword ptr [esp + 8]
push eax
mov ecx, esi
call near ptr _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
