.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3DXFindShaderComment@16
public loc_7656ed
public loc_7656f8
public loc_765709
public loc_765744
public loc_76574c
public loc_765783
public loc_765790
public loc_765792
public loc_765794
public loc_765799
public loc_7657ab
public loc_7657b0
public loc_7657b8
public loc_7657c0
.text segment byte public use32 'CODE'
_D3DXFindShaderComment@16:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_7656ed
and dword ptr [eax], 0
loc_7656ed:
push ebx
mov ebx, dword ptr [ebp + 014h]
test ebx, ebx
je short loc_7656f8
and dword ptr [ebx], 0
loc_7656f8:
mov edx, dword ptr [ebp + 8]
test edx, edx
jne short loc_765709
mov eax, 08876086Ch
jmp near ptr loc_765794
loc_765709:
push esi
push edi
mov edi, dword ptr [edx]
mov eax, edi
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 046580000h
je short loc_765744
cmp eax, 054580000h
je short loc_765744
cmp eax, 07FFE0000h
je short loc_765744
cmp eax, 07FFF0000h
je short loc_765744
cmp eax, 0FFFE0000h
je short loc_765744
cmp eax, ecx
je short loc_765744
mov eax, 088760B59h
jmp short loc_765792
loc_765744:
lea ecx, [edx + 4]
mov edx, 0FFFFh
loc_76574c:
mov eax, dword ptr [ecx]
test eax, eax
js short loc_7657b8
mov esi, eax
and esi, edx
cmp esi, edx
je short loc_7657c0
cmp esi, 0FFFEh
jne short loc_765799
shr eax, 010h
and eax, 07FFFh
cmp eax, 1
jbe short loc_7657ab
mov esi, dword ptr [ebp + 0Ch]
cmp esi, dword ptr [ecx + 4]
jne short loc_7657ab
mov edx, dword ptr [ebp + 010h]
test edx, edx
je short loc_765783
add ecx, 8
mov dword ptr [edx], ecx
loc_765783:
test ebx, ebx
je short loc_765790
lea eax, [eax*4 - 4]
mov dword ptr [ebx], eax
loc_765790:
xor eax, eax
loc_765792:
pop edi
pop esi
loc_765794:
pop ebx
pop ebp
ret 010h
loc_765799:
mov ebx, edi
and ebx, edx
cmp ebx, 0200h
jb short loc_7657b0
shr eax, 018h
and eax, 0Fh
loc_7657ab:
lea ecx, [ecx + eax*4]
jmp short loc_7657b8
loc_7657b0:
cmp esi, 051h
jne short loc_7657b8
add ecx, 014h
loc_7657b8:
mov ebx, dword ptr [ebp + 014h]
add ecx, 4
jmp short loc_76574c
loc_7657c0:
xor eax, eax
inc eax
jmp short loc_765792
.text ends
end
