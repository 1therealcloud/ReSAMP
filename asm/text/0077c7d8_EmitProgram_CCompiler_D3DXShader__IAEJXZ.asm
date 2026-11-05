.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?Initialize@CProgram@D3DXShader@@QAEJPAVCNode@2@PAVCTErrors@2@KK@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern unk_862d10:byte
public ?EmitProgram@CCompiler@D3DXShader@@IAEJXZ
public loc_77c806
public loc_77c849
public loc_77c8cb
public loc_77c8cd
.text segment byte public use32 'CODE'
?EmitProgram@CCompiler@D3DXShader@@IAEJXZ:
push ebx
push ebp
push esi
mov esi, ecx
mov ebx, dword ptr [esi + 4]
xor ebp, ebp
cmp ebx, ebp
push edi
je near ptr loc_77c8cb
cmp dword ptr [ebx + 4], 3
jne near ptr loc_77c8cb
mov ecx, dword ptr [esi + 8]
cmp ecx, ebp
jne short loc_77c806
mov eax, 080004005h
jmp near ptr loc_77c8cd
loc_77c806:
push dword ptr [esi + 014h]
mov eax, dword ptr [esi]
push dword ptr [esi + 010h]
add eax, 4
push eax
push ebx
call near ptr ?Initialize@CProgram@D3DXShader@@QAEJPAVCNode@2@PAVCTErrors@2@KK@Z
cmp eax, ebp
jl near ptr loc_77c8cd
push dword ptr [esi + 018h]
call near ptr _ZdlPv
mov eax, dword ptr [ebx + 018h]
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
cmp edi, ebp
pop ecx
pop ecx
mov dword ptr [esi + 018h], edi
jne short loc_77c849
mov eax, 08007000Eh
jmp near ptr loc_77c8cd
loc_77c849:
mov ecx, dword ptr [ebx + 018h]
fld1
shl ecx, 2
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebp
push ebp
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fldz
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebp
push ebp
mov dword ptr [esi + 020h], eax
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
fld qword ptr ds:[unk_862d10]
mov ecx, dword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push ebp
push ebp
mov dword ptr [esi + 024h], eax
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [esi + 020h]
mov dword ptr [esi + 02Ch], eax
push dword ptr [ebx + 01Ch]
mov ecx, esi
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
cmp eax, ebp
jl short loc_77c8cd
mov eax, dword ptr [esi + 034h]
neg eax
sbb eax, eax
and eax, 080004005h
jmp short loc_77c8cd
loc_77c8cb:
xor eax, eax
loc_77c8cd:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
