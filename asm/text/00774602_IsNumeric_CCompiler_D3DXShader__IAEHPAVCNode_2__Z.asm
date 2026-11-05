.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern aInternalErrorU:byte
public ?IsNumeric@CCompiler@D3DXShader@@IAEHPAVCNode@2@@Z
public loc_77460a
public loc_774629
public loc_77463d
public loc_774642
public loc_774647
public loc_77464c
public loc_774651
public loc_774665
public loc_774671
public loc_774673
.text segment byte public use32 'CODE'
?IsNumeric@CCompiler@D3DXShader@@IAEHPAVCNode@2@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebx, ecx
loc_77460a:
test esi, esi
je short loc_77464c
mov eax, dword ptr [esi + 4]
cmp eax, 1
jne short loc_774629
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr ?IsNumeric@CCompiler@D3DXShader@@IAEHPAVCNode@2@@Z
test eax, eax
je short loc_774671
mov esi, dword ptr [esi + 0Ch]
jmp short loc_77460a
loc_774629:
sub eax, 5
je short loc_774647
dec eax
dec eax
je short loc_77463d
dec eax
je short loc_774665
dec eax
dec eax
je short loc_774642
dec eax
dec eax
jne short loc_774651
loc_77463d:
mov esi, dword ptr [esi + 010h]
jmp short loc_77460a
loc_774642:
mov esi, dword ptr [esi + 020h]
jmp short loc_77460a
loc_774647:
mov esi, dword ptr [esi + 018h]
jmp short loc_77460a
loc_77464c:
xor eax, eax
inc eax
jmp short loc_774673
loc_774651:
push offset aInternalErrorU
push 0
push 0
push ebx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
jmp short loc_774671
loc_774665:
mov esi, dword ptr [esi + 010h]
test esi, esi
jl short loc_774671
cmp esi, 2
jle short loc_77464c
loc_774671:
xor eax, eax
loc_774673:
pop esi
pop ebx
ret 4
.text ends
end
