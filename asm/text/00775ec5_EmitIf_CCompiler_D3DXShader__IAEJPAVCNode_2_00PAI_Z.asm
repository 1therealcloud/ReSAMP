.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:near
extern ?EmitLerp@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI111I@Z:near
extern ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern aAsymetricRetur:byte
public ?EmitIf@CCompiler@D3DXShader@@IAEJPAVCNode@2@00PAI@Z
public loc_775f27
public loc_775f6b
public loc_775f6e
public loc_775f7a
public loc_775f7f
public loc_775f86
public loc_775f89
public loc_775f90
public loc_776104
public loc_77610c
public loc_776157
public loc_776177
public loc_7761c2
public loc_7761ca
public loc_776215
public loc_776235
public loc_776252
public loc_776255
public loc_776291
public loc_7762a0
public loc_7762ad
public loc_7762be
public loc_7762e7
public loc_776325
public loc_77634a
public loc_776374
public loc_77639a
public loc_7763a2
public loc_7763d2
public loc_7763eb
public loc_776434
public loc_77643a
public loc_77644d
public loc_77644f
public loc_776474
public loc_776479
.text segment byte public use32 'CODE'
?EmitIf@CCompiler@D3DXShader@@IAEJPAVCNode@2@00PAI@Z:
push ebp
mov ebp, esp
sub esp, 060h
xor eax, eax
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
cmp edi, eax
mov ebx, ecx
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 038h], eax
mov dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ebp - 048h], eax
mov dword ptr [ebp - 034h], eax
mov dword ptr [ebp - 8], eax
je short loc_775f27
cmp dword ptr [edi + 4], 0Ch
jne short loc_775f27
mov esi, dword ptr [edi + 018h]
imul esi, dword ptr [edi + 014h]
mov eax, esi
shl eax, 3
push eax
mov dword ptr [ebp - 8], esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 03Ch], eax
je near ptr loc_776474
mov dword ptr [ebp - 018h], eax
lea eax, [eax + esi*4]
mov dword ptr [ebp - 01Ch], eax
loc_775f27:
lea eax, [ebp - 028h]
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
lea eax, [ebp - 050h]
push eax
push dword ptr [ebp - 028h]
mov ecx, ebx
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
mov ecx, ebx
jl short loc_775f90
fldz
fcomp qword ptr [ebp - 050h]
fnstsw ax
test ah, 044h
jnp short loc_775f6e
cmp dword ptr [ebp - 8], 0
je short loc_775f6b
push dword ptr [ebp - 018h]
push edi
jmp short loc_775f7a
loc_775f6b:
push edi
jmp short loc_775f89
loc_775f6e:
cmp dword ptr [ebp - 8], 0
je short loc_775f86
push dword ptr [ebp - 01Ch]
push dword ptr [ebp + 010h]
loc_775f7a:
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
loc_775f7f:
mov esi, eax
jmp near ptr loc_776479
loc_775f86:
push dword ptr [ebp + 010h]
loc_775f89:
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
jmp short loc_775f7f
loc_775f90:
or eax, 0FFFFFFFFh
push 0
push 0
mov dword ptr [ebp - 040h], eax
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 044h], eax
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 040h]
push eax
mov edi, 011000001h
push edi
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
push 4
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 020h]
push eax
push 021000001h
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
push 8
push 0
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 02Ch]
push eax
push edi
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
mov edi, 02000017h
push edi
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 02Ch]
push eax
lea eax, [ebp - 024h]
push eax
push 022000001h
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
push edi
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 02Ch]
push eax
lea eax, [ebp - 044h]
push eax
push 023000001h
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
mov eax, dword ptr [ebx + 4]
mov eax, dword ptr [eax + 018h]
mov esi, eax
shl esi, 2
push esi
mov dword ptr [ebp - 4], eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 014h], eax
je near ptr loc_776474
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_776474
push esi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_776474
mov edi, dword ptr [ebp - 014h]
mov ecx, esi
mov esi, dword ptr [ebx + 018h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
cmp dword ptr [ebp + 0Ch], 0
rep movsb
je near ptr loc_776157
lea edi, [ebx + 02Ch]
mov eax, dword ptr [edi]
push 02000017h
mov dword ptr [ebp - 048h], eax
lea eax, [ebp - 024h]
push eax
push edi
push edi
push 025000001h
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
cmp dword ptr [ebp - 8], 0
mov ecx, ebx
je short loc_776104
push dword ptr [ebp - 018h]
push dword ptr [ebp + 0Ch]
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
jmp short loc_77610c
loc_776104:
push dword ptr [ebp + 0Ch]
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
loc_77610c:
mov esi, eax
test esi, esi
jl near ptr loc_776479
mov eax, dword ptr [ebp - 048h]
mov esi, dword ptr [ebx + 018h]
mov dword ptr [edi], eax
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 0Ch]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 018h]
mov esi, dword ptr [ebp - 014h]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 038h]
and dword ptr [ebx + 038h], 0
mov dword ptr [ebp - 048h], eax
jmp short loc_776177
loc_776157:
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [ebp - 4]
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 0Ch]
shl ecx, 2
mov dword ptr [ebp - 018h], eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_776177:
cmp dword ptr [ebp + 010h], 0
je near ptr loc_776215
lea edi, [ebx + 02Ch]
mov eax, dword ptr [edi]
push 02000017h
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp - 044h]
push eax
push edi
push edi
push 025000001h
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
cmp dword ptr [ebp - 8], 0
mov ecx, ebx
je short loc_7761c2
push dword ptr [ebp - 01Ch]
push dword ptr [ebp + 010h]
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
jmp short loc_7761ca
loc_7761c2:
push dword ptr [ebp + 010h]
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
loc_7761ca:
mov esi, eax
test esi, esi
jl near ptr loc_776479
mov eax, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebx + 018h]
mov dword ptr [edi], eax
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 010h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 018h]
mov esi, dword ptr [ebp - 014h]
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 038h]
and dword ptr [ebx + 038h], 0
mov dword ptr [ebp - 034h], eax
jmp short loc_776235
loc_776215:
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 4]
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 010h]
shl ecx, 2
mov dword ptr [ebp - 01Ch], eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_776235:
mov esi, dword ptr [ebp - 8]
and dword ptr [ebp + 010h], 0
cmp dword ptr [ebp - 4], 0
mov dword ptr [ebp + 0Ch], esi
jbe short loc_7762be
mov edi, dword ptr [ebp - 0Ch]
mov esi, dword ptr [ebp - 010h]
sub esi, edi
mov dword ptr [ebp - 030h], esi
jmp short loc_776255
loc_776252:
mov esi, dword ptr [ebp - 030h]
loc_776255:
mov eax, dword ptr [edi]
add esi, edi
cmp eax, dword ptr [esi]
je short loc_7762ad
cmp eax, -1
je short loc_7762a0
mov ecx, dword ptr [ebx + 8]
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx + 04Ch]
cmp edx, dword ptr [eax]
je short loc_7762a0
mov eax, dword ptr [esi]
cmp eax, -1
je short loc_776291
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + 04Ch]
cmp ecx, dword ptr [eax]
je short loc_776291
inc dword ptr [ebp + 0Ch]
jmp short loc_7762ad
loc_776291:
mov eax, dword ptr [edi]
mov edx, dword ptr [ebp + 010h]
mov dword ptr [esi], eax
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ecx + edx*4], eax
jmp short loc_7762ad
loc_7762a0:
mov esi, dword ptr [esi]
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [edi], esi
mov eax, dword ptr [ebx + 018h]
mov dword ptr [eax + ecx*4], esi
loc_7762ad:
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
add edi, 4
cmp eax, dword ptr [ebp - 4]
jb short loc_776252
mov esi, dword ptr [ebp + 0Ch]
loc_7762be:
test esi, esi
je near ptr loc_77643a
mov eax, esi
shl eax, 4
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 038h], eax
je near ptr loc_776474
mov ecx, dword ptr [ebp - 038h]
mov edx, esi
xor eax, eax
shl edx, 2
loc_7762e7:
mov dword ptr [ebp + eax*4 - 060h], ecx
inc eax
add ecx, edx
cmp eax, 4
jb short loc_7762e7
mov edi, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 05Ch]
xor esi, esi
test edi, edi
jbe short loc_77634a
mov eax, dword ptr [ebp - 018h]
mov edx, dword ptr [ebp - 060h]
sub edx, eax
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [ebp - 01Ch]
sub edx, eax
mov dword ptr [ebp - 01Ch], edx
mov edx, dword ptr [ebp - 058h]
mov dword ptr [ebp + 010h], ecx
sub dword ptr [ebp + 010h], eax
sub edx, eax
mov dword ptr [ebp - 04Ch], edx
mov dword ptr [ebp - 030h], edi
mov esi, edi
loc_776325:
mov edx, dword ptr [ebp - 024h]
mov edi, dword ptr [ebp - 018h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [eax]
mov edi, dword ptr [ebp + 010h]
mov dword ptr [edi + eax*1], edx
mov edx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [edx + eax*1]
mov edi, dword ptr [ebp - 04Ch]
mov dword ptr [edi + eax*1], edx
add eax, 4
dec dword ptr [ebp - 030h]
jne short loc_776325
loc_77634a:
cmp dword ptr [ebp - 4], 0
jbe short loc_7763a2
mov edx, dword ptr [ebp - 010h]
mov edi, dword ptr [ebp - 058h]
lea eax, [ecx + esi*4]
mov esi, dword ptr [ebp - 060h]
sub esi, ecx
mov dword ptr [ebp - 04Ch], esi
mov esi, dword ptr [ebp - 0Ch]
sub esi, edx
sub edi, ecx
mov dword ptr [ebp - 01Ch], edi
mov edi, dword ptr [ebp - 4]
mov dword ptr [ebp + 010h], esi
mov dword ptr [ebp - 030h], edi
loc_776374:
mov edi, dword ptr [esi + edx*1]
cmp edi, dword ptr [edx]
je short loc_77639a
mov esi, dword ptr [ebp - 024h]
mov edi, dword ptr [ebp - 04Ch]
mov dword ptr [edi + eax*1], esi
mov esi, dword ptr [ebp + 010h]
mov esi, dword ptr [esi + edx*1]
mov edi, dword ptr [ebp - 01Ch]
mov dword ptr [eax], esi
mov esi, dword ptr [edx]
mov dword ptr [edi + eax*1], esi
mov esi, dword ptr [ebp + 010h]
add eax, 4
loc_77639a:
add edx, 4
dec dword ptr [ebp - 030h]
jne short loc_776374
loc_7763a2:
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 060h]
push ecx
push dword ptr [ebp - 058h]
mov ecx, ebx
push dword ptr [ebp - 054h]
push dword ptr [ebp + 8]
call near ptr ?EmitLerp@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI111I@Z
mov esi, eax
test esi, esi
jl near ptr loc_776479
mov edi, dword ptr [ebp + 014h]
test edi, edi
je short loc_7763d2
mov ecx, dword ptr [ebp - 8]
mov esi, dword ptr [ebp - 054h]
rep movsd
loc_7763d2:
xor edi, edi
cmp dword ptr [ebp - 4], edi
jbe short loc_77643a
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 054h]
lea esi, [eax + ecx*4]
mov ecx, dword ptr [ebp - 010h]
sub ecx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 030h], ecx
loc_7763eb:
mov eax, dword ptr [ebp - 0Ch]
lea eax, [eax + edi*4]
mov edx, dword ptr [eax]
cmp edx, dword ptr [ecx + eax*1]
je short loc_776434
mov eax, dword ptr [ebx + 018h]
push dword ptr [eax + edi*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
push dword ptr [esi]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [ebp + 010h], eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
push dword ptr [ebp + 010h]
mov ecx, eax
mov dword ptr [ebp + 0Ch], ecx
call near ptr ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
mov ecx, dword ptr [esi]
mov eax, dword ptr [ebx + 018h]
mov dword ptr [eax + edi*4], ecx
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 030h]
mov dword ptr [eax + 01Ch], edi
add esi, 4
loc_776434:
inc edi
cmp edi, dword ptr [ebp - 4]
jb short loc_7763eb
loc_77643a:
mov ecx, dword ptr [ebp - 048h]
xor esi, esi
cmp ecx, esi
je short loc_77644d
cmp dword ptr [ebp - 034h], esi
je short loc_77644d
xor eax, eax
inc eax
jmp short loc_77644f
loc_77644d:
xor eax, eax
loc_77644f:
cmp ecx, dword ptr [ebp - 034h]
mov dword ptr [ebx + 038h], eax
je short loc_776479
push offset aAsymetricRetur
push 0DACh
push dword ptr [ebp + 8]
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
mov esi, 080004001h
jmp short loc_776479
loc_776474:
mov esi, 08007000Eh
loc_776479:
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
push dword ptr [ebp - 038h]
call near ptr _ZdlPv
push dword ptr [ebp - 03Ch]
call near ptr _ZdlPv
add esp, 014h
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 010h
.text ends
end
