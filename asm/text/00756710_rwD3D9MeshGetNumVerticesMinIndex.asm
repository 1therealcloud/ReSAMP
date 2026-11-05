.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwD3D9MeshGetNumVerticesMinIndex
public loc_756723
public loc_756731
public loc_756737
public loc_75674f
.text segment byte public use32 'CODE'
__rwD3D9MeshGetNumVerticesMinIndex:
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je short loc_75674f
push esi
mov esi, dword ptr [esp + 0Ch]
or ecx, 0FFFFFFFFh
xor edx, edx
loc_756723:
mov ax, word ptr [esi]
and eax, 0FFFFh
cmp ecx, eax
jb short loc_756731
mov ecx, eax
loc_756731:
cmp edx, eax
ja short loc_756737
mov edx, eax
loc_756737:
add esi, 2
dec edi
jne short loc_756723
mov eax, dword ptr [esp + 014h]
sub edx, ecx
inc edx
pop esi
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 014h]
pop edi
mov dword ptr [edx], ecx
ret
loc_75674f:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
pop edi
mov dword ptr [eax], 0
mov dword ptr [ecx], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
