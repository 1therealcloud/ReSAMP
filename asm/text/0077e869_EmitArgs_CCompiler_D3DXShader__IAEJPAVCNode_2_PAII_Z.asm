.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern aInternalErro_2:byte
extern unk_872618:byte
public ?EmitArgs@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
public loc_77e892
public loc_77e894
public loc_77e8bc
public loc_77e8c7
public loc_77e8f7
public loc_77e90b
public loc_77e914
public loc_77e92d
public loc_77e946
public loc_77e958
public loc_77e961
public loc_77e968
public loc_77e973
public loc_77e975
public loc_77e97c
public loc_77e9b0
public loc_77e9c2
public loc_77e9c7
public loc_77e9dc
public loc_77e9e3
public loc_77e9e5
public loc_77e9fe
public loc_77ea17
public loc_77ea40
public loc_77ea46
public loc_77ea4d
.text segment byte public use32 'CODE'
?EmitArgs@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z:
push ebp
mov ebp, esp
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
xor edx, edx
cmp ebx, edx
push edi
mov esi, ecx
jne short loc_77e8c7
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, edx
je near ptr loc_77ea4d
xor edi, edi
cmp dword ptr [ebp + 010h], edx
jbe near ptr loc_77ea4d
jmp short loc_77e894
loc_77e892:
xor edx, edx
loc_77e894:
mov ecx, dword ptr [esi + 8]
fldz
push ecx
push ecx
fstp qword ptr [esp]
push edx
push edx
push dword ptr [ecx + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [ebx + edi*4], eax
mov ecx, dword ptr [esi + 8]
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_77e8bc
or dword ptr [eax + 01Ch], 0FFFFFFFFh
loc_77e8bc:
inc edi
cmp edi, dword ptr [ebp + 010h]
jb short loc_77e892
jmp near ptr loc_77ea4d
loc_77e8c7:
mov eax, dword ptr [ebx + 4]
cmp eax, 0Dh
jne near ptr loc_77e9b0
mov edi, dword ptr [ebp + 0Ch]
cmp edi, edx
je near ptr loc_77ea4d
mov eax, dword ptr [ebx + 010h]
cmp eax, 6
jne short loc_77e92d
xor eax, eax
cmp dword ptr [ebx + 018h], -1
jne short loc_77e90b
cmp dword ptr [ebp + 010h], edx
jbe near ptr loc_77ea4d
loc_77e8f7:
mov ecx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [edi + eax*4], ecx
inc eax
cmp eax, dword ptr [ebp + 010h]
jb short loc_77e8f7
jmp near ptr loc_77ea4d
loc_77e90b:
cmp dword ptr [ebp + 010h], edx
jbe near ptr loc_77ea4d
loc_77e914:
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [esi + 018h]
add ecx, eax
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [edi + eax*4], ecx
inc eax
cmp eax, dword ptr [ebp + 010h]
jb short loc_77e914
jmp near ptr loc_77ea4d
loc_77e92d:
sub eax, edx
fldz
mov dword ptr [ebp + 0Ch], edx
je short loc_77e968
dec eax
je short loc_77e961
dec eax
je short loc_77e946
dec eax
jne short loc_77e97c
fstp st(0)
fld qword ptr [ebx + 018h]
jmp short loc_77e97c
loc_77e946:
mov eax, dword ptr [ebx + 018h]
fstp st(0)
test eax, eax
fild dword ptr [ebx + 018h]
jge short loc_77e958
fadd qword ptr ds:[unk_872618]
loc_77e958:
mov dword ptr [ebp + 0Ch], 2
jmp short loc_77e97c
loc_77e961:
fstp st(0)
fild dword ptr [ebx + 018h]
jmp short loc_77e958
loc_77e968:
cmp dword ptr [ebx + 018h], edx
fstp st(0)
je short loc_77e973
fld1
jmp short loc_77e975
loc_77e973:
fldz
loc_77e975:
mov dword ptr [ebp + 0Ch], 02000017h
loc_77e97c:
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push edx
push edx
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [edi], eax
mov ecx, dword ptr [esi + 8]
push eax
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je near ptr loc_77ea4d
mov ecx, dword ptr [ebp + 0Ch]
or dword ptr [eax + 018h], ecx
or dword ptr [eax + 01Ch], 0FFFFFFFFh
jmp near ptr loc_77ea4d
loc_77e9b0:
cmp eax, 0Ch
jne short loc_77e9c2
push dword ptr [ebp + 0Ch]
mov ecx, esi
push ebx
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
jmp short loc_77e9dc
loc_77e9c2:
cmp eax, 1
je short loc_77e9e5
loc_77e9c7:
push offset aInternalErro_2
push edx
push edx
push esi
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
mov eax, 080004005h
loc_77e9dc:
pop edi
pop esi
pop ebx
pop ebp
ret 0Ch
loc_77e9e3:
xor edx, edx
loc_77e9e5:
mov eax, dword ptr [ebx + 8]
cmp eax, edx
je short loc_77e9c7
cmp dword ptr [eax + 4], 0Dh
jne short loc_77ea17
xor edi, edi
inc edi
cmp dword ptr [eax + 010h], 6
jne short loc_77e9fe
mov edi, dword ptr [eax + 01Ch]
loc_77e9fe:
push edi
push dword ptr [ebp + 0Ch]
mov ecx, esi
push eax
call near ptr ?EmitArgs@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
test eax, eax
jl short loc_77e9dc
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_77ea46
jmp short loc_77ea40
loc_77ea17:
cmp eax, edx
je short loc_77e9c7
cmp dword ptr [eax + 4], 0Ch
jne short loc_77e9c7
push dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + 018h]
imul edi, dword ptr [eax + 014h]
push eax
mov ecx, esi
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
jl short loc_77e9dc
cmp dword ptr [ebp + 0Ch], 0
je short loc_77ea46
mov eax, dword ptr [ebp + 0Ch]
loc_77ea40:
lea eax, [eax + edi*4]
mov dword ptr [ebp + 0Ch], eax
loc_77ea46:
mov ebx, dword ptr [ebx + 0Ch]
test ebx, ebx
jne short loc_77e9e3
loc_77ea4d:
xor eax, eax
jmp short loc_77e9dc
.text ends
end
