.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __store_num
public loc_82f0cb
public loc_82f0e4
public loc_82f0e9
public loc_82f0f9
public loc_82f105
public loc_82f11c
public loc_82f125
public loc_82f127
.text segment byte public use32 'CODE'
__store_num:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
mov esi, edx
xor edx, edx
cmp dword ptr [ebp + 8], edx
mov dword ptr [ebp - 4], edx
je short loc_82f0f9
cmp dword ptr [ecx], 1
mov esi, dword ptr [edi]
jbe short loc_82f0e4
loc_82f0cb:
push 0Ah
cdq
pop ebx
idiv ebx
add dl, 030h
mov byte ptr [esi], dl
inc esi
dec dword ptr [ecx]
test eax, eax
mov edx, dword ptr [ecx]
jle short loc_82f0e4
cmp edx, 1
ja short loc_82f0cb
loc_82f0e4:
mov eax, dword ptr [edi]
mov dword ptr [edi], esi
dec esi
loc_82f0e9:
mov dl, byte ptr [eax]
mov cl, byte ptr [esi]
mov byte ptr [esi], dl
dec esi
mov byte ptr [eax], cl
inc eax
cmp eax, esi
jb short loc_82f0e9
jmp short loc_82f127
loc_82f0f9:
cmp esi, dword ptr [ecx]
jae short loc_82f125
dec esi
lea edx, [esi + 1]
test edx, edx
je short loc_82f11c
loc_82f105:
push 0Ah
cdq
pop ebx
idiv ebx
mov ebx, dword ptr [edi]
add dl, 030h
inc dword ptr [ebp - 4]
mov byte ptr [esi + ebx*1], dl
dec esi
cmp esi, -1
jne short loc_82f105
loc_82f11c:
mov eax, dword ptr [ebp - 4]
add dword ptr [edi], eax
sub dword ptr [ecx], eax
jmp short loc_82f127
loc_82f125:
mov dword ptr [ecx], edx
loc_82f127:
pop esi
pop ebx
leave
ret
.text ends
end
