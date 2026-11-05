.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __store_number
public loc_82f084
public loc_82f09d
public loc_82f0a2
.text segment byte public use32 'CODE'
__store_number:
cmp dword ptr [esi], 1
mov ecx, dword ptr [edi]
push ebx
jbe short loc_82f09d
loc_82f084:
push 0Ah
cdq
pop ebx
idiv ebx
add dl, 030h
mov byte ptr [ecx], dl
inc ecx
dec dword ptr [esi]
test eax, eax
mov edx, dword ptr [esi]
jle short loc_82f09d
cmp edx, 1
ja short loc_82f084
loc_82f09d:
mov eax, dword ptr [edi]
mov dword ptr [edi], ecx
dec ecx
loc_82f0a2:
mov bl, byte ptr [eax]
mov dl, byte ptr [ecx]
mov byte ptr [ecx], bl
dec ecx
mov byte ptr [eax], dl
inc eax
cmp eax, ecx
jb short loc_82f0a2
pop ebx
ret
.text ends
end
