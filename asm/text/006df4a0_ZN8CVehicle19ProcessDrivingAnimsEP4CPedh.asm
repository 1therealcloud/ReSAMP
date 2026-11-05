.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern a?:byte
extern a?_0:byte
extern fOne:byte
extern fZero:byte
extern unk_858628:byte
extern unk_858b40:byte
extern unk_858ee8:byte
extern unk_871fd0:byte
extern unk_871fd4:byte
extern unk_8d3514:byte
extern unk_8d3524:byte
extern unk_8d3534:byte
extern unk_8d3544:byte
extern unk_8d3554:byte
extern unk_8d3564:byte
extern unk_8d3594:byte
extern unk_8d35a4:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f1c4:byte
extern unk_c1cdc8:byte
public _ZN8CVehicle19ProcessDrivingAnimsEP4CPedh
public loc_6df4fc
public loc_6df53d
public loc_6df561
public loc_6df58e
public loc_6df59f
public loc_6df5d1
public loc_6df5d8
public loc_6df60a
public loc_6df611
public loc_6df620
public loc_6df69b
public loc_6df6da
public loc_6df728
public loc_6df790
public loc_6df7c0
public loc_6df7de
public loc_6df833
public loc_6df848
public loc_6df856
public loc_6df874
public loc_6df87a
public loc_6df895
public loc_6df8b2
public loc_6df8c7
public loc_6df8d1
public loc_6df8f3
public loc_6df8fe
public loc_6df90a
public loc_6df915
public loc_6df920
public loc_6df923
.text segment byte public use32 'CODE'
_ZN8CVehicle19ProcessDrivingAnimsEP4CPedh:
push ecx
push edi
mov edi, ecx
test dword ptr [edi + 01Ch], 020000h
mov dword ptr [esp + 4], edi
jne near ptr loc_6df923
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6df920
mov eax, dword ptr [esi + 018h]
push 0BDh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov cl, byte ptr [esp + 024h]
add esp, 8
test cl, cl
je short loc_6df4fc
mov ecx, dword ptr [esi + 018h]
push 040800000h
push 0BDh
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_6df4fc:
test eax, eax
jne near ptr loc_6df920
fld dword ptr [edi + 04Ch]
mov al, byte ptr [edi + 0429h]
test al, 8
fld dword ptr [edi + 048h]
fld dword ptr [edi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 01Ch]
je short loc_6df53d
mov edi, offset unk_8d3514
jmp near ptr loc_6df620
loc_6df53d:
cmp dword ptr [edi + 0590h], 5
jne short loc_6df561
mov edx, dword ptr [edi + 0384h]
mov eax, dword ptr [edx + 0CCh]
test ah, 4
jne short loc_6df561
mov edi, offset unk_8d3524
jmp near ptr loc_6df620
loc_6df561:
mov eax, dword ptr [edi + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
mov eax, dword ptr [ecx + unk_c1cdc8]
mov edx, eax
shr edx, 2
test dl, 1
je short loc_6df58e
mov edi, offset unk_8d35a4
jmp near ptr loc_6df620
loc_6df58e:
shr eax, 3
test al, 1
je short loc_6df59f
mov edi, offset unk_8d3594
jmp near ptr loc_6df620
loc_6df59f:
push 0A0h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858628]
add esp, 4
fnstsw ax
test ah, 1
jne short loc_6df5d8
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne short loc_6df5d1
mov edi, offset a?
jmp short loc_6df620
loc_6df5d1:
mov edi, offset a?_0
jmp short loc_6df620
loc_6df5d8:
push 0A0h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[unk_858b40]
fld dword ptr [esp + 020h]
add esp, 4
fnstsw ax
fcomp dword ptr ds:[unk_858ee8]
test ah, 1
fnstsw ax
jne short loc_6df611
test ah, 041h
jne short loc_6df60a
mov edi, offset unk_8d3554
jmp short loc_6df620
loc_6df60a:
mov edi, offset unk_8d3564
jmp short loc_6df620
loc_6df611:
test ah, 041h
mov edi, offset unk_8d3534
je short loc_6df620
mov edi, offset unk_8d3544
loc_6df620:
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 018h]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [edi + 4]
mov ebp, eax
mov eax, dword ptr [esi + 018h]
push edx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [esi + 018h]
push ecx
push edx
mov ebx, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [edi + 0Ch]
push eax
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 020h
test ebp, ebp
mov ecx, eax
mov dword ptr [esp + 01Ch], ecx
jne short loc_6df69b
mov edx, dword ptr [esi + 018h]
push 03Ch
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je near ptr loc_6df920
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 018h]
push 040800000h
push eax
push ebp
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop esi
pop ebp
pop ebx
pop edi
pop ecx
ret 8
loc_6df69b:
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp near ptr loc_6df920
test ecx, ecx
je short loc_6df6da
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 010h
jne short loc_6df6da
cmp dword ptr [eax + unk_b6f1c4], 1
jne short loc_6df6da
mov dword ptr [ecx + 01Ch], 0C47A0000h
loc_6df6da:
mov edx, dword ptr [esi + 018h]
push 04Ah
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, eax
xor ebp, ebp
add esp, 8
cmp edx, ebp
jne short loc_6df728
mov eax, dword ptr [esi + 018h]
push 04Bh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, eax
add esp, 8
cmp edx, ebp
jne short loc_6df728
mov ecx, dword ptr [esi + 018h]
push 04Ch
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, eax
add esp, 8
cmp edx, ebp
jne short loc_6df728
mov edx, dword ptr [esi + 018h]
push 04Dh
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov edx, eax
loc_6df728:
mov ecx, dword ptr [esp + 010h]
test byte ptr [ecx + 0429h], 8
jne near ptr loc_6df7de
fld dword ptr [ecx + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6df7de
cmp edx, ebp
jne near ptr loc_6df7de
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
je short loc_6df7de
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
je short loc_6df7de
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 010h
jne short loc_6df790
cmp dword ptr [eax + unk_b6f1c4], 1
je near ptr loc_6df920
loc_6df790:
mov ecx, dword ptr [esp + 01Ch]
cmp ecx, ebp
je short loc_6df7c0
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6df920
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_6df920
loc_6df7c0:
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [esi + 018h]
push 040800000h
push eax
push ebp
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop esi
pop ebp
pop ebx
pop edi
pop ecx
ret 8
loc_6df7de:
fld dword ptr [ecx + 0494h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6df8fe
cmp edx, ebp
jne near ptr loc_6df8fe
fld dword ptr [ecx + 0494h]
fcomp dword ptr ds:[fZero]
fld dword ptr [ecx + 0494h]
fnstsw ax
test ah, 041h
jne short loc_6df895
fmul dword ptr ds:[unk_871fd4]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6df833
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_6df848
loc_6df833:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6df848
fstp st(0)
fld dword ptr ds:[fOne]
loc_6df848:
mov eax, dword ptr [esp + 018h]
cmp eax, ebp
je short loc_6df856
mov dword ptr [eax + 018h], ebp
mov dword ptr [eax + 01Ch], ebp
loc_6df856:
cmp ebx, ebp
jne short loc_6df874
mov edx, dword ptr [edi + 4]
fstp st(0)
mov eax, dword ptr [esi + 018h]
push 040800000h
push edx
push ebp
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
jmp short loc_6df87a
loc_6df874:
fstp dword ptr [ebx + 018h]
mov dword ptr [ebx + 01Ch], ebp
loc_6df87a:
mov eax, dword ptr [esp + 01Ch]
cmp eax, ebp
je near ptr loc_6df920
pop esi
pop ebp
pop ebx
mov dword ptr [eax + 01Ch], 0C0800000h
pop edi
pop ecx
ret 8
loc_6df895:
fmul dword ptr ds:[unk_871fd0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6df8b2
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_6df8c7
loc_6df8b2:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6df8c7
fstp st(0)
fld dword ptr ds:[fOne]
loc_6df8c7:
cmp ebx, ebp
je short loc_6df8d1
mov dword ptr [ebx + 018h], ebp
mov dword ptr [ebx + 01Ch], ebp
loc_6df8d1:
mov eax, dword ptr [esp + 018h]
cmp eax, ebp
jne short loc_6df8f3
mov ecx, dword ptr [edi + 8]
fstp st(0)
mov edx, dword ptr [esi + 018h]
push 040800000h
push ecx
push ebp
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
jmp short loc_6df87a
loc_6df8f3:
fstp dword ptr [eax + 018h]
mov dword ptr [eax + 01Ch], ebp
jmp near ptr loc_6df87a
loc_6df8fe:
cmp ebx, ebp
mov ecx, 0C0800000h
je short loc_6df90a
mov dword ptr [ebx + 01Ch], ecx
loc_6df90a:
mov eax, dword ptr [esp + 018h]
cmp eax, ebp
je short loc_6df915
mov dword ptr [eax + 01Ch], ecx
loc_6df915:
mov eax, dword ptr [esp + 01Ch]
cmp eax, ebp
je short loc_6df920
mov dword ptr [eax + 01Ch], ecx
loc_6df920:
pop esi
pop ebp
pop ebx
loc_6df923:
pop edi
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
