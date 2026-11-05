.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
public ?IsColumnMajor@CCompiler@D3DXShader@@IAEHPAIW4_D3DXTYPE_TEMPLATE@2@II@Z
public loc_773980
public loc_7739a6
public loc_7739ae
public loc_7739db
public loc_7739e9
public loc_773a2e
public loc_773a44
public loc_773a46
public loc_773a48
.text segment byte public use32 'CODE'
?IsColumnMajor@CCompiler@D3DXShader@@IAEHPAIW4_D3DXTYPE_TEMPLATE@2@II@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
cmp dword ptr [ebp + 0Ch], 2
push esi
mov esi, ecx
mov dword ptr [ebp - 0Ch], esi
je short loc_773980
xor eax, eax
inc eax
cmp eax, dword ptr [ebp + 010h]
sbb eax, eax
neg eax
jmp near ptr loc_773a48
loc_773980:
mov eax, dword ptr [ebp + 010h]
push ebx
mov ebx, dword ptr [ebp + 014h]
imul eax, ebx
test eax, eax
push edi
je near ptr loc_773a44
mov eax, dword ptr [ebp + 8]
push dword ptr [eax]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov edi, eax
test edi, edi
jne short loc_7739ae
loc_7739a6:
xor eax, eax
inc eax
jmp near ptr loc_773a46
loc_7739ae:
push dword ptr [edi]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test eax, eax
je short loc_7739a6
test byte ptr [eax + 4], 020h
je short loc_7739a6
lea esi, [ebx + 3]
xor eax, eax
shr esi, 2
cmp dword ptr [ebp + 010h], eax
mov dword ptr [ebp - 8], eax
jbe short loc_773a44
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp + 014h], eax
loc_7739db:
and dword ptr [ebp + 8], 0
test ebx, ebx
jbe short loc_773a2e
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp + 0Ch], eax
loc_7739e9:
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax]
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_7739a6
mov ecx, dword ptr [edi]
cmp ecx, dword ptr [eax]
jne short loc_7739a6
mov ecx, dword ptr [ebp + 8]
shr ecx, 2
add ecx, dword ptr [edi + 8]
add ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [eax + 8]
jne short loc_7739a6
mov ecx, dword ptr [ebp + 8]
and ecx, 3
add ecx, dword ptr [edi + 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
jne short loc_7739a6
inc dword ptr [ebp + 8]
add dword ptr [ebp + 0Ch], 4
cmp dword ptr [ebp + 8], ebx
jb short loc_7739e9
loc_773a2e:
inc dword ptr [ebp - 8]
add dword ptr [ebp - 4], esi
mov eax, ebx
shl eax, 2
add dword ptr [ebp + 014h], eax
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebp + 010h]
jb short loc_7739db
loc_773a44:
xor eax, eax
loc_773a46:
pop edi
pop ebx
loc_773a48:
pop esi
leave
ret 010h
.text ends
end
