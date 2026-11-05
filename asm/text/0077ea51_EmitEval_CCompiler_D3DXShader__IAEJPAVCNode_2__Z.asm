.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z:near
extern ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z:near
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z:near
extern _ZdlPv:near
extern _Znwj:near
public ?EmitEval@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
public loc_77ea68
public loc_77ea8f
public loc_77eadd
public loc_77eaf7
public loc_77eaff
public loc_77eb1e
public loc_77eb34
public loc_77eb37
.text segment byte public use32 'CODE'
?EmitEval@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 4], 0Ch
push esi
mov esi, ecx
je short loc_77ea68
xor eax, eax
jmp near ptr loc_77eb37
loc_77ea68:
push ebx
push edi
mov edi, dword ptr [eax + 018h]
imul edi, dword ptr [eax + 014h]
mov eax, edi
shl eax, 2
push eax
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
jne short loc_77ea8f
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_77eb1e
loc_77ea8f:
push edi
push ebx
mov ecx, esi
call near ptr ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_77eb1e
push ebx
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_77eb1e
push 0
push 0
push ebx
mov eax, edi
and eax, 0FFFFFFh
push ebx
or eax, 010000000h
push eax
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr ?EmitInst@CCompiler@D3DXShader@@IAEJPAVCNode@2@KPAI11K@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_77eb1e
and dword ptr [ebp - 4], 0
test edi, edi
jbe short loc_77eaff
loc_77eadd:
mov eax, dword ptr [ebp - 4]
push dword ptr [ebx + eax*4]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_77eaf7
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 05Ch]
mov dword ptr [eax], ecx
loc_77eaf7:
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], edi
jb short loc_77eadd
loc_77eaff:
mov eax, dword ptr [esi + 8]
push 0
push 0
push 1
push 1
push dword ptr [eax + 05Ch]
mov eax, dword ptr [ebp + 8]
push ebx
push dword ptr [eax + 010h]
mov ecx, esi
call near ptr ?Vectorize@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH00@Z
mov dword ptr [ebp - 4], eax
loc_77eb1e:
push ebx
call near ptr _ZdlPv
cmp dword ptr [esi + 034h], 0
pop ecx
pop edi
pop ebx
je short loc_77eb34
mov dword ptr [ebp - 4], 080004005h
loc_77eb34:
mov eax, dword ptr [ebp - 4]
loc_77eb37:
pop esi
leave
ret 4
.text ends
end
