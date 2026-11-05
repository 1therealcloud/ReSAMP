.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern CVector__Magnitude:near
extern CVector__Sub:near
extern _CSurfaceData__isClimbable:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN16CTaskSimpleClimb16ms_ClimbColModelE:byte
extern _ZN16CTaskSimpleClimb16ms_VaultColModelE:byte
extern _ZN16CTaskSimpleClimb18ms_StandupColModelE:byte
extern _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE:byte
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix16SetTranslateOnlyEfff:near
extern _ZN7CMatrixaSERKS_:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity14GetBoundCentreEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _atexit:near
extern fMinusOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_surfaceInfos:byte
extern sub_4185c0:near
extern unk_858b1c:byte
extern unk_858c24:byte
extern unk_85901c:byte
extern unk_b9acd0:byte
extern unk_b9acd4:byte
extern unk_b9acd8:byte
extern unk_b9ace0:byte
extern unk_b9ace4:byte
extern unk_b9ace8:byte
extern unk_b9acf1:byte
extern unk_b9acf3:byte
extern unk_c195e8:byte
extern unk_c19628:byte
extern unk_c1962c:byte
extern unk_c19630:byte
extern unknown_libname_201:near
public sub_67de10
public loc_67de4a
public loc_67de99
public loc_67deb4
public loc_67dec4
public loc_67dec8
public loc_67df09
public loc_67df57
public loc_67df5d
public loc_67df8e
public loc_67dfb4
public loc_67e048
public loc_67e060
public loc_67e143
public loc_67e192
public loc_67e1c2
public loc_67e1dd
public loc_67e272
public loc_67e27f
public loc_67e2f5
public loc_67e355
public loc_67e362
public loc_67e453
public loc_67e460
public loc_67e4d6
public loc_67e53e
public loc_67e55b
public loc_67e580
public loc_67e584
public loc_67e58e
public loc_67e59a
public loc_67e5bc
public loc_67e5c9
public loc_67e5eb
.text segment byte public use32 'CODE'
sub_67de10:
mov al, byte ptr ds:[unk_c19630]
sub esp, 068h
push ebx
push ebp
push esi
xor ebp, ebp
test al, 1
push edi
jne short loc_67de4a
mov edx, dword ptr ds:[unk_c19630]
or edx, 1
push offset unknown_libname_201
mov dword ptr ds:[unk_c19630], edx
mov dword ptr ds:[unk_c19628], ebp
mov dword ptr ds:[unk_c1962c], ebp
call near ptr _atexit
add esp, 4
loc_67de4a:
mov ebx, dword ptr [esp + 080h]
mov ecx, dword ptr [ebx + 047Ch]
mov dword ptr [esp + 010h], ebp
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
mov eax, dword ptr [ebx + 0480h]
setne byte ptr [esp + 080h]
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je short loc_67de99
mov ecx, dword ptr [ebx + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_67de99
push ebp
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
add esp, 4
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
loc_67de99:
mov al, byte ptr [esp + 094h]
test al, al
mov esi, offset _ZN16CTaskSimpleClimb16ms_ClimbColModelE
mov dword ptr [esp + 014h], esi
je short loc_67deb4
mov esi, offset _ZN16CTaskSimpleClimb18ms_StandupColModelE
jmp short loc_67dec4
loc_67deb4:
mov al, byte ptr [esp + 098h]
test al, al
je short loc_67dec8
mov esi, offset _ZN16CTaskSimpleClimb16ms_VaultColModelE
loc_67dec4:
mov dword ptr [esp + 014h], esi
loc_67dec8:
mov eax, dword ptr [ebx + 014h]
lea ecx, [esi + 018h]
push ecx
push eax
lea edx, [esp + 050h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [edx]
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr [esi + 024h]
add esp, 0Ch
cmp eax, ebp
mov dword ptr [esp + 020h], ecx
je near ptr loc_67e58e
loc_67df09:
mov esi, dword ptr [eax]
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], cx
mov eax, dword ptr [eax + 4]
mov edi, 5
mov dword ptr [esp + 01Ch], eax
je near ptr loc_67e584
test byte ptr [esi + 01Ch], 1
mov word ptr [esi + 02Ch], cx
je near ptr loc_67e580
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
je short loc_67dfb4
cmp al, 4
jne short loc_67df5d
mov ecx, dword ptr [esi + 01Ch]
db 084h,0C8h ; test al, cl
jne short loc_67df57
test ecx, 040000h
jne short loc_67df57
test byte ptr [esi + 040h], al
je short loc_67df5d
loc_67df57:
test byte ptr [esi + 040h], 040h
je short loc_67dfb4
loc_67df5d:
cmp al, 2
jne near ptr loc_67e580
mov al, byte ptr [esp + 094h]
test al, al
jne short loc_67dfb4
mov al, byte ptr [esp + 098h]
test al, al
jne short loc_67dfb4
mov al, byte ptr [esp + 080h]
test al, al
je short loc_67df8e
cmp dword ptr [esi + 0594h], edi
je short loc_67dfb4
loc_67df8e:
cmp dword ptr [esi + 0594h], 6
jne near ptr loc_67e580
lea ecx, [esi + 044h]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp near ptr loc_67e580
loc_67dfb4:
lea eax, [esp + 054h]
push eax
mov ecx, esi
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 03Ch]
fsub dword ptr [eax]
movsx ecx, word ptr [esi + 022h]
fld dword ptr [esp + 040h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 044h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [edx + 014h]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [eax + 024h]
fadd dword ptr [esp + 020h]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_67e580
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
jne short loc_67e048
cmp dword ptr [esi + 0594h], edi
jne short loc_67e048
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov ax, word ptr [edx]
mov ecx, esi
mov word ptr [esp + 07Ch], ax
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [eax + 02Ch]
mov word ptr [ecx], bp
loc_67e048:
cmp dword ptr [esi + 014h], ebp
jne short loc_67e060
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_67e060:
mov edi, dword ptr [esi + 014h]
mov ebp, dword ptr [ebx + 014h]
push 0
push 0
push 0
push offset unk_b9acd0
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
push eax
mov eax, dword ptr [esp + 028h]
push edi
push eax
push ebp
call near ptr sub_4185c0
add esp, 020h
test eax, eax
jle near ptr loc_67e55b
mov al, byte ptr [esp + 094h]
test al, al
jne near ptr loc_67e5c9
mov al, byte ptr [esp + 098h]
test al, al
jne near ptr loc_67e5c9
mov edi, dword ptr [esp + 084h]
fld dword ptr ds:[unk_b9acd0]
fsub dword ptr [edi]
mov edx, dword ptr [ebx + 014h]
mov cl, byte ptr ds:[unk_b9acf1]
add edx, 010h
test cl, cl
fstp dword ptr [esp + 048h]
fld dword ptr ds:[unk_b9acd4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 04Ch]
fld dword ptr ds:[unk_b9acd8]
fsub dword ptr [edi + 8]
fstp dword ptr [esp + 050h]
je near ptr loc_67e59a
cmp cl, 1
je near ptr loc_67e53e
cmp cl, 2
je near ptr loc_67e53e
cmp cl, 3
je near ptr loc_67e53e
fld dword ptr ds:[unk_b9acd8]
fcomp dword ptr [edi + 8]
fnstsw ax
test ah, 041h
jp short loc_67e143
fld dword ptr [esp + 050h]
fmul dword ptr [edx + 8]
fld dword ptr [esp + 04Ch]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [edx]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je near ptr loc_67e53e
loc_67e143:
movzx ecx, byte ptr ds:[unk_b9acf3]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isClimbable
test al, al
mov cl, byte ptr ds:[unk_b9acf1]
je near ptr loc_67e53e
cmp cl, 4
je near ptr loc_67e53e
cmp cl, 0Ah
je near ptr loc_67e53e
cmp cl, 010h
je near ptr loc_67e53e
mov al, byte ptr [esp + 090h]
test al, al
mov eax, dword ptr [esp + 018h]
je short loc_67e192
cmp eax, 1
jl short loc_67e1dd
loc_67e192:
cmp cl, 5
je near ptr loc_67e53e
cmp cl, 0Bh
je near ptr loc_67e53e
cmp cl, 011h
je near ptr loc_67e53e
cmp eax, 1
jl short loc_67e1dd
mov dl, byte ptr [esp + 090h]
test dl, dl
je short loc_67e1c2
cmp eax, 2
jl short loc_67e1dd
loc_67e1c2:
cmp cl, 6
je near ptr loc_67e53e
cmp cl, 0Ch
je near ptr loc_67e53e
cmp cl, 012h
je near ptr loc_67e53e
loc_67e1dd:
mov edx, dword ptr ds:[unk_b9ace0]
mov eax, dword ptr ds:[unk_b9ace4]
mov ecx, dword ptr ds:[unk_b9ace8]
mov dword ptr [esp + 024h], edx
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[g_blendDistInv_]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
fnstsw ax
test ah, 041h
je short loc_67e272
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_85901c]
fnstsw ax
test ah, 5
jnp short loc_67e272
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_67e272
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_85901c]
fnstsw ax
test ah, 5
jnp short loc_67e272
mov edx, dword ptr ds:[unk_b9acd0]
mov ebp, dword ptr [esp + 08Ch]
mov dword ptr [edi], edx
mov eax, dword ptr ds:[unk_b9acd4]
mov dword ptr [edi + 4], eax
mov ecx, dword ptr ds:[unk_b9acd8]
mov eax, dword ptr [esp + 088h]
mov dword ptr [edi + 8], ecx
mov edx, dword ptr [ebx + 0558h]
mov dword ptr [eax], edx
jmp near ptr loc_67e355
loc_67e272:
mov edi, dword ptr [ebx + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_67e27f
lea eax, [ebx + 4]
loc_67e27f:
push eax
lea edx, [esp + 064h]
push offset unk_b9acd0
push edx
call near ptr CVector__Sub
fld dword ptr [esp + 038h]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], edx
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], ecx
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 044h], eax
fmul dword ptr [esp + 030h]
add esp, 0Ch
faddp st(1), st(0)
fld st(1)
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67e2f5
fld dword ptr [esp + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[fMinusOne]
loc_67e2f5:
fld dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 08Ch]
fmul dword ptr [edi + 014h]
fxch st(1)
fmul dword ptr [edi + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_67e362
fld dword ptr [esp + 024h]
mov edx, dword ptr ds:[unk_b9acd0]
fchs
mov ecx, dword ptr [esp + 084h]
fld dword ptr [esp + 028h]
fpatan
mov dword ptr [ecx], edx
mov eax, dword ptr ds:[unk_b9acd4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr ds:[unk_b9acd8]
mov eax, dword ptr [esp + 088h]
mov dword ptr [ecx + 8], edx
fstp dword ptr [eax]
loc_67e355:
mov cl, byte ptr ds:[unk_b9acf3]
mov byte ptr [ebp], cl
mov dword ptr [esp + 010h], esi
loc_67e362:
mov edx, dword ptr [ebx + 014h]
push edx
mov ecx, offset unk_c195e8
call near ptr _ZN7CMatrixaSERKS_
mov eax, dword ptr ds:[unk_b9acd8]
mov ecx, dword ptr ds:[unk_b9acd4]
mov edx, dword ptr ds:[unk_b9acd0]
push eax
push ecx
push edx
mov ecx, offset unk_c195e8
call near ptr _ZN7CMatrix16SetTranslateOnlyEfff
push 0
push 0
push 0
push offset unk_b9acd0
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
push eax
mov ecx, esi
call near ptr CPlaceable__GetMatrix
push eax
push offset _ZN16CTaskSimpleClimb19ms_FindEdgeColModelE
push offset unk_c195e8
call near ptr sub_4185c0
add esp, 020h
test eax, eax
jle near ptr loc_67e55b
mov eax, dword ptr ds:[unk_b9ace0]
mov ecx, dword ptr ds:[unk_b9ace4]
mov edx, dword ptr ds:[unk_b9ace8]
mov dword ptr [esp + 024h], eax
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[g_blendDistInv_]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
fnstsw ax
test ah, 041h
je short loc_67e453
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_85901c]
fnstsw ax
test ah, 5
jnp short loc_67e453
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_67e453
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_85901c]
fnstsw ax
test ah, 5
jnp short loc_67e453
mov ecx, dword ptr ds:[unk_b9acd0]
mov eax, dword ptr [esp + 084h]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_b9acd4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_b9acd8]
mov dword ptr [eax + 8], ecx
mov dl, byte ptr ds:[unk_b9acf3]
mov byte ptr [ebp], dl
jmp near ptr loc_67e55b
loc_67e453:
mov edi, dword ptr [ebx + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_67e460
lea eax, [ebx + 4]
loc_67e460:
push eax
lea eax, [esp + 070h]
push offset unk_b9acd0
push eax
call near ptr CVector__Sub
fld dword ptr [esp + 038h]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], edx
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], ecx
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 044h], eax
fmul dword ptr [esp + 030h]
add esp, 0Ch
faddp st(1), st(0)
fld st(1)
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67e4d6
fld dword ptr [esp + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[fMinusOne]
loc_67e4d6:
fld dword ptr [esp + 028h]
fmul dword ptr [edi + 014h]
fxch st(1)
fmul dword ptr [edi + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_67e55b
fld dword ptr [esp + 024h]
mov edx, dword ptr ds:[unk_b9acd0]
fchs
mov ecx, dword ptr [esp + 084h]
fld dword ptr [esp + 028h]
fpatan
mov dword ptr [ecx], edx
mov eax, dword ptr ds:[unk_b9acd4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr ds:[unk_b9acd8]
mov eax, dword ptr [esp + 088h]
mov dword ptr [ecx + 8], edx
mov dword ptr [esp + 010h], esi
fstp dword ptr [eax]
mov cl, byte ptr ds:[unk_b9acf3]
mov byte ptr [ebp], cl
jmp short loc_67e55b
loc_67e53e:
test cl, cl
je short loc_67e59a
cmp cl, 1
je short loc_67e59a
cmp cl, 2
je short loc_67e59a
cmp cl, 3
je short loc_67e59a
cmp cl, 4
je short loc_67e59a
cmp cl, 0Ah
je short loc_67e59a
loc_67e55b:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_67e580
cmp word ptr [esp + 07Ch], -1
jle short loc_67e580
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
mov cx, word ptr [esp + 07Ch]
mov word ptr [eax], cx
loc_67e580:
mov eax, dword ptr [esp + 01Ch]
loc_67e584:
xor ebp, ebp
cmp eax, ebp
jne near ptr loc_67df09
loc_67e58e:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_67e59a:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_67e5bc
mov edi, dword ptr [esp + 07Ch]
cmp di, -1
jle short loc_67e5bc
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
mov word ptr [eax], di
loc_67e5bc:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 068h
ret
loc_67e5c9:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_67e5eb
mov edi, dword ptr [esp + 07Ch]
cmp di, -1
jle short loc_67e5eb
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 02Ch]
mov word ptr [edx], di
loc_67e5eb:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
