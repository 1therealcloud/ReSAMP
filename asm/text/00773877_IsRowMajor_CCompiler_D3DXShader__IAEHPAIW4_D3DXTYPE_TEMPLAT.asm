.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
public ?IsRowMajor@CCompiler@D3DXShader@@IAEHPAIW4_D3DXTYPE_TEMPLATE@2@II@Z
public loc_773897
public loc_7738bb
public loc_7738c3
public loc_7738eb
public loc_7738fb
public loc_773942
public loc_773956
public loc_773958
public loc_77395a
.text segment byte public use32 'CODE'
?IsRowMajor@CCompiler@D3DXShader@@IAEHPAIW4_D3DXTYPE_TEMPLATE@2@II@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
cmp dword ptr [ebp + 0Ch], 2
push edi
mov edi, ecx
mov dword ptr [ebp - 0Ch], edi
je short loc_773897
xor eax, eax
cmp dword ptr [ebp + 010h], 1
sete al
jmp near ptr loc_77395a
loc_773897:
mov eax, dword ptr [ebp + 010h]
imul eax, dword ptr [ebp + 014h]
test eax, eax
je near ptr loc_77395a
mov ecx, dword ptr [edi + 8]
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push dword ptr [ebx]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov esi, eax
test esi, esi
jne short loc_7738c3
loc_7738bb:
xor eax, eax
inc eax
jmp near ptr loc_773958
loc_7738c3:
push dword ptr [esi]
mov ecx, dword ptr [edi + 8]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test eax, eax
je short loc_7738bb
test byte ptr [eax + 4], 020h
je short loc_7738bb
mov eax, dword ptr [ebp + 010h]
and dword ptr [ebp + 0Ch], 0
lea edi, [eax + 3]
shr edi, 2
test eax, eax
jbe short loc_773956
mov dword ptr [ebp - 8], ebx
loc_7738eb:
xor eax, eax
cmp dword ptr [ebp + 014h], eax
mov dword ptr [ebp - 4], eax
jbe short loc_773942
mov ebx, dword ptr [ebp - 8]
mov dword ptr [ebp + 8], eax
loc_7738fb:
mov eax, dword ptr [ebp - 0Ch]
push dword ptr [ebx]
mov ecx, dword ptr [eax + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_7738bb
mov ecx, dword ptr [esi]
cmp ecx, dword ptr [eax]
jne short loc_7738bb
mov ecx, dword ptr [ebp + 0Ch]
shr ecx, 2
add ecx, dword ptr [esi + 8]
add ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [eax + 8]
jne short loc_7738bb
mov ecx, dword ptr [ebp + 0Ch]
and ecx, 3
add ecx, dword ptr [esi + 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
jne short loc_7738bb
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp + 8], edi
add ebx, 4
cmp eax, dword ptr [ebp + 014h]
jb short loc_7738fb
loc_773942:
mov eax, dword ptr [ebp + 014h]
inc dword ptr [ebp + 0Ch]
shl eax, 2
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp + 010h]
jb short loc_7738eb
loc_773956:
xor eax, eax
loc_773958:
pop esi
pop ebx
loc_77395a:
pop edi
leave
ret 010h
.text ends
end
