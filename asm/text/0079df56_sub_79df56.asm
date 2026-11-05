.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dcf90:byte
public sub_79df56
public loc_79df72
public loc_79df7b
public loc_79df89
public loc_79dfa1
public loc_79dfa3
public loc_79dfaa
.text segment byte public use32 'CODE'
sub_79df56:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp + 010h], 0
push ebx
push esi
push edi
jbe short loc_79dfa1
mov edi, dword ptr [ebp + 8]
sub edi, dword ptr [ebp + 0Ch]
mov ecx, offset unk_8dcf90
loc_79df72:
mov eax, dword ptr [ebp + 0Ch]
xor esi, esi
push 4
inc esi
pop edx
loc_79df7b:
mov ebx, dword ptr [edi + eax*1]
cmp ebx, dword ptr [ecx]
je short loc_79df89
cmp dword ptr [eax], -1
je short loc_79df89
xor esi, esi
loc_79df89:
add ecx, 4
add eax, 4
dec edx
jne short loc_79df7b
test esi, esi
jne short loc_79dfaa
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp + 010h]
jb short loc_79df72
loc_79dfa1:
xor eax, eax
loc_79dfa3:
pop edi
pop esi
pop ebx
leave
ret 0Ch
loc_79dfaa:
xor eax, eax
inc eax
jmp short loc_79dfa3
.text ends
end
