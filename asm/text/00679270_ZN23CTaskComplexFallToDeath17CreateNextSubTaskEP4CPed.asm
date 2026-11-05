.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDeadC2Eib:near
extern _ZN16CPedIntelligence10ClearTasksEbb:near
extern _ZN16CTaskSimpleInAirC2Ebbb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZTV15CTaskSimpleLand:byte
extern _eh_handler_679270:near
extern fZero:byte
extern unk_858b1c:byte
extern unk_858c58:byte
public _ZN23CTaskComplexFallToDeath17CreateNextSubTaskEP4CPed
public loc_6792ca
public loc_6792ec
public loc_67932c
public loc_679341
public loc_679366
public loc_679382
public loc_6793ce
public loc_6793e7
public loc_679453
public loc_679471
public loc_6794d0
public loc_6794ee
.text segment byte public use32 'CODE'
_ZN23CTaskComplexFallToDeath17CreateNextSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_679270
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
xor esi, esi
call dword ptr [eax + 010h]
sub eax, 0F1h
je near ptr loc_6793ce
dec eax
jne near ptr loc_6794ee
mov cl, byte ptr [edi + 021h]
test cl, 1
mov esi, dword ptr [esp + 018h]
jne near ptr loc_679341
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 04Ch]
fnstsw ax
test ah, 5
jp short loc_6792ca
fchs
loc_6792ca:
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jnp short loc_679341
mov eax, dword ptr [esi + 0584h]
test eax, eax
je short loc_6792ec
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 1
jne short loc_679341
loc_6792ec:
or cl, 1
push 03Ch
mov byte ptr [edi + 021h], cl
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je short loc_67932c
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN16CTaskSimpleInAirC2Ebbb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_67932c:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_679341:
test cl, 4
jne short loc_679382
mov eax, dword ptr [edi + 018h]
cmp eax, -1
je short loc_679366
push eax
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_679366
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_679366:
push 041000000h
push 018h
mov dword ptr [edi + 01Ch], 018h
mov ecx, dword ptr [esi + 018h]
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_679382:
mov ecx, dword ptr [esi + 047Ch]
push 1
push 0
call near ptr _ZN16CPedIntelligence10ClearTasksEbb
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_67932c
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 0
push edx
mov ecx, eax
call near ptr _ZN15CTaskSimpleDeadC2Eib
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6793ce:
mov ecx, dword ptr [esp + 018h]
fld dword ptr [ecx + 04Ch]
fcomp dword ptr ds:[fZero]
fld dword ptr [ecx + 04Ch]
fnstsw ax
test ah, 5
jp short loc_6793e7
fchs
loc_6793e7:
fcomp dword ptr ds:[unk_858b1c]
push 014h
fnstsw ax
test ah, 5
jp short loc_679471
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je short loc_679453
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 010h]
and al, 0FEh
or al, 6
mov byte ptr [esi + 010h], al
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
mov cl, byte ptr [edi + 021h]
and cl, 0FBh
mov eax, esi
mov byte ptr [edi + 021h], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_679453:
mov cl, byte ptr [edi + 021h]
xor eax, eax
and cl, 0FBh
mov byte ptr [edi + 021h], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_679471:
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je short loc_6794d0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 010h]
and cl, 0FCh
or cl, 4
mov byte ptr [esi + 010h], cl
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 018h
mov cl, byte ptr [edi + 021h]
or cl, 4
mov eax, esi
mov byte ptr [edi + 021h], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6794d0:
mov cl, byte ptr [edi + 021h]
xor eax, eax
or cl, 4
mov byte ptr [edi + 021h], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6794ee:
mov ecx, dword ptr [esp + 8]
pop edi
mov eax, esi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
