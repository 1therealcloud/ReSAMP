.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern fZero:byte
public _ZN21CTaskSimpleHoldEntity22FinishAnimHoldEntityCBEP21CAnimBlendAssociationPv
public loc_691763
public loc_69179c
public loc_69179d
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleHoldEntity22FinishAnimHoldEntityCBEP21CAnimBlendAssociationPv:
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 036h]
test al, al
je short loc_691763
mov dword ptr [esi + 020h], 0BFh
mov dword ptr [esi + 024h], 0
mov dword ptr [esi + 038h], 0
pop esi
ret
loc_691763:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0134h
jne short loc_69179d
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_69179d
mov ecx, dword ptr [esi + 8]
test ecx, ecx
push edi
lea edi, [esi + 8]
je short loc_69179c
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_69179c:
pop edi
loc_69179d:
mov byte ptr [esi + 034h], 1
mov dword ptr [esi + 038h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
