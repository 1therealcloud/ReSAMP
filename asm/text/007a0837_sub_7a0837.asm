.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a0837
public loc_7a0854
public loc_7a0865
public loc_7a0881
public loc_7a089c
public loc_7a08a2
public loc_7a08ab
.text segment byte public use32 'CODE'
sub_7a0837:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 01Ch]
and dword ptr [ebp - 4], 0
and dword ptr [eax], 0
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, dword ptr [ebp + 010h]
jae short loc_7a08ab
push ebx
push esi
push edi
loc_7a0854:
mov edx, dword ptr [ebp + 8]
mov edi, dword ptr [edx + ecx*4]
xor ebx, ebx
cmp edi, ebx
je short loc_7a08a2
cmp dword ptr [edi + 4], ebx
jbe short loc_7a08a2
loc_7a0865:
mov edx, dword ptr [edi + 8]
mov esi, dword ptr [edx + ebx*4]
cmp esi, dword ptr [ebp + 014h]
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx + 014h]
mov edx, dword ptr [edx + esi*4]
je short loc_7a0881
mov esi, dword ptr [ebp + 014h]
cmp dword ptr [edx + 024h], esi
jne short loc_7a089c
loc_7a0881:
mov esi, dword ptr [ebp + 018h]
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 8], esi
mov esi, dword ptr [ebp + 018h]
mov esi, dword ptr [esi + 0Ch]
mov dword ptr [edx + 0Ch], esi
mov dword ptr [ebp - 4], ecx
mov dword ptr [eax], 1
loc_7a089c:
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_7a0865
loc_7a08a2:
inc ecx
cmp ecx, dword ptr [ebp + 010h]
jb short loc_7a0854
pop edi
pop esi
pop ebx
loc_7a08ab:
mov eax, dword ptr [ebp - 4]
leave
ret 018h
.text ends
end
