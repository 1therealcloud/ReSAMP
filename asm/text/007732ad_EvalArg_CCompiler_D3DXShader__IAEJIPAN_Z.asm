.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetNumArguments@CBaseProgram@D3DXShader@@QAEIXZ:near
extern ?IsBinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsUnary@CInstruction@D3DXShader@@QAEHXZ:near
extern __CIacos:near
extern __CIasin:near
extern __CIpow:near
extern __finite:near
extern __ftol:near
extern _floor:near
extern unk_859ef8:byte
extern unk_86f990:byte
public ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
public loc_77330d
public loc_773328
public loc_773336
public loc_773340
public loc_77335b
public loc_773397
public loc_7733a3
public loc_77343c
public loc_773454
public loc_773462
public loc_773490
public loc_77349a
public loc_7734a4
public loc_7734ae
public loc_7734eb
public loc_7734f5
public loc_773502
public loc_77350f
public loc_773519
public loc_7735ad
public loc_7735b4
public loc_7735bf
public loc_7735ca
public loc_7735d7
public loc_7735de
public loc_7735eb
public loc_7735f2
public loc_773608
public loc_77361e
public loc_7736a9
public loc_7736b1
public loc_77370c
public loc_773784
public loc_77378e
public loc_7737b6
public loc_7737bb
public loc_7737ce
public loc_773817
public loc_77381a
public loc_77381d
public loc_773836
public loc_773838
.text segment byte public use32 'CODE'
?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z:
push ebp
mov ebp, esp
sub esp, 03Ch
mov edx, dword ptr [ebp + 8]
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [eax + 014h]
push esi
mov esi, dword ptr [ecx + edx*4]
mov ecx, dword ptr [esi + 4]
cmp ecx, -1
push edi
mov dword ptr [ebp - 0Ch], esi
je near ptr loc_77335b
lea eax, [ebp - 024h]
push eax
push ecx
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
fld qword ptr [ebp - 024h]
call near ptr __ftol
mov ecx, dword ptr [ebx + 8]
mov edi, eax
add edi, dword ptr [esi + 8]
call near ptr ?GetNumArguments@CBaseProgram@D3DXShader@@QAEIXZ
and dword ptr [ebp + 8], 0
test eax, eax
mov dword ptr [ebp - 4], eax
jbe short loc_773336
mov eax, dword ptr [ebx + 8]
mov edx, dword ptr [eax + 014h]
loc_77330d:
mov ecx, dword ptr [edx]
mov eax, dword ptr [esi]
cmp eax, dword ptr [ecx]
jne short loc_773328
cmp dword ptr [ecx + 4], -1
jne short loc_773328
cmp edi, dword ptr [ecx + 8]
jne short loc_773328
mov eax, dword ptr [esi + 0Ch]
cmp eax, dword ptr [ecx + 0Ch]
je short loc_773340
loc_773328:
inc dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 8]
add edx, 4
cmp eax, dword ptr [ebp - 4]
jb short loc_77330d
loc_773336:
mov eax, 080004005h
jmp near ptr loc_773838
loc_773340:
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jge near ptr loc_77381d
jmp near ptr loc_773838
loc_77335b:
mov ecx, dword ptr [esi]
mov edi, dword ptr [eax + 010h]
mov edi, dword ptr [edi + ecx*4]
mov ecx, dword ptr [edi + 4]
test cl, cl
js near ptr loc_773817
test byte ptr [esi + 018h], 080h
jne near ptr loc_773817
test cl, 2
je short loc_773336
mov esi, dword ptr [esi + 02Ch]
cmp esi, -1
je short loc_773336
mov eax, dword ptr [eax + 018h]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
test eax, eax
jbe short loc_7733a3
mov ecx, dword ptr [esi + 010h]
loc_773397:
cmp edx, dword ptr [ecx]
je short loc_7733a3
inc edi
add ecx, 4
cmp edi, eax
jb short loc_773397
loc_7733a3:
cmp edi, eax
je short loc_773336
mov ecx, esi
call near ptr ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_773519
lea eax, [ebp - 8]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + edi*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov esi, dword ptr [esi]
and esi, 0FF000000h
mov eax, 017000000h
cmp esi, eax
ja near ptr loc_7734ae
je near ptr loc_7734a4
cmp esi, 010000000h
je near ptr loc_7736a9
cmp esi, 011000000h
je near ptr loc_77349a
cmp esi, 012000000h
je near ptr loc_773490
cmp esi, 013000000h
je short loc_773462
cmp esi, 014000000h
je short loc_773454
cmp esi, 015000000h
je short loc_77343c
cmp esi, 016000000h
jne near ptr loc_773336
fld qword ptr [ebp - 8]
fsqrt
jmp near ptr loc_77381a
loc_77343c:
fldln2
fld qword ptr [ebp - 8]
fyl2x
fldln2
fld qword ptr ds:[unk_86f990]
fyl2x
fdivp st(1), st(0)
jmp near ptr loc_77381a
loc_773454:
fld qword ptr ds:[unk_86f990]
fld qword ptr [ebp - 8]
jmp near ptr loc_773784
loc_773462:
fld qword ptr [ebp - 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je near ptr loc_7735eb
fld qword ptr [ebp - 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _floor
fsubr qword ptr [ebp - 8]
pop ecx
pop ecx
jmp near ptr loc_77381a
loc_773490:
fld1
fdiv qword ptr [ebp - 8]
jmp near ptr loc_77381a
loc_77349a:
fld qword ptr [ebp - 8]
fchs
jmp near ptr loc_77381a
loc_7734a4:
fld qword ptr [ebp - 8]
fsin
jmp near ptr loc_77381a
loc_7734ae:
cmp esi, 018000000h
je short loc_77350f
cmp esi, 019000000h
je short loc_773502
cmp esi, 01A000000h
je short loc_7734f5
cmp esi, 01B000000h
je short loc_7734eb
cmp esi, 01C000000h
je near ptr loc_7735eb
cmp esi, 01D000000h
je near ptr loc_7735eb
jmp near ptr loc_773336
loc_7734eb:
fld qword ptr [ebp - 8]
fld1
jmp near ptr loc_7735ad
loc_7734f5:
fld qword ptr [ebp - 8]
call near ptr __CIacos
jmp near ptr loc_77381a
loc_773502:
fld qword ptr [ebp - 8]
call near ptr __CIasin
jmp near ptr loc_77381a
loc_77350f:
fld qword ptr [ebp - 8]
fcos
jmp near ptr loc_77381a
loc_773519:
mov ecx, esi
call near ptr ?IsBinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_77361e
lea eax, [ebp - 8]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + edi*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov ecx, dword ptr [esi + 8]
lea eax, [ebp - 01Ch]
push eax
mov eax, dword ptr [esi + 0Ch]
add eax, edi
push dword ptr [ecx + eax*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov esi, dword ptr [esi]
and esi, 0FF000000h
cmp esi, 020000000h
je near ptr loc_773608
cmp esi, 021000000h
je short loc_7735f2
cmp esi, 022000000h
je short loc_7735de
cmp esi, 023000000h
je short loc_7735ca
cmp esi, 024000000h
je short loc_7735bf
cmp esi, 025000000h
je short loc_7735b4
cmp esi, 026000000h
jne near ptr loc_773336
fld qword ptr [ebp - 8]
fld qword ptr [ebp - 01Ch]
loc_7735ad:
fpatan
jmp near ptr loc_77381a
loc_7735b4:
fld qword ptr [ebp - 01Ch]
fmul qword ptr [ebp - 8]
jmp near ptr loc_77381a
loc_7735bf:
fld qword ptr [ebp - 01Ch]
fadd qword ptr [ebp - 8]
jmp near ptr loc_77381a
loc_7735ca:
fld qword ptr [ebp - 8]
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 1
jne short loc_7735eb
loc_7735d7:
fld1
jmp near ptr loc_77381a
loc_7735de:
fld qword ptr [ebp - 8]
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 5
jnp short loc_7735d7
loc_7735eb:
fldz
jmp near ptr loc_77381a
loc_7735f2:
fld qword ptr [ebp - 8]
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_7737b6
jmp near ptr loc_7736a9
loc_773608:
fld qword ptr [ebp - 8]
fcomp qword ptr [ebp - 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_7737b6
jmp near ptr loc_7736a9
loc_77361e:
mov ecx, esi
call near ptr ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_7736b1
lea eax, [ebp - 024h]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + edi*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov ecx, dword ptr [esi + 8]
lea eax, [ebp - 01Ch]
push eax
mov eax, dword ptr [esi + 0Ch]
add eax, edi
push dword ptr [ecx + eax*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov ecx, dword ptr [esi + 8]
lea eax, [ebp - 8]
push eax
mov eax, dword ptr [esi + 0Ch]
lea eax, [edi + eax*2]
push dword ptr [ecx + eax*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 050000000h
jne near ptr loc_773336
fld qword ptr [ebp - 024h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
je near ptr loc_7737b6
loc_7736a9:
fld qword ptr [ebp - 8]
jmp near ptr loc_77381a
loc_7736b1:
mov ecx, esi
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_773336
mov eax, dword ptr [esi]
mov ecx, eax
and ecx, 0FFFFFFh
and eax, 0FF000000h
cmp eax, 030000000h
mov dword ptr [ebp - 4], ecx
je near ptr loc_7737bb
cmp eax, 033000000h
jne near ptr loc_773336
sub edi, 0
fldz
fstp qword ptr [ebp - 014h]
je near ptr loc_7735d7
dec edi
je near ptr loc_77378e
dec edi
je short loc_77370c
dec edi
jne near ptr loc_77381d
jmp near ptr loc_7735d7
loc_77370c:
lea eax, [ebp - 01Ch]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
fld qword ptr [ebp - 01Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne near ptr loc_77381d
lea eax, [ebp - 024h]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + 4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
fld qword ptr [ebp - 024h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne near ptr loc_77381d
lea eax, [ebp - 02Ch]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + 0Ch]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
fld qword ptr [ebp - 024h]
fld qword ptr [ebp - 02Ch]
loc_773784:
call near ptr __CIpow
jmp near ptr loc_77381a
loc_77378e:
lea eax, [ebp - 01Ch]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl near ptr loc_773838
fld qword ptr [ebp - 01Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_77381d
loc_7737b6:
fld qword ptr [ebp - 01Ch]
jmp short loc_77381a
loc_7737bb:
and dword ptr [ebp + 8], 0
fldz
test ecx, ecx
fstp qword ptr [ebp - 014h]
jbe short loc_77381d
mov edi, dword ptr [ebp - 4]
shl edi, 2
loc_7737ce:
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp - 03Ch]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [eax + ecx*4]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl short loc_773838
lea eax, [ebp - 034h]
push eax
mov eax, dword ptr [esi + 8]
push dword ptr [edi + eax*1]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl short loc_773838
fld qword ptr [ebp - 034h]
inc dword ptr [ebp + 8]
fmul qword ptr [ebp - 03Ch]
mov eax, dword ptr [ebp + 8]
add edi, 4
cmp eax, dword ptr [ebp - 4]
fadd qword ptr [ebp - 014h]
fstp qword ptr [ebp - 014h]
jb short loc_7737ce
jmp short loc_77381d
loc_773817:
fld qword ptr [esi + 010h]
loc_77381a:
fstp qword ptr [ebp - 014h]
loc_77381d:
mov eax, dword ptr [ebp - 0Ch]
fld qword ptr [ebp - 014h]
or byte ptr [eax + 018h], 080h
fstp qword ptr [eax + 010h]
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_773836
fld qword ptr [ebp - 014h]
fstp qword ptr [eax]
loc_773836:
xor eax, eax
loc_773838:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
