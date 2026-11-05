.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern sub_785569:near
public sub_78721d
public loc_787238
public loc_787240
public loc_787296
public loc_7872db
public loc_7872df
public loc_7872ff
public loc_787303
public loc_787318
public loc_78732d
public loc_787344
public loc_787349
public loc_78735a
public loc_787372
public loc_787378
public loc_787391
public loc_7873b5
public loc_7873b8
public loc_7873bf
public loc_7873e7
public loc_7873e9
public loc_787408
public loc_78740b
public loc_787427
public loc_787450
public loc_787473
public loc_787476
public loc_7874a4
public loc_7874c0
public loc_7874c6
public loc_7874e7
public loc_787510
public loc_787530
public loc_78754f
public loc_787552
public loc_787596
public loc_7875a4
public loc_7875bf
public loc_7875da
public loc_7875f0
public loc_7875f7
public loc_7875fa
public loc_78761a
public loc_78763b
public loc_78765e
public loc_78767b
public loc_78768b
public loc_78768e
public loc_7876a9
public loc_7876ac
public loc_7876c5
public loc_7876d3
public loc_787704
public loc_787710
public loc_787722
public loc_78772f
public loc_787736
public loc_78773e
public loc_78773f
.text segment byte public use32 'CODE'
sub_78721d:
push ebp
mov ebp, esp
sub esp, 038h
push ebx
mov ebx, dword ptr [ebp + 8]
push edi
mov edi, ecx
mov ecx, ebx
mov dword ptr [ebp - 8], edi
call near ptr sub_785569
test eax, eax
jne short loc_787240
loc_787238:
xor eax, eax
inc eax
jmp near ptr loc_78773f
loc_787240:
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [ecx + eax*4]
mov eax, dword ptr [edi + 010h]
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [edx]
mov eax, dword ptr [eax + edx*4]
test byte ptr [eax + 4], 1
je short loc_787238
mov edx, dword ptr [ebx]
and edx, 0FFFFFFh
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
push esi
mov dword ptr [ebp - 030h], edx
je near ptr loc_7873e9
or dword ptr [ebp - 024h], 0FFFFFFFFh
fldz
cmp edx, eax
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 020h], eax
jbe near ptr loc_7873bf
mov eax, dword ptr [ebx + 8]
lea esi, [eax + edx*4]
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 01Ch], esi
loc_787296:
mov eax, dword ptr [eax]
mov esi, dword ptr [ebp - 01Ch]
mov esi, dword ptr [esi]
mov esi, dword ptr [ecx + esi*4]
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [esi + 01Ch]
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [ebp - 034h], esi
mov esi, dword ptr [ecx + esi*4]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp + 8], esi
mov esi, dword ptr [eax]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [edi + 010h]
mov esi, dword ptr [eax + esi*4]
test byte ptr [esi + 4], 080h
je short loc_7872db
mov esi, dword ptr [ebp - 0Ch]
cmp dword ptr [esi + 4], -1
jne short loc_7872db
mov dword ptr [ebp - 018h], 1
jmp short loc_7872df
loc_7872db:
and dword ptr [ebp - 018h], 0
loc_7872df:
mov esi, dword ptr [ebp + 8]
mov esi, dword ptr [esi]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 4], 080h
je short loc_7872ff
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 4], -1
jne short loc_7872ff
mov dword ptr [ebp - 014h], 1
jmp short loc_787303
loc_7872ff:
and dword ptr [ebp - 014h], 0
loc_787303:
cmp dword ptr [ebp - 018h], 0
mov esi, dword ptr [ebp - 0Ch]
je short loc_787318
fldz
fcomp qword ptr [esi + 010h]
fnstsw ax
test ah, 044h
jnp short loc_787344
loc_787318:
cmp dword ptr [ebp - 014h], 0
je short loc_78732d
mov eax, dword ptr [ebp + 8]
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_787344
loc_78732d:
cmp dword ptr [ebp - 018h], 0
je short loc_78735a
cmp dword ptr [ebp - 014h], 0
je short loc_787349
mov eax, dword ptr [ebp + 8]
fld qword ptr [eax + 010h]
fmul qword ptr [esi + 010h]
faddp st(1), st(0)
loc_787344:
inc dword ptr [ebp - 4]
jmp short loc_787378
loc_787349:
fld1
fcomp qword ptr [esi + 010h]
fnstsw ax
test ah, 044h
jp short loc_787391
mov eax, dword ptr [ebp - 034h]
jmp short loc_787372
loc_78735a:
cmp dword ptr [ebp - 014h], 0
je short loc_787391
mov eax, dword ptr [ebp + 8]
fld1
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_787391
mov eax, dword ptr [ebp - 038h]
loc_787372:
inc dword ptr [ebp - 010h]
mov dword ptr [ebp - 024h], eax
loc_787378:
mov eax, dword ptr [ebp - 028h]
inc dword ptr [ebp - 020h]
add dword ptr [ebp - 01Ch], 4
add eax, 4
cmp dword ptr [ebp - 020h], edx
mov dword ptr [ebp - 028h], eax
jb near ptr loc_787296
loc_787391:
cmp dword ptr [ebp - 010h], 1
jne short loc_7873bf
lea eax, [edx - 1]
cmp eax, dword ptr [ebp - 4]
jne short loc_7873bf
fldz
fcomp st(1)
fnstsw ax
test ah, 044h
jp short loc_7873bf
and dword ptr [ebx], 0
fstp st(0)
mov eax, dword ptr [ebp - 024h]
mov ecx, dword ptr [ebp - 02Ch]
loc_7873b5:
mov dword ptr [ecx + 01Ch], eax
loc_7873b8:
xor eax, eax
jmp near ptr loc_78773e
loc_7873bf:
xor eax, eax
cmp edx, dword ptr [ebp - 4]
jne short loc_7873e7
push ecx
push ecx
fstp qword ptr [esp]
push eax
push eax
mov dword ptr [ebx], eax
push dword ptr [edi + 050h]
mov ecx, edi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 02Ch]
mov dword ptr [ecx + 01Ch], eax
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + eax*4]
jmp short loc_7873b5
loc_7873e7:
fstp st(0)
loc_7873e9:
cmp edx, eax
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 020h], eax
jbe near ptr loc_7875bf
mov eax, dword ptr [ebx + 8]
lea esi, [eax + edx*4]
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 024h], esi
mov dword ptr [ebp - 028h], edx
jmp short loc_78740b
loc_787408:
mov esi, dword ptr [ebp - 024h]
loc_78740b:
cmp dword ptr [ebp + 0Ch], 0
mov esi, dword ptr [esi]
mov eax, dword ptr [eax]
mov esi, dword ptr [ecx + esi*4]
mov eax, dword ptr [ecx + eax*4]
je short loc_787427
mov eax, dword ptr [eax + 01Ch]
mov esi, dword ptr [esi + 01Ch]
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [ecx + esi*4]
loc_787427:
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [eax]
mov dword ptr [ebp + 8], esi
mov esi, dword ptr [edi + 010h]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], 080h
je short loc_787450
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [eax + 4], -1
jne short loc_787450
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_787476
loc_787450:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], 080h
je short loc_787473
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 4], -1
jne short loc_787473
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_787476
loc_787473:
inc dword ptr [ebp - 4]
loc_787476:
mov eax, dword ptr [ebp - 02Ch]
add dword ptr [ebp - 024h], 4
add eax, 4
dec dword ptr [ebp - 028h]
mov dword ptr [ebp - 02Ch], eax
jne short loc_787408
cmp dword ptr [ebp - 4], edx
jae near ptr loc_7875bf
cmp dword ptr [ebp - 4], 1
je short loc_7874a4
test byte ptr [edi + 090h], 6
jne near ptr loc_7875bf
loc_7874a4:
xor eax, eax
cmp dword ptr [ebp - 4], eax
je near ptr loc_7875f0
shl edx, 2
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 024h], edx
mov dword ptr [ebp - 020h], edx
jmp short loc_7874c6
loc_7874c0:
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 014h]
loc_7874c6:
cmp dword ptr [ebp + 0Ch], 0
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ecx + eax*4]
mov eax, dword ptr [edi + 014h]
mov edx, dword ptr [ecx + edx*1]
mov edi, dword ptr [eax + esi*4]
je short loc_7874e7
mov edi, dword ptr [edi + 01Ch]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [eax + edi*4]
mov edx, dword ptr [edx + 01Ch]
loc_7874e7:
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ebp - 8]
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [edi]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 4], 080h
je short loc_787510
cmp dword ptr [edi + 4], -1
jne short loc_787510
fldz
fcomp qword ptr [edi + 010h]
fnstsw ax
test ah, 044h
jnp short loc_78754f
loc_787510:
mov eax, dword ptr [ebp + 8]
mov edi, dword ptr [eax]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 080h
je short loc_787530
cmp dword ptr [eax + 4], -1
jne short loc_787530
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_78754f
loc_787530:
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 020h]
mov dword ptr [ecx + eax*4], esi
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ebp - 024h]
mov edx, dword ptr [ecx + edx*1]
inc eax
add dword ptr [ebp - 024h], 4
mov dword ptr [ecx + esi*1], edx
mov dword ptr [ebp - 4], eax
jmp short loc_787552
loc_78754f:
mov eax, dword ptr [ebp - 4]
loc_787552:
mov edx, dword ptr [ebp - 020h]
inc dword ptr [ebp - 014h]
mov esi, dword ptr [ebp - 030h]
add edx, 4
cmp dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 020h], edx
jb near ptr loc_7874c0
mov edx, dword ptr [ebx + 8]
shl esi, 2
add esi, edx
mov ecx, eax
shl ecx, 2
lea edi, [ecx + edx*1]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
xor edx, edx
and ecx, 3
inc edx
cmp eax, edx
rep movsb
jne short loc_787596
mov ecx, 025000001h
jmp short loc_7875a4
loc_787596:
mov ecx, eax
and ecx, 0FFFFFFh
or ecx, 030000000h
loc_7875a4:
mov edi, dword ptr [ebp - 8]
mov dword ptr [ebx], ecx
lea ecx, [eax + eax*1]
mov dword ptr [ebx + 4], ecx
xor ecx, ecx
cmp dword ptr [ebp - 030h], eax
mov dword ptr [ebx + 0Ch], edx
setne cl
mov edx, eax
mov dword ptr [ebp - 020h], ecx
loc_7875bf:
cmp edx, 1
jbe short loc_7875da
cmp edx, 2
jne near ptr loc_787736
test byte ptr [edi + 090h], 020h
jne near ptr loc_787736
loc_7875da:
and dword ptr [ebp + 8], 0
test edx, edx
jbe near ptr loc_78768e
mov eax, edx
shl eax, 2
mov dword ptr [ebp - 014h], eax
jmp short loc_7875fa
loc_7875f0:
mov dword ptr [ebx], eax
jmp near ptr loc_7873b8
loc_7875f7:
mov edi, dword ptr [ebp - 8]
loc_7875fa:
cmp dword ptr [ebp + 0Ch], 0
mov esi, dword ptr [ebp + 8]
jne short loc_78761a
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [ebx + 8]
mov esi, dword ptr [eax + esi*4]
mov edi, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + edi*1]
mov esi, dword ptr [ecx + esi*4]
mov ecx, dword ptr [ecx + eax*4]
jmp short loc_78763b
loc_78761a:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ecx + esi*4]
mov edi, dword ptr [ebp - 014h]
mov ecx, dword ptr [ecx + edi*1]
mov esi, dword ptr [eax + esi*4]
mov ecx, dword ptr [eax + ecx*4]
mov esi, dword ptr [esi + 01Ch]
mov ecx, dword ptr [ecx + 01Ch]
mov esi, dword ptr [eax + esi*4]
mov ecx, dword ptr [eax + ecx*4]
loc_78763b:
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [esi]
mov edi, dword ptr [edi + 010h]
mov eax, dword ptr [edi + eax*4]
test byte ptr [eax + 4], 080h
je short loc_78765e
cmp dword ptr [esi + 4], -1
jne short loc_78765e
fld1
fcomp qword ptr [esi + 010h]
fnstsw ax
test ah, 044h
jnp short loc_78767b
loc_78765e:
mov eax, dword ptr [ecx]
mov eax, dword ptr [edi + eax*4]
test byte ptr [eax + 4], 080h
je short loc_78768b
cmp dword ptr [ecx + 4], -1
jne short loc_78768b
fld1
fcomp qword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jp short loc_78768b
loc_78767b:
inc dword ptr [ebp + 8]
add dword ptr [ebp - 014h], 4
cmp dword ptr [ebp + 8], edx
jb near ptr loc_7875f7
loc_78768b:
mov edi, dword ptr [ebp - 8]
loc_78768e:
cmp dword ptr [ebp + 8], edx
jne near ptr loc_787736
and dword ptr [ebp + 8], 0
test edx, edx
jbe short loc_787710
mov eax, edx
shl eax, 2
mov dword ptr [ebp - 024h], eax
jmp short loc_7876ac
loc_7876a9:
mov edi, dword ptr [ebp - 8]
loc_7876ac:
cmp dword ptr [ebp + 0Ch], 0
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebx + 8]
lea esi, [ecx + eax*4]
jne short loc_7876c5
mov eax, dword ptr [esi]
mov edi, dword ptr [edi + 014h]
mov eax, dword ptr [edi + eax*4]
jmp short loc_7876d3
loc_7876c5:
mov eax, dword ptr [edi + 014h]
mov edi, dword ptr [esi]
mov edi, dword ptr [eax + edi*4]
mov edi, dword ptr [edi + 01Ch]
mov eax, dword ptr [eax + edi*4]
loc_7876d3:
mov edi, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 010h]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [eax]
mov eax, dword ptr [edi + eax*4]
test byte ptr [eax + 4], 080h
je short loc_787704
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [eax + 4], -1
jne short loc_787704
fld1
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_787704
mov eax, dword ptr [ebp - 024h]
mov eax, dword ptr [ecx + eax*1]
mov dword ptr [esi], eax
loc_787704:
inc dword ptr [ebp + 8]
add dword ptr [ebp - 024h], 4
cmp dword ptr [ebp + 8], edx
jb short loc_7876a9
loc_787710:
push 2
pop eax
cmp edx, eax
jne short loc_787722
mov dword ptr [ebx], 024000001h
mov dword ptr [ebx + 4], eax
jmp short loc_78772f
loc_787722:
mov dword ptr [ebx], 010000001h
mov dword ptr [ebx + 4], 1
loc_78772f:
mov dword ptr [ebp - 020h], 1
loc_787736:
xor eax, eax
cmp dword ptr [ebp - 020h], eax
sete al
loc_78773e:
pop esi
loc_78773f:
pop edi
pop ebx
leave
ret 8
.text ends
end
