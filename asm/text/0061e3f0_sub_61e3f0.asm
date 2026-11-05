.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAnimManager__AddAnimation:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern dummy_6924B0:near
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858ef0:byte
extern unk_858f30:byte
extern unk_858f34:byte
extern unk_86d748:byte
public sub_61e3f0
public loc_61e47f
public loc_61e486
public loc_61e49a
public loc_61e4b8
public loc_61e4e4
public loc_61e4f2
public loc_61e533
public loc_61e538
public loc_61e544
public loc_61e558
public loc_61e55f
public loc_61e565
public loc_61e580
public loc_61e588
public loc_61e594
public loc_61e59c
public loc_61e5ba
public loc_61e5c6
public loc_61e5d2
public loc_61e5de
public loc_61e5f6
public loc_61e61d
public loc_61e637
public loc_61e651
public loc_61e653
public loc_61e659
public loc_61e678
public loc_61e6bb
public loc_61e6be
public loc_61e6fc
public loc_61e713
public loc_61e721
public loc_61e75a
public loc_61e775
public loc_61e792
public loc_61e7ad
public loc_61e7c8
public loc_61e7e5
public loc_61e804
public loc_61e825
public loc_61e830
public loc_61e84f
public loc_61e870
public loc_61e877
public loc_61e88b
public loc_61e8cd
.text segment byte public use32 'CODE'
sub_61e3f0:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 018h]
push edi
push 031h
push eax
mov dword ptr [esp + 018h], ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 032h
push ecx
mov ebx, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 033h
push edx
mov dword ptr [esp + 040h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edi, eax
mov eax, dword ptr [esi + 018h]
push 034h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 035h
push ecx
mov dword ptr [esp + 03Ch], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebp, eax
mov eax, dword ptr [esi + 046Ch]
add esp, 028h
test eax, 04000000h
je short loc_61e49a
mov esi, dword ptr [esi + 047Ch]
push 1
mov ecx, esi
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov esi, dword ptr [esp + 010h]
xor edi, edi
cmp eax, edi
je short loc_61e486
mov cl, byte ptr [esi + 010h]
cmp cl, 2
je short loc_61e47f
cmp cl, 3
je short loc_61e47f
cmp cl, 4
jne short loc_61e486
loc_61e47f:
mov ecx, eax
call near ptr dummy_6924B0
loc_61e486:
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 018h], edi
pop edi
mov byte ptr [esi + 0Ah], 0
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
loc_61e49a:
mov ecx, dword ptr [esp + 010h]
mov al, byte ptr [ecx + 0Ah]
test al, al
je short loc_61e4e4
cmp byte ptr [ecx + 010h], 2
jne short loc_61e4b8
mov edx, dword ptr [ecx + 030h]
mov eax, dword ptr [edx + 018h]
shr eax, 5
test al, 1
je short loc_61e4e4
loc_61e4b8:
fld dword ptr [ecx + 018h]
fabs
fld dword ptr [ecx + 014h]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fld dword ptr [ecx + 018h]
fld dword ptr [ecx + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 018h]
jmp short loc_61e4f2
loc_61e4e4:
fld dword ptr ds:[fZero]
mov dword ptr [esp + 018h], 0
loc_61e4f2:
fcom dword ptr ds:[unk_858b1c]
mov dword ptr [esp + 020h], 03F800000h
fnstsw ax
test ah, 5
jp near ptr loc_61e5f6
mov ecx, dword ptr [ecx + 030h]
fstp st(0)
mov edx, dword ptr [ecx + 018h]
shr edx, 1
test dl, 1
je short loc_61e558
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_61e533
cmp eax, 0Fh
jle short loc_61e538
loc_61e533:
cmp eax, 6
jne short loc_61e544
loc_61e538:
push 040800000h
push 0BEh
jmp short loc_61e55f
loc_61e544:
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push 041000000h
push 3
push ecx
push edx
jmp short loc_61e565
loc_61e558:
push 041000000h
push 031h
loc_61e55f:
mov eax, dword ptr [esi + 018h]
push 0
push eax
loc_61e565:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ecx, dword ptr [esp + 038h]
xor ebx, ebx
add esp, 010h
cmp ecx, ebx
mov edx, 0FFFEh
je short loc_61e580
and word ptr [ecx + 02Eh], dx
loc_61e580:
cmp edi, ebx
je short loc_61e588
and word ptr [edi + 02Eh], dx
loc_61e588:
mov esi, dword ptr [esp + 014h]
cmp esi, ebx
je short loc_61e594
and word ptr [esi + 02Eh], dx
loc_61e594:
cmp ebp, ebx
je short loc_61e59c
and word ptr [ebp + 02Eh], dx
loc_61e59c:
cmp eax, ebx
je short loc_61e5de
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_858ef0]
fnstsw ax
test ah, 041h
jne short loc_61e5de
cmp ecx, ebx
je short loc_61e5ba
push ebx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_61e5ba:
cmp edi, ebx
je short loc_61e5c6
push ebx
mov ecx, edi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_61e5c6:
cmp esi, ebx
je short loc_61e5d2
push ebx
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_61e5d2:
cmp ebp, ebx
je short loc_61e5de
push ebx
mov ecx, ebp
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_61e5de:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 018h], ebx
pop ebp
mov byte ptr [eax + 0Ah], 0
pop ebx
add esp, 014h
ret 4
loc_61e5f6:
mov edx, dword ptr [ecx + 030h]
mov eax, dword ptr [edx + 018h]
shr eax, 1
test al, 1
je short loc_61e678
fstp st(0)
push 041000000h
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_61e61d
push 035h
jmp short loc_61e653
loc_61e61d:
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_858f30]
fnstsw ax
test ah, 5
jp short loc_61e637
mov edx, dword ptr [esi + 018h]
push 033h
push 0
push edx
jmp short loc_61e659
loc_61e637:
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61e651
mov eax, dword ptr [esi + 018h]
push 034h
push 0
push eax
jmp short loc_61e659
loc_61e651:
push 032h
loc_61e653:
mov ecx, dword ptr [esi + 018h]
push 0
push ecx
loc_61e659:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
or byte ptr [eax + 02Eh], 1
add esp, 010h
push 0
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 4
loc_61e678:
xor edx, edx
cmp ebx, edx
je near ptr loc_61e721
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_61e6be
mov dword ptr [ebx + 01Ch], edx
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86d748]
fsubr dword ptr [ebx + 018h]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_61e6bb
fstp st(0)
fld dword ptr ds:[fZero]
loc_61e6bb:
fstp dword ptr [ebx + 018h]
loc_61e6be:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ebx + 01Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr [ebx + 018h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_61e6fc
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_61e6fc
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_61e713
loc_61e6fc:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_61e713
fstp st(0)
fld dword ptr ds:[fOne]
loc_61e713:
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
loc_61e721:
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [ecx + 014h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 018h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61e792
cmp edi, edx
je short loc_61e75a
mov dword ptr [edi + 018h], edx
mov dword ptr [edi + 01Ch], edx
loc_61e75a:
cmp ebp, edx
jne short loc_61e775
push 035h
push edx
mov edx, dword ptr [esi + 018h]
push edx
call near ptr CAnimManager__AddAnimation
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov ebp, eax
xor edx, edx
loc_61e775:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebp + 018h], eax
mov dword ptr [ebp + 01Ch], edx
mov eax, dword ptr [ecx + 030h]
fld dword ptr [eax + 03Ch]
or byte ptr [ebp + 02Eh], 1
fmul dword ptr [esp + 018h]
fstp dword ptr [ebp + 024h]
jmp short loc_61e7e5
loc_61e792:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_61e7e5
cmp ebp, edx
je short loc_61e7ad
mov dword ptr [ebp + 018h], edx
mov dword ptr [ebp + 01Ch], edx
loc_61e7ad:
cmp edi, edx
jne short loc_61e7c8
mov ecx, dword ptr [esi + 018h]
push 033h
push edx
push ecx
call near ptr CAnimManager__AddAnimation
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov edi, eax
xor edx, edx
loc_61e7c8:
fld dword ptr [esp + 01Ch]
mov dword ptr [edi + 01Ch], edx
fchs
fstp dword ptr [edi + 018h]
mov eax, dword ptr [ecx + 030h]
fld dword ptr [eax + 03Ch]
or byte ptr [edi + 02Eh], 1
fmul dword ptr [esp + 018h]
fstp dword ptr [edi + 024h]
loc_61e7e5:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_61e830
mov eax, dword ptr [esp + 014h]
cmp eax, edx
je short loc_61e804
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 01Ch], edx
loc_61e804:
mov eax, dword ptr [esp + 028h]
cmp eax, edx
jne short loc_61e825
mov ecx, dword ptr [esi + 018h]
push 032h
push edx
push ecx
call near ptr CAnimManager__AddAnimation
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov dword ptr [esp + 028h], eax
xor edx, edx
loc_61e825:
fld dword ptr [esp + 020h]
fchs
fstp dword ptr [eax + 018h]
jmp short loc_61e877
loc_61e830:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61e88b
mov eax, dword ptr [esp + 028h]
cmp eax, edx
je short loc_61e84f
mov dword ptr [eax + 018h], edx
mov dword ptr [eax + 01Ch], edx
loc_61e84f:
mov eax, dword ptr [esp + 014h]
cmp eax, edx
jne short loc_61e870
push 034h
push edx
mov edx, dword ptr [esi + 018h]
push edx
call near ptr CAnimManager__AddAnimation
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov dword ptr [esp + 014h], eax
xor edx, edx
loc_61e870:
mov esi, dword ptr [esp + 020h]
mov dword ptr [eax + 018h], esi
loc_61e877:
mov dword ptr [eax + 01Ch], edx
mov esi, dword ptr [ecx + 030h]
fld dword ptr [esi + 03Ch]
fmul dword ptr [esp + 018h]
fstp dword ptr [eax + 024h]
or byte ptr [eax + 02Eh], 1
loc_61e88b:
cmp byte ptr [ecx + 010h], 1
jne short loc_61e8cd
mov esi, dword ptr [ecx + 02Ch]
cmp esi, edx
je short loc_61e8cd
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61e8cd
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_61e8cd
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax + 018h]
shr edx, 4
test dl, 1
jne short loc_61e8cd
mov dword ptr [esi + 01Ch], 0C0800000h
loc_61e8cd:
pop edi
pop esi
pop ebp
mov byte ptr [ecx + 0Ah], 0
pop ebx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
