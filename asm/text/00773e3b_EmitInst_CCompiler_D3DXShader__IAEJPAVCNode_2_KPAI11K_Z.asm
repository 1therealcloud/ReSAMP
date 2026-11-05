.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z:near
extern ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern ?GetInstruction@CBaseProgram@D3DXShader@@QAEPAVCInstruction@2@I@Z:near
extern ?GetOutputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern aInternalErrorA:byte
extern aInternalErrorR:byte
public ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
public loc_773e7b
public loc_773f19
public loc_773f53
public loc_773f6e
public loc_773f78
public loc_773f7f
public loc_773fa7
public loc_773fd4
public loc_773fde
public loc_773feb
public loc_773ff6
public loc_773ff9
public loc_774001
public loc_7740a0
public loc_7740b0
public loc_7740b4
public loc_77411f
public loc_774137
public loc_77413f
public loc_774142
public loc_77415e
public loc_774186
public loc_7741e1
public loc_7741fa
public loc_77422a
public loc_77425e
public loc_774271
public loc_77427d
public loc_77427f
public loc_774280
public loc_774286
.text segment byte public use32 'CODE'
?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push edi
mov edi, dword ptr [ebp + 0Ch]
cmp edi, 030000001h
mov ebx, ecx
mov dword ptr [ebp - 8], ebx
jne short loc_773e7b
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push 025000001h
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl near ptr loc_774280
xor eax, eax
jmp near ptr loc_774280
loc_773e7b:
cmp edi, 030000002h
push esi
jne near ptr loc_773f19
mov eax, dword ptr [ebx + 8]
test byte ptr [eax + 090h], 020h
jne near ptr loc_773f19
or eax, 0FFFFFFFFh
lea edi, [ebp - 014h]
stosd
stosd
mov edi, dword ptr [ebp + 01Ch]
and edi, 040h
push edi
push dword ptr [ebp + 018h]
lea eax, [ebp - 014h]
push dword ptr [ebp + 014h]
mov esi, 025000001h
push eax
push esi
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl near ptr loc_77427f
mov eax, dword ptr [ebp + 018h]
push edi
add eax, 4
push eax
mov eax, dword ptr [ebp + 014h]
add eax, 4
push eax
lea eax, [ebp - 010h]
push eax
push esi
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl near ptr loc_77427f
push dword ptr [ebp + 01Ch]
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp + 010h]
mov ecx, ebx
push 024000001h
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl near ptr loc_77427f
jmp near ptr loc_77427d
loc_773f19:
mov ecx, dword ptr [ebx + 8]
test byte ptr [ecx + 090h], 080h
je near ptr loc_7740b4
mov eax, edi
and eax, 0FF000000h
cmp eax, 020000000h
mov dword ptr [ebp - 0Ch], eax
je short loc_773f53
cmp eax, 021000000h
je short loc_773f53
cmp eax, 022000000h
je short loc_773f53
cmp eax, 023000000h
jne near ptr loc_7740b4
loc_773f53:
and edi, 0FFFFFFh
mov eax, edi
shl eax, 4
push eax
call near ptr _Znwj
pop ecx
mov ecx, eax
test ecx, ecx
mov dword ptr [ebp - 8], ecx
jne short loc_773f78
loc_773f6e:
mov eax, 08007000Eh
jmp near ptr loc_77427f
loc_773f78:
mov edx, edi
xor eax, eax
shl edx, 2
loc_773f7f:
mov dword ptr [ebp + eax*4 - 01Ch], ecx
inc eax
add ecx, edx
cmp eax, 4
jb short loc_773f7f
test edi, edi
jbe short loc_774001
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [ebp + 014h]
mov edx, dword ptr [ebp + 018h]
sub ecx, eax
mov dword ptr [ebp + 0Ch], ecx
mov ecx, dword ptr [ebp - 010h]
sub edx, eax
sub ecx, eax
mov dword ptr [ebp - 4], edi
loc_773fa7:
mov esi, dword ptr [ebp - 0Ch]
cmp esi, 020000000h
je short loc_773feb
cmp esi, 021000000h
je short loc_773fde
cmp esi, 022000000h
je short loc_773fd4
cmp esi, 023000000h
jne short loc_773ff9
mov esi, dword ptr [ebx + 020h]
mov dword ptr [eax], esi
mov esi, dword ptr [ebx + 024h]
jmp short loc_773ff6
loc_773fd4:
mov esi, dword ptr [ebx + 024h]
mov dword ptr [eax], esi
mov esi, dword ptr [ebx + 020h]
jmp short loc_773ff6
loc_773fde:
mov esi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [esi + eax*1]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + eax*1]
jmp short loc_773ff6
loc_773feb:
mov esi, dword ptr [edx + eax*1]
mov dword ptr [eax], esi
mov esi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [esi + eax*1]
loc_773ff6:
mov dword ptr [ecx + eax*1], esi
loc_773ff9:
add eax, 4
dec dword ptr [ebp - 4]
jne short loc_773fa7
loc_774001:
push edi
push dword ptr [ebp - 01Ch]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
test eax, eax
jl near ptr loc_7740b0
push edi
push dword ptr [ebp - 018h]
mov ecx, ebx
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
test eax, eax
jl near ptr loc_7740b0
mov eax, dword ptr [ebp + 01Ch]
and eax, 040h
push eax
push 0
push dword ptr [ebp + 018h]
mov esi, edi
push dword ptr [ebp - 01Ch]
mov dword ptr [ebp + 0Ch], eax
and esi, 0FFFFFFh
mov eax, esi
or eax, 011000000h
push eax
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl short loc_7740b0
push dword ptr [ebp + 0Ch]
mov eax, esi
push dword ptr [ebp - 01Ch]
or eax, 024000000h
push dword ptr [ebp + 014h]
mov ecx, ebx
push dword ptr [ebp - 018h]
push eax
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl short loc_7740b0
push dword ptr [ebp + 01Ch]
mov eax, dword ptr [ebp - 8]
lea eax, [eax + edi*8]
push eax
push dword ptr [ebp - 018h]
or esi, 050000000h
push dword ptr [ebp + 010h]
mov ecx, ebx
push esi
push dword ptr [ebp + 8]
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
jl short loc_7740b0
xor esi, esi
loc_7740a0:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
mov eax, esi
jmp near ptr loc_77427f
loc_7740b0:
mov esi, eax
jmp short loc_7740a0
loc_7740b4:
push -1
push -1
push edi
call near ptr ?AddInstruction@CBaseProgram@D3DXShader@@QAEIKII@Z
mov ecx, dword ptr [ebx + 8]
push eax
mov dword ptr [ebp - 0Ch], eax
call near ptr ?GetInstruction@CBaseProgram@D3DXShader@@QAEPAVCInstruction@2@I@Z
mov ebx, eax
xor esi, esi
cmp ebx, esi
je near ptr loc_773f6e
push esi
push esi
mov ecx, ebx
call near ptr ?GetOutputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
push esi
push esi
mov ecx, ebx
mov dword ptr [ebp - 4], eax
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
mov edx, dword ptr [ebx + 4]
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp + 014h]
mov ecx, eax
shl ecx, 2
mov dword ptr [ebp + 0Ch], ecx
sub edx, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp + 018h]
add edi, eax
mov ecx, edx
rep movsd
xor esi, esi
cmp dword ptr [ebx + 4], esi
jbe short loc_77413f
loc_77411f:
mov eax, dword ptr [ebx + 8]
mov edi, dword ptr [ebp - 8]
push dword ptr [eax + esi*4]
mov ecx, dword ptr [edi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_774137
inc dword ptr [eax + 040h]
loc_774137:
inc esi
cmp esi, dword ptr [ebx + 4]
jb short loc_77411f
jmp short loc_774142
loc_77413f:
mov edi, dword ptr [ebp - 8]
loc_774142:
and dword ptr [ebp + 0Ch], 0
cmp dword ptr [ebp - 4], 0
jbe near ptr loc_774271
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 014h]
sub eax, ecx
mov dword ptr [ebp + 018h], ecx
mov dword ptr [ebp - 010h], eax
loc_77415e:
and dword ptr [ebp + 014h], 0
cmp dword ptr [ebp + 010h], 0
je short loc_774186
mov eax, dword ptr [ebp + 018h]
mov eax, dword ptr [eax]
cmp eax, -1
je short loc_774186
mov ecx, dword ptr [edi + 8]
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
mov dword ptr [ebp + 014h], eax
je near ptr loc_774286
loc_774186:
mov ecx, dword ptr [edi + 8]
fldz
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [ecx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 8], eax
je near ptr loc_773f6e
mov ecx, dword ptr [edi + 8]
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov esi, eax
test esi, esi
je near ptr loc_773f6e
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [esi + 02Ch], eax
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [ebp - 8]
shl ecx, 2
cmp dword ptr [ebp + 010h], 0
mov dword ptr [ecx + edx*1], eax
je short loc_7741e1
mov edx, dword ptr [ebp + 018h]
mov dword ptr [edx], eax
loc_7741e1:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_7741fa
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [eax + 044h]
mov dword ptr [esi + 044h], edx
mov eax, dword ptr [eax + 048h]
mov dword ptr [esi + 048h], eax
loc_7741fa:
cmp dword ptr [esi + 01Ch], -1
je short loc_77422a
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + eax*1]
mov edx, dword ptr [edi + 018h]
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [edx + eax*4], ecx
cmp dword ptr [esi + 044h], 0
jne short loc_77422a
push dword ptr [ebp - 8]
push offset aInternalErrorA
push 0
push 0
push edi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 014h
loc_77422a:
mov ecx, ebx
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_77425e
mov ecx, dword ptr [ebp + 018h]
mov eax, dword ptr [ebp - 010h]
add eax, ecx
push dword ptr [eax]
mov ecx, dword ptr [edi + 8]
mov dword ptr [ebp + 014h], eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ecx]
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [eax + 018h]
or dword ptr [esi + 018h], ecx
fld qword ptr [eax + 010h]
fstp qword ptr [esi + 010h]
loc_77425e:
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 0Ch]
add dword ptr [ebp + 018h], 4
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_77415e
loc_774271:
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebx + 034h], eax
mov eax, dword ptr [edi + 030h]
mov dword ptr [ebx + 030h], eax
loc_77427d:
xor eax, eax
loc_77427f:
pop esi
loc_774280:
pop edi
pop ebx
leave
ret 018h
loc_774286:
push offset aInternalErrorR
push 0
push 0
push edi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
mov eax, 080004005h
jmp short loc_77427f
.text ends
end
