.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern aInternalErr_11:byte
extern sub_7899a1:near
public sub_79f86a
public loc_79f885
public loc_79f89f
public loc_79f8e1
public loc_79f902
public loc_79f93c
public loc_79f93e
public loc_79f946
public loc_79f955
public loc_79f965
public loc_79f967
public loc_79f96e
public loc_79f975
.text segment byte public use32 'CODE'
sub_79f86a:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
mov ebx, ecx
xor ecx, ecx
xor eax, eax
cmp dword ptr [ebp + 0Ch], ecx
push esi
push edi
mov dword ptr [ebp - 0Ch], eax
jbe near ptr loc_79f965
loc_79f885:
mov edx, dword ptr [ebp + 8]
mov edi, dword ptr [edx + eax*4]
cmp edi, ecx
je near ptr loc_79f955
cmp dword ptr [edi + 4], ecx
mov dword ptr [ebp - 8], ecx
jbe near ptr loc_79f955
loc_79f89f:
mov esi, dword ptr [ebp - 8]
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [edx + esi*4]
mov eax, dword ptr [ebx + 014h]
mov esi, dword ptr [eax + edx*4]
mov edx, dword ptr [esi]
cmp edx, dword ptr [ebx + 058h]
jne near ptr loc_79f946
cmp dword ptr [esi + 020h], ecx
je near ptr loc_79f946
mov edx, dword ptr [esi + 050h]
and edx, 0FFh
cmp edx, dword ptr [ebp + 010h]
jne short loc_79f946
movzx edx, byte ptr [esi + 051h]
cmp dword ptr [ebp + 014h], edx
jne short loc_79f946
cmp dword ptr [ebp + 018h], ecx
mov dword ptr [ebp - 4], ecx
jbe short loc_79f93e
loc_79f8e1:
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, dword ptr [edx + 0Ch]
je short loc_79f902
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp + 018h]
jb short loc_79f8e1
jmp short loc_79f93c
loc_79f902:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push ecx
push 0
push dword ptr [ebx + 060h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
je short loc_79f96e
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [esi + 020h]
mov ecx, dword ptr [ecx + eax*4]
mov esi, dword ptr [ebp - 4]
mov dword ptr [ecx + 020h], edx
mov edx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [edx + esi*4]
mov dword ptr [ecx + 024h], edx
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ebp - 8]
mov dword ptr [ecx + edx*4], eax
loc_79f93c:
xor ecx, ecx
loc_79f93e:
mov eax, dword ptr [ebp + 018h]
cmp dword ptr [ebp - 4], eax
je short loc_79f975
loc_79f946:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [edi + 4]
jb near ptr loc_79f89f
loc_79f955:
mov eax, dword ptr [ebp - 0Ch]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], eax
jb near ptr loc_79f885
loc_79f965:
xor eax, eax
loc_79f967:
pop edi
pop esi
pop ebx
leave
ret 018h
loc_79f96e:
mov eax, 08007000Eh
jmp short loc_79f967
loc_79f975:
push offset aInternalErr_11
push 012C2h
push ecx
push ebx
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_79f967
.text ends
end
