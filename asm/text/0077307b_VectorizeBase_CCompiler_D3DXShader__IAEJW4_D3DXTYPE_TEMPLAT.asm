.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
public ?VectorizeBase@CCompiler@D3DXShader@@IAEJW4_D3DXTYPE_TEMPLATE@2@IIKPAII1PAVCNode@2@1@Z
public loc_7730b8
public loc_7730e0
public loc_7730e6
public loc_7730fc
public loc_773118
public loc_773125
public loc_773132
public loc_77313d
public loc_77317f
public loc_77318e
public loc_7731a7
public loc_7731b5
public loc_7731be
public loc_7731c0
.text segment byte public use32 'CODE'
?VectorizeBase@CCompiler@D3DXShader@@IAEJW4_D3DXTYPE_TEMPLATE@2@IIKPAII1PAVCNode@2@1@Z:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 010h]
imul eax, esi
test eax, eax
push edi
mov dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 020h], eax
je near ptr loc_7731b5
cmp dword ptr [ebp + 8], 2
jne short loc_7730e0
test byte ptr [ebp + 015h], 4
jne short loc_7730e0
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 0Ch], esi
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [ebp + 010h], eax
mov esi, eax
loc_7730b8:
push dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ecx + 8]
add esi, 3
shr esi, 2
mov edi, esi
imul edi, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 01Ch], edi
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
test eax, eax
jne short loc_7730e6
mov eax, 080004005h
jmp near ptr loc_7731c0
loc_7730e0:
and dword ptr [ebp - 0Ch], 0
jmp short loc_7730b8
loc_7730e6:
test byte ptr [eax + 4], 020h
push ebx
mov ebx, dword ptr [eax + 010h]
lea ecx, [ebx + edi*1]
mov dword ptr [ebp - 014h], ebx
mov dword ptr [eax + 010h], ecx
je short loc_7730fc
mov dword ptr [eax + 8], ecx
loc_7730fc:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
jbe near ptr loc_7731a7
mov ecx, dword ptr [ebp + 018h]
and dword ptr [ebp - 8], 0
and dword ptr [ebp - 4], 0
mov dword ptr [ebp + 014h], ecx
mov dword ptr [ebp - 018h], eax
loc_773118:
xor edi, edi
cmp dword ptr [ebp + 010h], edi
jbe short loc_77318e
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp + 8], eax
loc_773125:
cmp dword ptr [ebp - 0Ch], 0
je short loc_773132
mov eax, dword ptr [ebp + 8]
push dword ptr [eax]
jmp short loc_77313d
loc_773132:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 018h]
add eax, edi
push dword ptr [ecx + eax*4]
loc_77313d:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + 8]
call near ptr ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
test eax, eax
je short loc_77317f
mov ecx, dword ptr [ebp + 01Ch]
mov dword ptr [eax], ecx
mov ecx, edi
shr ecx, 2
add ecx, dword ptr [ebp - 8]
mov edx, edi
add ecx, ebx
mov ebx, dword ptr [ebp + 024h]
mov dword ptr [eax + 8], ecx
sub ecx, dword ptr [ebp - 014h]
mov dword ptr [eax + 04Ch], ebx
mov ebx, dword ptr [ebp + 020h]
and edx, 3
mov dword ptr [eax + 0Ch], edx
mov ebx, dword ptr [ebx]
lea ecx, [ebx + ecx*4]
mov ebx, dword ptr [ebp - 014h]
add ecx, edx
mov dword ptr [eax + 054h], ecx
loc_77317f:
mov eax, dword ptr [ebp + 0Ch]
shl eax, 2
add dword ptr [ebp + 8], eax
inc edi
cmp edi, dword ptr [ebp + 010h]
jb short loc_773125
loc_77318e:
mov eax, dword ptr [ebp + 010h]
add dword ptr [ebp + 014h], 4
add dword ptr [ebp - 4], eax
add dword ptr [ebp - 8], esi
dec dword ptr [ebp - 018h]
jne near ptr loc_773118
mov edi, dword ptr [ebp - 01Ch]
loc_7731a7:
mov eax, dword ptr [ebp + 020h]
mov ecx, edi
shl ecx, 2
add dword ptr [eax], ecx
mov eax, dword ptr [ebp - 020h]
pop ebx
loc_7731b5:
mov ecx, dword ptr [ebp + 028h]
test ecx, ecx
je short loc_7731be
mov dword ptr [ecx], eax
loc_7731be:
xor eax, eax
loc_7731c0:
pop edi
pop esi
leave
ret 024h
.text ends
end
