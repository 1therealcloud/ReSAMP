.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern fZero:byte
public _ZN15CTaskSimpleDuck13MakeAbortableEP4CPediPK6CEvent
public loc_692132
public loc_69214c
public loc_692162
public loc_692182
public loc_692198
public loc_6921e5
public loc_692204
public loc_692219
public loc_692256
public loc_69227f
public loc_69229a
public loc_6922d6
public loc_6922e4
public loc_6922ff
public loc_692321
public loc_69232f
public loc_692333
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck13MakeAbortableEP4CPediPK6CEvent:
push ebp
mov ebp, dword ptr [esp + 0Ch]
cmp ebp, 2
push esi
push edi
mov esi, ecx
jne near ptr loc_692198
mov eax, dword ptr [esi + 010h]
test eax, eax
mov edi, dword ptr [esp + 010h]
mov ebp, 0C47A0000h
je short loc_692162
mov cl, byte ptr [eax + 02Eh]
shr cl, 4
test cl, 1
je short loc_692132
mov dword ptr [eax + 01Ch], ebp
jmp short loc_69214c
loc_692132:
mov edx, dword ptr [edi + 04D4h]
mov eax, dword ptr [edi + 018h]
push 0447A0000h
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_69214c:
mov ecx, dword ptr [esi + 010h]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_692162:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_692182
push 0
mov dword ptr [eax + 01Ch], ebp
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_692182:
and dword ptr [edi + 046Ch], 0FBFFFFFFh
pop edi
mov byte ptr [esi + 01Ah], 1
pop esi
mov al, 1
pop ebp
ret 0Ch
loc_692198:
cmp ebp, 1
jne short loc_6921e5
cmp word ptr [esi + 0Eh], -1
jle short loc_6921e5
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_6921e5
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 031h
jne short loc_6921e5
cmp word ptr [edi + 0Eh], 0137h
jne short loc_6921e5
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 028h]
test eax, eax
je short loc_6921e5
mov eax, dword ptr [esp + 010h]
and dword ptr [eax + 046Ch], 0FBFFFFFFh
pop edi
mov byte ptr [esi + 01Ah], 1
pop esi
mov al, 1
pop ebp
ret 0Ch
loc_6921e5:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_692204
mov ax, word ptr [eax + 02Ch]
db 066h,03Dh,039h,00h ; cmp ax, 0x39
je near ptr loc_692333
db 066h,03Dh,03Bh,00h ; cmp ax, 0x3b
je near ptr loc_692333
loc_692204:
cmp ebp, 1
mov dword ptr [esp + 014h], 0C0800000h
jne short loc_692219
mov dword ptr [esp + 014h], 0C1000000h
loc_692219:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov edi, dword ptr [esp + 010h]
je short loc_69229a
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_69227f
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_69227f
mov dl, byte ptr [ecx + 02Eh]
shr dl, 4
test dl, 1
je short loc_692256
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 01Ch], eax
loc_692256:
fld dword ptr [esp + 014h]
mov edx, dword ptr [edi + 018h]
push ecx
fchs
mov ecx, dword ptr [edi + 04D4h]
fstp dword ptr [esp]
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [edi + 0538h], 1
loc_69227f:
cmp ebp, 1
jne short loc_69229a
mov ecx, dword ptr [esi + 010h]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_69229a:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_6922ff
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6922e4
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6922e4
cmp ebp, 1
je short loc_6922d6
mov ax, word ptr [ecx + 02Ch]
db 066h,03Dh,038h,00h ; cmp ax, 0x38
je short loc_6922d6
db 066h,03Dh,03Ah,00h ; cmp ax, 0x3a
jne short loc_6922e4
loc_6922d6:
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 01Ch], eax
mov eax, dword ptr [esi + 014h]
and byte ptr [eax + 02Eh], 0FEh
loc_6922e4:
cmp ebp, 1
jne short loc_6922ff
mov ecx, dword ptr [esi + 014h]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_6922ff:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je short loc_692321
mov ecx, dword ptr [edi + 047Ch]
push edi
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ecx, eax
call near ptr _ZN17CTaskSimpleUseGun9ClearAnimEP4CPed
loc_692321:
cmp ebp, 1
jne short loc_69232f
mov byte ptr [esi + 018h], 1
jmp near ptr loc_692182
loc_69232f:
mov byte ptr [esi + 019h], 1
loc_692333:
pop edi
pop esi
xor al, al
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
