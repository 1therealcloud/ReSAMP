.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec3TransformCoord@12:near
extern _D3DXVec3TransformNormal@12:near
extern __ftol:near
extern fZero:byte
extern unk_858c54:byte
public sub_7810c0
public loc_7810f5
public loc_78110f
public loc_78114c
public loc_781168
public loc_78122e
public loc_781264
public loc_781292
public loc_7812b7
public loc_7812d0
public loc_7812d3
public loc_78130e
public loc_78132a
public loc_781394
public loc_7813eb
public loc_781404
public loc_781442
public loc_78145b
public loc_78147c
public loc_781493
public loc_7814aa
public loc_7814c3
.text segment byte public use32 'CODE'
sub_7810c0:
push ebp
mov ebp, esp
sub esp, 0340h
mov eax, dword ptr [ebp + 02Ch]
mov ecx, dword ptr [ebp + 010h]
add ecx, eax
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ebp + 014h]
add ecx, eax
push ebx
mov ebx, dword ptr [ebp + 01Ch]
mov dword ptr [ebp + 02Ch], ecx
mov ecx, ebx
sub ecx, eax
cmp dword ptr [ebp + 0Ch], 0
push esi
push edi
mov dword ptr [ebp + 01Ch], ecx
jne short loc_7810f5
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp + 0Ch], eax
loc_7810f5:
mov eax, dword ptr [ebp + 028h]
cmp eax, 1
jne near ptr loc_7812b7
mov eax, dword ptr [ebp + 018h]
test eax, eax
jbe near ptr loc_7814c3
mov dword ptr [ebp + 028h], eax
loc_78110f:
mov esi, dword ptr [ebp + 030h]
fldz
fstp dword ptr [ebp - 010h]
fldz
fstp dword ptr [ebp - 0Ch]
fldz
fstp dword ptr [ebp - 8]
fldz
fstp dword ptr [ebp - 0340h]
fldz
fstp dword ptr [ebp - 033Ch]
fldz
fstp dword ptr [ebp - 0338h]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_78122e
loc_78114c:
fld dword ptr [esi]
call near ptr __ftol
shr eax, 1
lea ecx, [eax + eax*1]
test ecx, ecx
mov dword ptr [ebp + 030h], ecx
fild dword ptr [ebp + 030h]
jge short loc_781168
fadd dword ptr ds:[unk_858c54]
loc_781168:
fsubr dword ptr [esi]
shl eax, 6
mov edi, eax
mov eax, dword ptr [ebp + 8]
add eax, edi
fstp dword ptr [ebp + 030h]
push eax
push dword ptr [ebp + 010h]
lea eax, [ebp - 028h]
push eax
call near ptr _D3DXVec3TransformCoord@12
mov eax, dword ptr [ebp + 0Ch]
add edi, eax
mov eax, dword ptr [ebp + 020h]
push edi
push dword ptr [eax]
lea eax, [ebp - 01Ch]
push eax
call near ptr _D3DXVec3TransformNormal@12
fld dword ptr [ebp + 030h]
fld dword ptr [ebp - 028h]
add esi, 4
fmul st(0), st(1)
fstp dword ptr [ebp - 028h]
fld dword ptr [ebp - 024h]
fmul st(0), st(1)
fstp dword ptr [ebp - 024h]
fld dword ptr [ebp - 020h]
fmul st(0), st(1)
fstp dword ptr [ebp - 020h]
fld dword ptr [ebp - 01Ch]
fmul st(0), st(1)
fstp dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 018h]
fmul st(0), st(1)
fstp dword ptr [ebp - 018h]
fld dword ptr [ebp - 014h]
fmul st(0), st(1)
fstp dword ptr [ebp - 014h]
fstp st(0)
fld dword ptr [ebp - 028h]
fadd dword ptr [ebp - 010h]
fstp dword ptr [ebp - 010h]
fld dword ptr [ebp - 024h]
fadd dword ptr [ebp - 0Ch]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 020h]
fadd dword ptr [ebp - 8]
fstp dword ptr [ebp - 8]
fld dword ptr [ebp - 01Ch]
fadd dword ptr [ebp - 0340h]
fstp dword ptr [ebp - 0340h]
fld dword ptr [ebp - 018h]
fadd dword ptr [ebp - 033Ch]
fstp dword ptr [ebp - 033Ch]
fld dword ptr [ebp - 014h]
fadd dword ptr [ebp - 0338h]
fstp dword ptr [ebp - 0338h]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je near ptr loc_78114c
mov dword ptr [ebp + 030h], esi
loc_78122e:
cmp dword ptr [ebp + 034h], 0
mov ecx, dword ptr [ebp + 01Ch]
je short loc_781264
mov esi, dword ptr [ebp - 4]
mov edi, dword ptr [ebp + 02Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp + 024h]
and ecx, 3
rep movsb
mov edi, dword ptr [ebp + 014h]
lea esi, [ebp - 010h]
movsd
movsd
movsd
mov edi, dword ptr [eax]
lea esi, [ebp - 0340h]
movsd
movsd
movsd
jmp short loc_781292
loc_781264:
mov edi, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 024h]
lea esi, [ebp - 010h]
movsd
movsd
movsd
mov edi, dword ptr [eax]
lea esi, [ebp - 0340h]
movsd
movsd
mov eax, ecx
movsd
mov esi, dword ptr [ebp - 4]
mov edi, dword ptr [ebp + 02Ch]
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp + 024h]
and ecx, 3
rep movsb
loc_781292:
add dword ptr [eax], ebx
mov eax, dword ptr [ebp + 020h]
add dword ptr [ebp + 02Ch], ebx
add dword ptr [ebp - 4], ebx
add dword ptr [ebp + 014h], ebx
add dword ptr [ebp + 010h], ebx
add dword ptr [eax], ebx
add dword ptr [ebp + 030h], 4
dec dword ptr [ebp + 028h]
jne near ptr loc_78110f
jmp near ptr loc_7814c3
loc_7812b7:
mov edx, dword ptr [ebp + 018h]
test edx, edx
jbe near ptr loc_7814c3
lea ecx, [eax + eax*2]
shl ecx, 2
mov dword ptr [ebp - 034h], ecx
mov dword ptr [ebp - 02Ch], edx
jmp short loc_7812d3
loc_7812d0:
mov ecx, dword ptr [ebp - 034h]
loc_7812d3:
mov esi, dword ptr [ebp + 030h]
fldz
fstp dword ptr [ebp - 010h]
mov edx, ecx
fldz
shr ecx, 2
fstp dword ptr [ebp - 0Ch]
xor eax, eax
fldz
lea edi, [ebp - 0340h]
rep stosd
fstp dword ptr [ebp - 8]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
mov ecx, edx
and ecx, 3
rep stosb
fnstsw ax
test ah, 1
jne near ptr loc_781404
loc_78130e:
fld dword ptr [esi]
call near ptr __ftol
shr eax, 1
lea ecx, [eax + eax*1]
test ecx, ecx
mov dword ptr [ebp + 030h], ecx
fild dword ptr [ebp + 030h]
jge short loc_78132a
fadd dword ptr ds:[unk_858c54]
loc_78132a:
fsubr dword ptr [esi]
shl eax, 6
mov edi, eax
mov eax, dword ptr [ebp + 8]
add eax, edi
fstp dword ptr [ebp + 030h]
push eax
push dword ptr [ebp + 010h]
lea eax, [ebp - 01Ch]
push eax
call near ptr _D3DXVec3TransformCoord@12
fld dword ptr [ebp - 01Ch]
fmul dword ptr [ebp + 030h]
and dword ptr [ebp + 018h], 0
cmp dword ptr [ebp + 028h], 0
fstp dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 018h]
fmul dword ptr [ebp + 030h]
fstp dword ptr [ebp - 018h]
fld dword ptr [ebp - 014h]
fmul dword ptr [ebp + 030h]
fstp dword ptr [ebp - 014h]
fld dword ptr [ebp - 01Ch]
fadd dword ptr [ebp - 010h]
fstp dword ptr [ebp - 010h]
fld dword ptr [ebp - 018h]
fadd dword ptr [ebp - 0Ch]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ebp - 014h]
fadd dword ptr [ebp - 8]
fstp dword ptr [ebp - 8]
jbe short loc_7813eb
mov eax, dword ptr [ebp + 0Ch]
add edi, eax
mov dword ptr [ebp - 030h], edi
lea edi, [ebp - 0338h]
loc_781394:
push dword ptr [ebp - 030h]
mov eax, dword ptr [ebp + 020h]
mov ecx, dword ptr [ebp + 018h]
push dword ptr [eax + ecx*4]
lea eax, [ebp - 028h]
push eax
call near ptr _D3DXVec3TransformNormal@12
fld dword ptr [ebp - 028h]
fmul dword ptr [ebp + 030h]
inc dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 018h]
fstp dword ptr [ebp - 028h]
fld dword ptr [ebp - 024h]
fmul dword ptr [ebp + 030h]
fstp dword ptr [ebp - 024h]
fld dword ptr [ebp - 020h]
fmul dword ptr [ebp + 030h]
fstp dword ptr [ebp - 020h]
fld dword ptr [ebp - 028h]
fadd dword ptr [edi - 8]
fstp dword ptr [edi - 8]
fld dword ptr [ebp - 024h]
fadd dword ptr [edi - 4]
fstp dword ptr [edi - 4]
fld dword ptr [ebp - 020h]
fadd dword ptr [edi]
fstp dword ptr [edi]
add edi, 0Ch
cmp eax, dword ptr [ebp + 028h]
jb short loc_781394
loc_7813eb:
add esi, 4
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je near ptr loc_78130e
mov dword ptr [ebp + 030h], esi
loc_781404:
cmp dword ptr [ebp + 034h], 0
je short loc_78145b
mov ecx, dword ptr [ebp + 01Ch]
mov esi, dword ptr [ebp - 4]
mov edi, dword ptr [ebp + 02Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebp + 014h]
lea esi, [ebp - 010h]
movsd
movsd
movsd
mov esi, dword ptr [ebp + 028h]
test esi, esi
jbe short loc_7814aa
mov eax, dword ptr [ebp + 024h]
mov ecx, dword ptr [ebp + 020h]
lea edx, [ebp - 0340h]
sub ecx, eax
mov dword ptr [ebp + 018h], esi
loc_781442:
mov edi, dword ptr [eax]
mov esi, edx
movsd
movsd
movsd
add dword ptr [eax], ebx
add dword ptr [ecx + eax*1], ebx
add edx, 0Ch
add eax, 4
dec dword ptr [ebp + 018h]
jne short loc_781442
jmp short loc_7814aa
loc_78145b:
mov edi, dword ptr [ebp + 014h]
lea esi, [ebp - 010h]
movsd
movsd
movsd
mov esi, dword ptr [ebp + 028h]
test esi, esi
jbe short loc_781493
mov eax, dword ptr [ebp + 024h]
mov ecx, dword ptr [ebp + 020h]
lea edx, [ebp - 0340h]
sub ecx, eax
mov dword ptr [ebp + 018h], esi
loc_78147c:
mov edi, dword ptr [eax]
mov esi, edx
movsd
movsd
movsd
add dword ptr [eax], ebx
add dword ptr [eax + ecx*1], ebx
add edx, 0Ch
add eax, 4
dec dword ptr [ebp + 018h]
jne short loc_78147c
loc_781493:
mov ecx, dword ptr [ebp + 01Ch]
mov esi, dword ptr [ebp - 4]
mov edi, dword ptr [ebp + 02Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_7814aa:
add dword ptr [ebp + 02Ch], ebx
add dword ptr [ebp - 4], ebx
add dword ptr [ebp + 014h], ebx
add dword ptr [ebp + 010h], ebx
add dword ptr [ebp + 030h], 4
dec dword ptr [ebp - 02Ch]
jne near ptr loc_7812d0
loc_7814c3:
pop edi
pop esi
pop ebx
leave
ret 030h
.text ends
end
