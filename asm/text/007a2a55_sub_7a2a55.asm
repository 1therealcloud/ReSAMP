.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a2a55
public loc_7a2a6f
public loc_7a2aaa
public loc_7a2ac5
public loc_7a2adb
public loc_7a2ae3
public loc_7a2aef
public loc_7a2b03
public loc_7a2b0c
public loc_7a2b0f
public loc_7a2b15
public loc_7a2b27
public loc_7a2b37
public loc_7a2b39
public loc_7a2b40
.text segment byte public use32 'CODE'
sub_7a2a55:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
push esi
push edi
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 8], eax
jbe near ptr loc_7a2b37
loc_7a2a6f:
mov ecx, dword ptr [ebp + 8]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
mov dword ptr [ebp - 010h], ecx
je near ptr loc_7a2b27
mov eax, dword ptr [ecx + 0Ch]
cmp eax, dword ptr [ebp + 014h]
jb near ptr loc_7a2b27
xor eax, eax
cmp dword ptr [ebp + 014h], eax
mov dword ptr [ebp - 4], 1
mov dword ptr [ebp - 014h], eax
jbe near ptr loc_7a2b40
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx + 014h]
mov dword ptr [ebp - 0Ch], edx
loc_7a2aaa:
mov edx, dword ptr [ebp + 010h]
mov edx, dword ptr [edx + eax*4]
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax + edx*4]
xor ebx, ebx
cmp dword ptr [ebp + 018h], ebx
je short loc_7a2adb
cmp ebx, dword ptr [ecx + 0Ch]
jae short loc_7a2b0f
mov esi, dword ptr [ecx + 010h]
loc_7a2ac5:
mov eax, dword ptr [esi]
cmp eax, edx
je short loc_7a2b0c
cmp eax, dword ptr [edi + 024h]
je short loc_7a2b0c
inc ebx
add esi, 4
cmp ebx, dword ptr [ecx + 0Ch]
jb short loc_7a2ac5
jmp short loc_7a2b0c
loc_7a2adb:
cmp ebx, dword ptr [ecx + 0Ch]
jae short loc_7a2b0f
mov esi, dword ptr [ecx + 010h]
loc_7a2ae3:
mov eax, dword ptr [esi]
cmp eax, edx
jne short loc_7a2aef
cmp dword ptr [edi + 020h], 0
je short loc_7a2b0c
loc_7a2aef:
cmp eax, dword ptr [edi + 024h]
jne short loc_7a2b03
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 020h], 0
mov ecx, dword ptr [ebp - 010h]
je short loc_7a2b0c
loc_7a2b03:
inc ebx
add esi, 4
cmp ebx, dword ptr [ecx + 0Ch]
jb short loc_7a2ae3
loc_7a2b0c:
cmp ebx, dword ptr [ecx + 0Ch]
loc_7a2b0f:
jne short loc_7a2b15
and dword ptr [ebp - 4], 0
loc_7a2b15:
mov eax, dword ptr [ebp - 014h]
inc eax
cmp eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 014h], eax
jb short loc_7a2aaa
cmp dword ptr [ebp - 4], 0
jne short loc_7a2b40
loc_7a2b27:
mov eax, dword ptr [ebp - 8]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 8], eax
jb near ptr loc_7a2a6f
loc_7a2b37:
xor eax, eax
loc_7a2b39:
pop edi
pop esi
pop ebx
leave
ret 014h
loc_7a2b40:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [eax + ecx*4]
jmp short loc_7a2b39
.text ends
end
