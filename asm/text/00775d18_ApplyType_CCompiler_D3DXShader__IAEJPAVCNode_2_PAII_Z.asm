.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetTypeFlags@CCompiler@D3DXShader@@IAEIPAVCNode@2@PAK@Z:near
extern _ZdlPv:near
extern _Znwj:near
public ?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z
public loc_775d40
public loc_775d57
public loc_775d71
public loc_775d7c
.text segment byte public use32 'CODE'
?ApplyType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAII@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 010h]
mov eax, ebx
shl eax, 2
push esi
push eax
mov dword ptr [ebp - 4], ecx
call near ptr _Znwj
mov esi, eax
test esi, esi
pop ecx
mov dword ptr [ebp + 010h], esi
jne short loc_775d40
mov eax, 08007000Eh
jmp short loc_775d7c
loc_775d40:
mov ecx, dword ptr [ebp - 4]
push esi
push dword ptr [ebp + 8]
call near ptr ?GetTypeFlags@CCompiler@D3DXShader@@IAEIPAVCNode@2@PAK@Z
test ebx, ebx
jbe short loc_775d71
push edi
mov edi, dword ptr [ebp + 0Ch]
sub edi, dword ptr [ebp + 010h]
loc_775d57:
mov eax, dword ptr [ebp - 4]
push dword ptr [edi + esi*1]
mov ecx, dword ptr [eax + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [esi]
or dword ptr [eax + 018h], ecx
add esi, 4
dec ebx
jne short loc_775d57
pop edi
loc_775d71:
push dword ptr [ebp + 010h]
call near ptr _ZdlPv
pop ecx
xor eax, eax
loc_775d7c:
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
