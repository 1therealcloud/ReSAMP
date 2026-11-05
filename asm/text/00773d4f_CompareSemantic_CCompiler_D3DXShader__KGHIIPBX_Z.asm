.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
public ?CompareSemantic@CCompiler@D3DXShader@@KGHIIPBX@Z
public loc_773d86
public loc_773d8b
public loc_773d8d
public loc_773d92
public loc_773da7
.text segment byte public use32 'CODE'
?CompareSemantic@CCompiler@D3DXShader@@KGHIIPBX@Z:
push ebp
mov ebp, esp
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
mov esi, dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 8]
push edi
push dword ptr [eax + ebx*4]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebp + 0Ch]
mov edi, eax
mov eax, dword ptr [esi + 018h]
push dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [edi + 050h]
mov edx, dword ptr [eax + 050h]
cmp ecx, edx
jae short loc_773d8b
loc_773d86:
or eax, 0FFFFFFFFh
jmp short loc_773da7
loc_773d8b:
jbe short loc_773d92
loc_773d8d:
xor eax, eax
inc eax
jmp short loc_773da7
loc_773d92:
mov edi, dword ptr [edi + 0Ch]
mov eax, dword ptr [eax + 0Ch]
cmp edi, eax
jb short loc_773d86
ja short loc_773d8d
cmp dword ptr [ebp + 0Ch], ebx
ja short loc_773d86
sbb eax, eax
neg eax
loc_773da7:
pop edi
pop esi
pop ebx
pop ebp
ret 0Ch
.text ends
end
