.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z:near
extern ?CompareSemantic@CCompiler@D3DXShader@@KGHIIPBX@Z:near
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:near
extern ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z:near
extern ?SetName@CProgram@D3DXShader@@QAEJPBD@Z:near
extern ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z:near
extern ?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern __snprintf:near
extern aSFunctionMustR:byte
extern aSFunctionRetur:byte
extern aSInputParamete:byte
extern aSOutputParam_0:byte
extern aSOutputParamet:byte
extern aSRecursiveFunc:byte
extern aS_2:byte
extern sub_7858e9:near
public ?EmitFunction@CCompiler@D3DXShader@@IAEJPBDPAVCNode@2@1PAIHH@Z
public loc_77be66
public loc_77be83
public loc_77be92
public loc_77be95
public loc_77bea1
public loc_77bea4
public loc_77bead
public loc_77bec7
public loc_77bed1
public loc_77bf00
public loc_77bf0e
public loc_77bf28
public loc_77bf40
public loc_77bf64
public loc_77bf70
public loc_77bf79
public loc_77bf97
public loc_77bfbe
public loc_77bfdb
public loc_77bff1
public loc_77bff9
public loc_77bffc
public loc_77c006
public loc_77c041
public loc_77c055
public loc_77c085
public loc_77c0c5
public loc_77c11d
public loc_77c139
public loc_77c15b
public loc_77c1b5
public loc_77c1bd
public loc_77c1c5
public loc_77c1d0
public loc_77c1ea
public loc_77c203
public loc_77c22d
public loc_77c242
public loc_77c281
public loc_77c2b0
public loc_77c2b3
public loc_77c321
public loc_77c37c
public loc_77c382
public loc_77c3b8
public loc_77c40e
public loc_77c41a
public loc_77c4c8
public loc_77c4f1
public loc_77c4f9
public loc_77c512
public loc_77c53d
public loc_77c550
public loc_77c554
public loc_77c57f
public loc_77c582
public loc_77c5a5
public loc_77c5c5
public loc_77c5eb
public loc_77c5f6
public loc_77c69f
public loc_77c6c8
public loc_77c6d0
public loc_77c6ec
public loc_77c715
public loc_77c727
public loc_77c73c
public loc_77c777
public loc_77c784
public loc_77c79f
public loc_77c7c0
public loc_77c7cc
public loc_77c7d1
.text segment byte public use32 'CODE'
?EmitFunction@CCompiler@D3DXShader@@IAEJPBDPAVCNode@2@1PAIHH@Z:
push ebp
mov ebp, esp
sub esp, 030h
push ebx
push esi
xor esi, esi
push edi
mov edi, dword ptr [ebp + 0Ch]
cmp edi, esi
mov ebx, ecx
mov dword ptr [ebp - 01Ch], esi
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 024h], esi
mov dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 8], esi
je near ptr loc_77c7cc
cmp dword ptr [edi + 4], 9
jne near ptr loc_77c7cc
cmp dword ptr [edi + 038h], esi
je short loc_77be66
push dword ptr [ebp + 8]
push offset aSRecursiveFunc
push 0DACh
push edi
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
mov eax, 080004001h
jmp near ptr loc_77c7d1
loc_77be66:
cmp dword ptr [ebp + 018h], esi
je short loc_77be83
push dword ptr [ebp + 8]
mov ecx, dword ptr [ebx + 8]
call near ptr ?SetName@CProgram@D3DXShader@@QAEJPBD@Z
cmp eax, esi
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
xor esi, esi
loc_77be83:
mov eax, dword ptr [ebp + 010h]
cmp eax, esi
je short loc_77be92
mov ecx, dword ptr [eax + 8]
mov dword ptr [ebp - 018h], ecx
jmp short loc_77be95
loc_77be92:
mov dword ptr [ebp - 018h], esi
loc_77be95:
cmp eax, esi
je short loc_77bea1
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp - 02Ch], eax
jmp short loc_77bea4
loc_77bea1:
mov dword ptr [ebp - 02Ch], esi
loc_77bea4:
mov eax, dword ptr [edi + 024h]
xor ecx, ecx
cmp eax, esi
je short loc_77bed1
loc_77bead:
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
je short loc_77bec7
mov edx, dword ptr [eax + 8]
test edx, edx
je short loc_77bec7
cmp dword ptr [edx + 4], 0Bh
jne short loc_77bec7
mov eax, dword ptr [eax + 0Ch]
loc_77bec7:
mov edx, dword ptr [esi + 018h]
add ecx, dword ptr [edx + 014h]
test eax, eax
jne short loc_77bead
loc_77bed1:
mov esi, ecx
shl esi, 2
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 01Ch], eax
je near ptr loc_77c7c0
cmp dword ptr [ebp + 018h], 0
je short loc_77bf00
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 014h], eax
je near ptr loc_77c7c0
loc_77bf00:
mov eax, dword ptr [ebp - 018h]
mov esi, dword ptr [edi + 024h]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [ebp - 01Ch]
jmp short loc_77bf79
loc_77bf0e:
mov ecx, dword ptr [esi + 8]
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_77bf28
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_77bf28
cmp dword ptr [eax + 4], 0Bh
jne short loc_77bf28
mov esi, dword ptr [esi + 0Ch]
loc_77bf28:
cmp dword ptr [ebp + 018h], 0
mov eax, dword ptr [ecx + 018h]
mov dword ptr [ebp - 028h], eax
je short loc_77bf40
cmp dword ptr [ebp + 01Ch], 0
je short loc_77bf70
test byte ptr [eax + 01Ch], 040h
je short loc_77bf70
loc_77bf40:
mov ecx, dword ptr [ebp + 010h]
test ecx, ecx
je short loc_77bf70
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_77bf64
push dword ptr [ebp - 0Ch]
mov ecx, ebx
push eax
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
loc_77bf64:
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [ebp - 028h]
loc_77bf70:
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebp - 0Ch]
lea eax, [ecx + eax*4]
loc_77bf79:
test esi, esi
mov dword ptr [ebp - 0Ch], eax
jne short loc_77bf0e
mov ecx, dword ptr [ebp - 018h]
mov eax, dword ptr [edi + 024h]
test eax, eax
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 0Ch], ecx
je near ptr loc_77c1ea
loc_77bf97:
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
xor edi, edi
test eax, eax
mov dword ptr [ebp - 028h], edx
mov dword ptr [ebp - 018h], eax
je short loc_77bfbe
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_77bfbe
cmp dword ptr [ecx + 4], 0Bh
jne short loc_77bfbe
mov eax, dword ptr [eax + 0Ch]
mov edi, ecx
mov dword ptr [ebp - 018h], eax
loc_77bfbe:
cmp dword ptr [ebp + 018h], 0
mov esi, dword ptr [edx + 018h]
je near ptr loc_77c15b
cmp dword ptr [ebp + 01Ch], 0
je short loc_77bfdb
test byte ptr [esi + 01Ch], 040h
jne near ptr loc_77c15b
loc_77bfdb:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [eax + 04Ch]
mov dword ptr [ebp - 010h], ecx
mov ecx, dword ptr [esi + 01Ch]
test cl, 040h
je short loc_77bff1
mov eax, dword ptr [eax + 054h]
jmp short loc_77bff9
loc_77bff1:
test cl, 010h
je short loc_77bffc
mov eax, dword ptr [eax + 058h]
loc_77bff9:
mov dword ptr [ebp - 010h], eax
loc_77bffc:
and dword ptr [ebp - 4], 0
cmp dword ptr [esi + 014h], 0
jbe short loc_77c055
loc_77c006:
mov edi, dword ptr [esi + 010h]
fldz
add edi, dword ptr [ebp - 4]
push ecx
push ecx
mov ecx, dword ptr [ebx + 8]
fstp qword ptr [esp]
push 0
push 0
push dword ptr [ebp - 010h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebx + 8]
push eax
mov dword ptr [ebp - 030h], eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_77c041
mov ecx, dword ptr [ebp - 028h]
mov dword ptr [eax + 044h], ecx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 01Ch], edi
mov dword ptr [eax + 048h], ecx
loc_77c041:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 030h]
inc dword ptr [ebp - 4]
mov dword ptr [eax + edi*4], ecx
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 014h]
jb short loc_77c006
loc_77c055:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 010h]
cmp dword ptr [eax + 04Ch], ecx
je short loc_77c085
mov ecx, dword ptr [ebx + 018h]
push dword ptr [esi + 014h]
mov eax, dword ptr [esi + 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebp - 010h]
loc_77c085:
mov eax, dword ptr [ebx + 8]
cmp dword ptr [eax + 054h], ecx
jne short loc_77c0c5
push dword ptr [esi + 030h]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 010h]
push 0
push 0
push 1
push dword ptr [ebp - 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
push esi
mov ecx, ebx
call near ptr ?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
jmp near ptr loc_77c1c5
loc_77c0c5:
cmp dword ptr [eax + 058h], ecx
jne near ptr loc_77c1d0
push dword ptr [esi + 030h]
mov ecx, dword ptr [ebx + 018h]
push dword ptr [esi + 02Ch]
mov eax, dword ptr [esi + 010h]
push 0
push 0
push dword ptr [ebp - 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 010h]
push dword ptr [esi + 014h]
lea eax, [ecx + eax*4]
push eax
mov ecx, ebx
call near ptr ?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z
test eax, eax
je short loc_77c139
xor eax, eax
cmp dword ptr [esi + 014h], eax
jbe near ptr loc_77c1d0
loc_77c11d:
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [ebp - 8]
mov edx, dword ptr [ebp - 014h]
add ecx, eax
inc dword ptr [ebp - 8]
inc eax
mov dword ptr [edx + edi*4], ecx
cmp eax, dword ptr [esi + 014h]
jb short loc_77c11d
jmp near ptr loc_77c1d0
loc_77c139:
mov eax, dword ptr [ebp - 028h]
mov eax, dword ptr [eax + 014h]
push dword ptr [eax + 018h]
push dword ptr [ebp + 8]
push offset aSInputParamete
push 0DAEh
push esi
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 018h
jmp short loc_77c1d0
loc_77c15b:
push edx
mov ecx, ebx
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_77c1bd
test byte ptr [esi + 01Ch], 010h
je short loc_77c1b5
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 8]
push 0
push 0
push dword ptr [ebp - 0Ch]
lea ecx, [edx + ecx*4]
push ecx
mov ecx, dword ptr [esi + 014h]
and ecx, 0FFFFFFh
or ecx, 010000000h
push ecx
push eax
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov eax, dword ptr [ebp + 010h]
loc_77c1b5:
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 010h], eax
jmp short loc_77c1d0
loc_77c1bd:
push edi
mov ecx, ebx
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
loc_77c1c5:
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
loc_77c1d0:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 014h]
lea eax, [ecx + eax*4]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 018h]
test eax, eax
jne near ptr loc_77bf97
mov edi, dword ptr [ebp + 0Ch]
loc_77c1ea:
mov esi, dword ptr [ebp - 014h]
xor eax, eax
cmp dword ptr [ebp + 018h], eax
je near ptr loc_77c3b8
cmp dword ptr [ebp - 8], eax
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp + 010h], eax
jbe short loc_77c242
loc_77c203:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + eax*4]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push 1
push eax
call dword ptr [edx + 8]
test eax, eax
jge short loc_77c22d
mov dword ptr [ebp - 028h], 1
loc_77c22d:
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [ebp - 8]
jb short loc_77c203
cmp dword ptr [ebp - 028h], 0
jne near ptr loc_77c40e
loc_77c242:
push ebx
push dword ptr [ebp - 8]
push esi
push offset ?CompareSemantic@CCompiler@D3DXShader@@KGHIIPBX@Z
call near ptr sub_7858e9
and dword ptr [ebp + 010h], 0
cmp dword ptr [ebp - 8], 0
je near ptr loc_77c3b8
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov dword ptr [ebp - 010h], eax
xor eax, eax
inc eax
cmp dword ptr [ebp - 8], eax
mov dword ptr [ebp - 018h], eax
jbe near ptr loc_77c3b8
loc_77c281:
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + eax*4]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 050h]
cmp ecx, dword ptr [eax + 050h]
jne short loc_77c2b0
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
jne short loc_77c2b0
inc dword ptr [ebp + 010h]
jmp short loc_77c2b3
loc_77c2b0:
mov dword ptr [ebp - 010h], eax
loc_77c2b3:
inc dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [ebp - 8]
jb short loc_77c281
cmp dword ptr [ebp + 010h], 0
je near ptr loc_77c3b8
mov esi, dword ptr [ebp + 010h]
shl esi, 2
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 020h], eax
je near ptr loc_77c7c0
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 024h], eax
je near ptr loc_77c7c0
mov eax, dword ptr [ebp - 014h]
mov esi, dword ptr [eax]
mov eax, dword ptr [ebx + 018h]
push dword ptr [eax + esi*4]
mov ecx, dword ptr [ebx + 8]
and dword ptr [ebp + 010h], 0
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebp - 024h]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 020h]
sub eax, ecx
mov dword ptr [ebp - 018h], 1
mov dword ptr [ebp - 028h], ecx
mov dword ptr [ebp - 0Ch], eax
loc_77c321:
mov ecx, dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ebp - 4], eax
shl eax, 2
push dword ptr [ecx + eax*1]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [ebp - 030h], eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 050h]
cmp ecx, dword ptr [eax + 050h]
jne short loc_77c37c
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
jne short loc_77c37c
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 030h]
mov ecx, dword ptr [ecx + eax*1]
mov eax, dword ptr [ebp - 028h]
mov edx, dword ptr [ebp - 0Ch]
inc dword ptr [ebp + 010h]
mov dword ptr [edx + eax*1], ecx
mov ecx, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + esi*4]
mov dword ptr [eax], ecx
add eax, 4
mov dword ptr [ebp - 028h], eax
jmp short loc_77c382
loc_77c37c:
mov esi, dword ptr [ebp - 4]
mov dword ptr [ebp - 010h], eax
loc_77c382:
inc dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [ebp - 8]
jb short loc_77c321
mov eax, dword ptr [ebp + 010h]
push 0
push 0
push dword ptr [ebp - 024h]
and eax, 0FFFFFFh
push dword ptr [ebp - 020h]
or eax, 010000000h
push eax
push edi
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
loc_77c3b8:
lea esi, [ebx + 038h]
mov eax, dword ptr [esi]
and dword ptr [esi], 0
push dword ptr [edi + 028h]
mov ecx, ebx
mov dword ptr [ebp + 010h], eax
mov dword ptr [edi + 038h], 1
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [esi]
mov dword ptr [esi], ecx
and dword ptr [edi + 038h], 0
cmp dword ptr [ebp - 4], 0
jl near ptr loc_77c554
xor esi, esi
cmp eax, esi
jne short loc_77c41a
cmp dword ptr [edi + 014h], esi
jbe short loc_77c41a
push dword ptr [ebp + 8]
push offset aSFunctionMustR
push 0DB3h
push edi
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
loc_77c40e:
mov dword ptr [ebp - 4], 080004005h
jmp near ptr loc_77c554
loc_77c41a:
cmp dword ptr [ebp + 018h], esi
je near ptr loc_77c512
mov eax, dword ptr [edi + 014h]
cmp eax, esi
je near ptr loc_77c53d
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ebx + 018h]
push esi
push esi
lea ecx, [edx + ecx*4]
push ecx
push ecx
and eax, 0FFFFFFh
or eax, 010000000h
push eax
push edi
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
cmp eax, esi
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebx + 018h]
push dword ptr [edi + 014h]
mov eax, dword ptr [edi + 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [edi + 020h]
mov ecx, ebx
call near ptr ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebx + 018h]
push 0
push dword ptr [edi + 030h]
push 1
push 0
push dword ptr [eax + 05Ch]
mov eax, dword ptr [edi + 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [edi + 020h]
mov ecx, ebx
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [edi + 010h]
push dword ptr [edi + 014h]
lea eax, [ecx + eax*4]
push eax
mov ecx, ebx
call near ptr ?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z
test eax, eax
je short loc_77c4f9
xor esi, esi
cmp dword ptr [edi + 014h], esi
jbe short loc_77c53d
loc_77c4c8:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebx + 018h]
add eax, esi
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push 1
push eax
call dword ptr [edx + 8]
test eax, eax
jge short loc_77c4f1
mov dword ptr [ebx + 034h], 1
loc_77c4f1:
inc esi
cmp esi, dword ptr [edi + 014h]
jb short loc_77c4c8
jmp short loc_77c53d
loc_77c4f9:
push dword ptr [ebp + 8]
push offset aSFunctionRetur
push 0DAFh
push edi
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
jmp short loc_77c53d
loc_77c512:
cmp dword ptr [ebp + 014h], esi
je short loc_77c53d
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [ebx + 018h]
mov edi, dword ptr [ebp + 014h]
shl ecx, 2
lea esi, [edx + eax*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebp + 0Ch]
loc_77c53d:
mov eax, dword ptr [ebp - 02Ch]
mov edi, dword ptr [edi + 024h]
test edi, edi
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 0Ch], eax
jne short loc_77c582
loc_77c550:
and dword ptr [ebp - 4], 0
loc_77c554:
push dword ptr [ebp - 01Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
push dword ptr [ebp - 020h]
call near ptr _ZdlPv
push dword ptr [ebp - 024h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 4]
add esp, 010h
jmp near ptr loc_77c7d1
loc_77c57f:
mov edi, dword ptr [ebp - 018h]
loc_77c582:
mov ecx, dword ptr [edi + 8]
mov edi, dword ptr [edi + 0Ch]
test edi, edi
mov dword ptr [ebp + 014h], ecx
mov dword ptr [ebp - 018h], edi
je short loc_77c5a5
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_77c5a5
cmp dword ptr [eax + 4], 0Bh
jne short loc_77c5a5
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 018h], eax
loc_77c5a5:
mov esi, dword ptr [ecx + 018h]
test byte ptr [esi + 01Ch], 020h
je near ptr loc_77c715
mov eax, dword ptr [ebp + 014h]
mov edi, dword ptr [eax + 014h]
and dword ptr [ebp + 0Ch], 0
add edi, 010h
cmp dword ptr [esi + 014h], 0
jbe short loc_77c5f6
loc_77c5c5:
mov eax, dword ptr [esi + 010h]
add eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebx + 018h]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_77c5eb
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + 04Ch]
cmp ecx, dword ptr [eax]
je near ptr loc_77c79f
loc_77c5eb:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [esi + 014h]
jb short loc_77c5c5
loc_77c5f6:
cmp dword ptr [ebp + 018h], 0
je near ptr loc_77c6ec
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 010h]
push 0
lea eax, [ecx + eax*4]
push 0
push eax
push eax
mov eax, dword ptr [esi + 014h]
and eax, 0FFFFFFh
or eax, 010000000h
push eax
push esi
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebx + 018h]
push dword ptr [esi + 014h]
mov eax, dword ptr [esi + 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebx + 018h]
push 0
push dword ptr [esi + 02Ch]
push 1
push 0
push dword ptr [eax + 05Ch]
mov eax, dword ptr [esi + 010h]
lea eax, [ecx + eax*4]
push eax
push dword ptr [esi + 020h]
mov ecx, ebx
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 010h]
push dword ptr [esi + 014h]
lea eax, [ecx + eax*4]
push eax
mov ecx, ebx
call near ptr ?IsFullySemantic@CCompiler@D3DXShader@@IAEHPAII@Z
test eax, eax
je short loc_77c6d0
xor edi, edi
cmp dword ptr [esi + 014h], edi
jbe short loc_77c715
loc_77c69f:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + 018h]
add eax, edi
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push 1
push eax
call dword ptr [edx + 8]
test eax, eax
jge short loc_77c6c8
mov dword ptr [ebx + 034h], 1
loc_77c6c8:
inc edi
cmp edi, dword ptr [esi + 014h]
jb short loc_77c69f
jmp short loc_77c715
loc_77c6d0:
push dword ptr [edi + 8]
push dword ptr [ebp + 8]
push offset aSOutputParamet
push 0DAFh
push esi
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 018h
jmp short loc_77c715
loc_77c6ec:
cmp dword ptr [ebp + 010h], 0
je near ptr loc_77c784
mov eax, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_77c777
push 0
push eax
mov ecx, ebx
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_77c554
loc_77c715:
cmp dword ptr [ebp + 018h], 0
je short loc_77c777
cmp dword ptr [ebp + 01Ch], 0
je short loc_77c727
test byte ptr [esi + 01Ch], 040h
jne short loc_77c777
loc_77c727:
test byte ptr [esi + 01Ch], 040h
je short loc_77c784
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ebp - 030h], eax
lea edi, [eax + 1]
loc_77c73c:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_77c73c
mov ecx, dword ptr [ebx]
sub eax, edi
lea edi, [eax + 2]
push edi
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
test eax, eax
mov dword ptr [ebp + 0Ch], eax
je short loc_77c7c0
push dword ptr [ebp - 030h]
push offset aS_2
push edi
push eax
call near ptr __snprintf
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebp + 0Ch]
add esp, 010h
mov dword ptr [eax + 018h], ecx
jmp short loc_77c784
loc_77c777:
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_77c784
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp + 010h], eax
loc_77c784:
cmp dword ptr [ebp - 018h], 0
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 014h]
lea eax, [ecx + eax*4]
mov dword ptr [ebp - 0Ch], eax
jne near ptr loc_77c57f
jmp near ptr loc_77c550
loc_77c79f:
push dword ptr [edi + 8]
push dword ptr [ebp + 8]
push offset aSOutputParam_0
push 0DB4h
push dword ptr [eax + 044h]
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 018h
jmp near ptr loc_77c554
loc_77c7c0:
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_77c554
loc_77c7cc:
mov eax, 080004005h
loc_77c7d1:
pop edi
pop esi
pop ebx
leave
ret 018h
.text ends
end
