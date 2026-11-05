.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern __CIacos:near
extern __CIasin:near
extern __CIpow:near
extern __finite:near
extern _floor:near
extern aDivisionByZe_0:byte
extern aImaginarySquar:byte
extern aIndefiniteArcc:byte
extern aIndefiniteArcs:byte
extern aIndefiniteLoga:byte
extern sub_7899a1:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862d10:byte
extern unk_86f990:byte
public sub_78cd38
public loc_78cda2
public loc_78cdaa
public loc_78cde3
public loc_78cdf0
public loc_78ce1b
public loc_78ce20
public loc_78ce3b
public loc_78ce4f
public loc_78ce57
public loc_78ce73
public loc_78cf08
public loc_78cf12
public loc_78cf2c
public loc_78cf47
public loc_78cf5f
public loc_78cf72
public loc_78cfa0
public loc_78cfb6
public loc_78cfc0
public loc_78cfca
public loc_78cfd4
public loc_78d015
public loc_78d021
public loc_78d047
public loc_78d053
public loc_78d060
public loc_78d086
public loc_78d090
public loc_78d0a4
public loc_78d0b1
public loc_78d0bb
public loc_78d0da
public loc_78d0e6
public loc_78d113
public loc_78d143
public loc_78d157
public loc_78d159
public loc_78d160
public loc_78d19c
public loc_78d1bc
public loc_78d1dc
public loc_78d1f9
public loc_78d208
public loc_78d20f
public loc_78d212
public loc_78d22a
public loc_78d246
public loc_78d24b
public loc_78d24e
public loc_78d27e
public loc_78d2a9
public loc_78d2c0
public loc_78d2c3
public loc_78d2f7
public loc_78d314
public loc_78d317
public loc_78d32f
public loc_78d34a
public loc_78d394
public loc_78d3a9
public loc_78d3c5
public loc_78d3d7
public loc_78d3d9
public loc_78d3db
public loc_78d3ec
public loc_78d3ef
.text segment byte public use32 'CODE'
sub_78cd38:
push ebp
mov ebp, esp
sub esp, 0Ch
mov edx, dword ptr [ebp + 0Ch]
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov ebx, dword ptr [eax + edx*4]
push edi
mov edi, dword ptr [eax + ecx*4]
mov eax, dword ptr [ebx]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 1
mov dword ptr [ebp - 0Ch], ebx
je near ptr loc_78d3ef
mov eax, dword ptr [edi + 018h]
mov ecx, eax
and ecx, 01Fh
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ebx + 018h]
mov edx, ecx
and edx, 040h
mov dword ptr [ebp + 0Ch], edx
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx]
and edx, 0FF000000h
cmp edx, 010000000h
mov dword ptr [ebp - 8], edx
jne short loc_78cdaa
or ecx, dword ptr [ebp - 4]
mov dword ptr [ebx + 018h], ecx
loc_78cda2:
mov eax, dword ptr [ebp + 010h]
jmp near ptr loc_78d3ec
loc_78cdaa:
and eax, 060h
or eax, ecx
mov ecx, 0E000000h
db 085h,0C1h ; test ecx, eax
mov dword ptr [ebx + 018h], eax
jne short loc_78cdf0
cmp edx, 011000000h
je short loc_78cde3
cmp edx, 012000000h
je short loc_78cde3
cmp edx, 013000000h
je short loc_78cde3
cmp edx, 01C000000h
je short loc_78cde3
cmp edx, 01D000000h
jne short loc_78cdf0
loc_78cde3:
mov edx, dword ptr [edi + 018h]
and edx, ecx
or edx, eax
mov dword ptr [ebx + 018h], edx
mov edx, dword ptr [ebp - 8]
loc_78cdf0:
cmp edx, 011000000h
push 4
pop eax
je short loc_78ce57
cmp edx, 012000000h
je short loc_78ce20
cmp edx, 013000000h
je short loc_78ce1b
cmp edx, 014000000h
je short loc_78ce1b
cmp edx, 016000000h
jne short loc_78ce73
loc_78ce1b:
or dword ptr [ebx + 018h], eax
jmp short loc_78ce73
loc_78ce20:
test byte ptr [ebp - 4], al
je short loc_78ce4f
test byte ptr [ebp - 4], 8
je short loc_78ce4f
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78ce1b
push offset aDivisionByZe_0
push 0FA1h
loc_78ce3b:
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 8
jmp near ptr loc_78d3d9
loc_78ce4f:
mov eax, dword ptr [ebp - 4]
and eax, 0Ch
jmp short loc_78ce1b
loc_78ce57:
mov ecx, dword ptr [ebp - 4]
shr ecx, 1
and ecx, eax
mov eax, dword ptr [ebp - 4]
and eax, 4
shl eax, 1
or ecx, eax
mov eax, dword ptr [ebp - 4]
and eax, 0FFFFFFF3h
or ecx, eax
or dword ptr [ebx + 018h], ecx
loc_78ce73:
mov ecx, dword ptr [edi]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax + 4]
test cl, cl
jns near ptr loc_78d0bb
cmp dword ptr [edi + 4], -1
jne near ptr loc_78d0bb
mov eax, 017000000h
cmp edx, eax
ja near ptr loc_78cfd4
je near ptr loc_78cfca
cmp edx, 011000000h
je near ptr loc_78cfc0
cmp edx, 012000000h
je near ptr loc_78cfa0
cmp edx, 013000000h
je near ptr loc_78cf72
cmp edx, 014000000h
je near ptr loc_78cf5f
cmp edx, 015000000h
je short loc_78cf12
cmp edx, 016000000h
jne near ptr loc_78d3ef
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78cf08
fldz
fcomp qword ptr [edi + 010h]
fnstsw ax
test ah, 041h
jne short loc_78cf08
push offset aImaginarySquar
push 0FA3h
jmp near ptr loc_78d090
loc_78cf08:
fld qword ptr [edi + 010h]
fsqrt
jmp near ptr loc_78d159
loc_78cf12:
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78cf2c
fld qword ptr [edi + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_78d3ef
loc_78cf2c:
fldz
fcomp qword ptr [edi + 010h]
fnstsw ax
test ah, 041h
jne short loc_78cf47
push offset aIndefiniteLoga
push 0FA2h
jmp near ptr loc_78d090
loc_78cf47:
fldln2
fld qword ptr [edi + 010h]
fyl2x
fldln2
fld qword ptr ds:[unk_86f990]
fyl2x
fdivp st(1), st(0)
jmp near ptr loc_78d159
loc_78cf5f:
fld qword ptr ds:[unk_86f990]
fld qword ptr [edi + 010h]
call near ptr __CIpow
jmp near ptr loc_78d159
loc_78cf72:
fld qword ptr [edi + 010h]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je near ptr loc_78d157
fld qword ptr [edi + 010h]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _floor
fsubr qword ptr [edi + 010h]
pop ecx
pop ecx
jmp near ptr loc_78d159
loc_78cfa0:
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78cfb6
fldz
fcomp qword ptr [edi + 010h]
fnstsw ax
test ah, 044h
jnp near ptr loc_78d157
loc_78cfb6:
fld1
fdiv qword ptr [edi + 010h]
jmp near ptr loc_78d159
loc_78cfc0:
fld qword ptr [edi + 010h]
fchs
jmp near ptr loc_78d159
loc_78cfca:
fld qword ptr [edi + 010h]
fsin
jmp near ptr loc_78d159
loc_78cfd4:
cmp edx, 018000000h
je near ptr loc_78d0b1
cmp edx, 019000000h
je short loc_78d060
cmp edx, 01A000000h
je short loc_78d021
cmp edx, 01B000000h
je short loc_78d015
cmp edx, 01C000000h
je near ptr loc_78d157
cmp edx, 01D000000h
jne near ptr loc_78d3ef
jmp near ptr loc_78d157
loc_78d015:
fld qword ptr [edi + 010h]
fld1
fpatan
jmp near ptr loc_78d159
loc_78d021:
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78d053
fld qword ptr [edi + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 5
jnp short loc_78d047
fld qword ptr [edi + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_78d053
loc_78d047:
push offset aIndefiniteArcc
push 0FA6h
jmp short loc_78d090
loc_78d053:
fld qword ptr [edi + 010h]
call near ptr __CIacos
jmp near ptr loc_78d159
loc_78d060:
cmp dword ptr [ebp + 0Ch], 0
jne short loc_78d0a4
fld qword ptr [edi + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 5
jnp short loc_78d086
fld qword ptr [edi + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_78d0a4
loc_78d086:
push offset aIndefiniteArcs
push 0FA5h
loc_78d090:
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
jmp near ptr loc_78d157
loc_78d0a4:
fld qword ptr [edi + 010h]
call near ptr __CIasin
jmp near ptr loc_78d159
loc_78d0b1:
fld qword ptr [edi + 010h]
fcos
jmp near ptr loc_78d159
loc_78d0bb:
mov al, byte ptr [ebp - 4]
test al, 1
je short loc_78d0da
cmp edx, 013000000h
je near ptr loc_78d157
cmp edx, 016000000h
je near ptr loc_78cda2
loc_78d0da:
test al, 2
je short loc_78d0e6
cmp edx, 013000000h
je short loc_78d157
loc_78d0e6:
test al, 8
je short loc_78d143
cmp edx, 015000000h
je short loc_78d113
cmp edx, 016000000h
jne short loc_78d143
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_78d3ef
push offset aImaginarySquar
push 0FA3h
jmp near ptr loc_78ce3b
loc_78d113:
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_78d3ef
test al, 4
jne near ptr loc_78d3ef
mov eax, dword ptr [ebp + 8]
push offset aIndefiniteLoga
push 0FA2h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
jmp near ptr loc_78d3ef
loc_78d143:
test al, 020h
je short loc_78d160
cmp edx, 01C000000h
je short loc_78d157
cmp edx, 01D000000h
jne short loc_78d160
loc_78d157:
fldz
loc_78d159:
push ecx
push ecx
jmp near ptr loc_78d3db
loc_78d160:
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_78d3ef
test cl, 2
je near ptr loc_78d3ef
cmp edx, 011000000h
jne near ptr loc_78d208
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax]
mov ecx, 0FF000000h
and edx, ecx
cmp edx, 011000000h
je short loc_78d1f9
mov edx, dword ptr [ebp - 8]
loc_78d19c:
cmp edx, 012000000h
jne short loc_78d1bc
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 012000000h
je short loc_78d1f9
mov edx, dword ptr [ebp - 8]
loc_78d1bc:
cmp edx, 014000000h
jne short loc_78d1dc
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 015000000h
je short loc_78d1f9
mov edx, dword ptr [ebp - 8]
loc_78d1dc:
cmp edx, 015000000h
jne short loc_78d24e
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 014000000h
jne short loc_78d24b
loc_78d1f9:
and dword ptr [ebp + 8], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_78d22a
mov ecx, dword ptr [eax + 010h]
jmp short loc_78d212
loc_78d208:
mov ecx, 0FF000000h
jmp short loc_78d19c
loc_78d20f:
mov ecx, dword ptr [ebp + 0Ch]
loc_78d212:
mov edx, dword ptr [ebp + 010h]
cmp dword ptr [ecx], edx
je short loc_78d22a
inc dword ptr [ebp + 8]
add ecx, 4
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_78d20f
loc_78d22a:
mov ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [eax + 0Ch]
jae short loc_78d246
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 01Ch]
jmp near ptr loc_78d3ec
loc_78d246:
mov ecx, 0FF000000h
loc_78d24b:
mov edx, dword ptr [ebp - 8]
loc_78d24e:
cmp edx, 016000000h
jne short loc_78d2c3
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 025000000h
jne short loc_78d2c0
mov edx, dword ptr [eax + 0Ch]
and dword ptr [ebp + 8], 0
test edx, edx
jbe short loc_78d2c0
mov ecx, edx
shl ecx, 2
mov dword ptr [ebp + 0Ch], ecx
loc_78d27e:
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 010h]
mov ebx, dword ptr [ebp + 010h]
shl edx, 2
cmp dword ptr [ecx + edx*1], ebx
jne short loc_78d2a9
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [ecx + edx*1]
mov ebx, dword ptr [ebp + 0Ch]
cmp edx, dword ptr [ecx + ebx*1]
jne short loc_78d2a9
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 018h], 4
jne short loc_78d2f7
loc_78d2a9:
inc dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 8]
add dword ptr [ebp + 0Ch], 4
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_78d27e
mov ebx, dword ptr [ebp - 0Ch]
mov ecx, 0FF000000h
loc_78d2c0:
mov edx, dword ptr [ebp - 8]
loc_78d2c3:
cmp edx, 014000000h
jne near ptr loc_78d3ef
mov edx, dword ptr [edi + 02Ch]
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax]
and edx, ecx
cmp edx, 025000000h
jne near ptr loc_78d3ef
and dword ptr [ebp + 8], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_78d32f
mov edx, dword ptr [eax + 010h]
jmp short loc_78d317
loc_78d2f7:
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [ecx + 01Ch], eax
jmp near ptr loc_78d3ef
loc_78d314:
mov edx, dword ptr [ebp + 0Ch]
loc_78d317:
mov edi, dword ptr [ebp + 010h]
cmp dword ptr [edx], edi
je short loc_78d32f
inc dword ptr [ebp + 8]
add edx, 4
mov dword ptr [ebp + 0Ch], edx
mov edx, dword ptr [ebp + 8]
cmp edx, dword ptr [eax + 0Ch]
jb short loc_78d314
loc_78d32f:
mov edx, dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 8]
and dword ptr [ebp + 0Ch], 0
shl edx, 2
mov dword ptr [ebp - 4], edx
mov edx, dword ptr [ebp + 8]
shl edx, 2
mov dword ptr [ebp - 0Ch], edx
add eax, edx
loc_78d34a:
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [eax]
mov edx, dword ptr [edi + edx*4]
mov edi, dword ptr [edx]
mov dword ptr [ebp + 8], edx
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 2
je short loc_78d3c5
mov edx, dword ptr [ebp + 8]
mov edi, dword ptr [edx + 02Ch]
mov edx, dword ptr [esi + 018h]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [edx]
and edi, ecx
cmp edi, 015000000h
mov dword ptr [ebp + 010h], edx
jne short loc_78d3c5
and dword ptr [ebp + 8], 0
cmp dword ptr [edx + 0Ch], 0
jbe short loc_78d3a9
mov edx, dword ptr [edx + 010h]
mov edi, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edi + edx*1]
mov dword ptr [ebp - 8], edx
loc_78d394:
mov edx, dword ptr [ebp - 8]
cmp edx, dword ptr [eax]
mov edx, dword ptr [ebp + 010h]
je short loc_78d3a9
inc dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 8]
cmp edi, dword ptr [edx + 0Ch]
jb short loc_78d394
loc_78d3a9:
mov edx, dword ptr [edx + 8]
mov edi, dword ptr [ebp + 8]
mov edi, dword ptr [edx + edi*4]
mov edx, dword ptr [esi + 014h]
mov edx, dword ptr [edx + edi*4]
mov edx, dword ptr [edx + 018h]
test dl, 4
je short loc_78d3c5
test dl, 8
jne short loc_78d3d7
loc_78d3c5:
inc dword ptr [ebp + 0Ch]
add eax, dword ptr [ebp - 4]
cmp dword ptr [ebp + 0Ch], 2
jb near ptr loc_78d34a
jmp short loc_78d3ef
loc_78d3d7:
push ecx
push ecx
loc_78d3d9:
fldz
loc_78d3db:
fstp qword ptr [esp]
push 0
push 0
push dword ptr [esi + 050h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
loc_78d3ec:
mov dword ptr [ebx + 01Ch], eax
loc_78d3ef:
pop edi
pop esi
xor eax, eax
pop ebx
leave
ret 0Ch
.text ends
end
