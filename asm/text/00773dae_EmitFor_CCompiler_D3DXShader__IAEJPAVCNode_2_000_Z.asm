.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z:near
extern ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:near
extern ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z:near
public ?EmitFor@CCompiler@D3DXShader@@IAEJPAVCNode@2@000@Z
public loc_773dcb
public loc_773e2c
public loc_773e31
public loc_773e32
public loc_773e37
.text segment byte public use32 'CODE'
?EmitFor@CCompiler@D3DXShader@@IAEJPAVCNode@2@000@Z:
push ebp
mov ebp, esp
push ecx
push ecx
push esi
push dword ptr [ebp + 8]
mov esi, ecx
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
test eax, eax
jl short loc_773e32
cmp dword ptr [ebp + 0Ch], 0
push edi
je short loc_773e2c
xor edi, edi
loc_773dcb:
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 0Ch]
mov ecx, esi
call near ptr ?EmitExpression@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAI@Z
test eax, eax
jl short loc_773e31
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr ?EvalArg@CCompiler@D3DXShader@@IAEJIPAN@Z
test eax, eax
jl short loc_773e2c
fldz
fcomp qword ptr [ebp - 8]
fnstsw ax
test ah, 044h
jnp short loc_773e37
push dword ptr [ebp + 014h]
mov ecx, esi
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
test eax, eax
jl short loc_773e31
cmp dword ptr [esi + 038h], 0
jne short loc_773e37
push dword ptr [ebp + 010h]
mov ecx, esi
call near ptr ?EmitStatement@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
test eax, eax
jl short loc_773e31
cmp dword ptr [esi + 038h], 0
jne short loc_773e37
inc edi
cmp edi, 0400h
jb short loc_773dcb
loc_773e2c:
mov eax, 080004001h
loc_773e31:
pop edi
loc_773e32:
pop esi
leave
ret 010h
loc_773e37:
xor eax, eax
jmp short loc_773e31
.text ends
end
