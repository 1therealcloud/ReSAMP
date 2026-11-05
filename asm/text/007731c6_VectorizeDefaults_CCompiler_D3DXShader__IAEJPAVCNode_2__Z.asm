.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
extern _Znwj:near
public ?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z
public loc_7731ee
public loc_77320d
public loc_773213
public loc_773230
public loc_773257
public loc_773259
public loc_773294
public loc_7732a4
public loc_7732a6
.text segment byte public use32 'CODE'
?VectorizeDefaults@CCompiler@D3DXShader@@IAEJPAVCNode@2@@Z:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
xor ebp, ebp
cmp dword ptr [esi + 028h], ebp
push edi
mov ebx, ecx
je near ptr loc_7732a4
cmp dword ptr [esi + 038h], ebp
jne near ptr loc_7732a4
xor edi, edi
cmp dword ptr [esi + 014h], ebp
mov dword ptr [esi + 034h], ebp
jbe short loc_773213
loc_7731ee:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + 018h]
add eax, edi
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov eax, dword ptr [eax + 054h]
inc eax
cmp dword ptr [esi + 034h], eax
jae short loc_77320d
mov dword ptr [esi + 034h], eax
loc_77320d:
inc edi
cmp edi, dword ptr [esi + 014h]
jb short loc_7731ee
loc_773213:
mov eax, dword ptr [esi + 034h]
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
cmp edi, ebp
pop ecx
mov dword ptr [esi + 038h], edi
jne short loc_773230
mov eax, 08007000Eh
jmp short loc_7732a6
loc_773230:
mov ecx, dword ptr [esi + 034h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [esi + 014h], ebp
mov eax, dword ptr [esi + 028h]
mov edi, dword ptr [eax + 020h]
mov dword ptr [esp + 014h], ebp
jbe short loc_7732a4
jmp short loc_773259
loc_773257:
xor ebp, ebp
loc_773259:
cmp edi, ebp
je short loc_7732a4
mov eax, dword ptr [esi + 010h]
add eax, dword ptr [esp + 014h]
mov ecx, dword ptr [ebx + 018h]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
mov ecx, dword ptr [ebx + 8]
mov ebp, eax
push dword ptr [ebp]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test byte ptr [eax + 4], 040h
jne short loc_773294
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [ebp + 054h]
mov edx, dword ptr [esi + 038h]
add eax, 010h
mov dword ptr [edx + ecx*4], eax
loc_773294:
inc dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
cmp eax, dword ptr [esi + 014h]
mov edi, dword ptr [edi + 0Ch]
jb short loc_773257
loc_7732a4:
xor eax, eax
loc_7732a6:
pop edi
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
