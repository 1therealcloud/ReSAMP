.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d9f60
public loc_7d9f8f
public loc_7d9fc6
public loc_7d9fce
public loc_7d9ff3
public loc_7da00a
public loc_7da045
public loc_7da05e
public loc_7da06c
.text segment byte public use32 'CODE'
sub_7d9f60:
push ecx
mov edx, dword ptr [esp + 8]
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
mov al, byte ptr [edx + 8]
mov ebx, dword ptr [edx]
push esi
cmp al, 2
push edi
mov dword ptr [esp + 010h], ebx
mov cl, 8
jne short loc_7d9ff3
test ebp, ebp
je short loc_7d9ff3
cmp byte ptr [edx + 9], cl
jne short loc_7d9ff3
mov ecx, dword ptr [esp + 01Ch]
test ebx, ebx
mov edi, ecx
jbe short loc_7d9fce
loc_7d9f8f:
xor eax, eax
xor edx, edx
mov al, byte ptr [ecx]
mov dl, byte ptr [ecx + 1]
inc ecx
mov esi, edx
inc ecx
xor edx, edx
and eax, 0F8h
and esi, 0F8h
mov dl, byte ptr [ecx]
inc ecx
shl eax, 5
or eax, esi
sar edx, 3
shl eax, 2
and edx, 01Fh
or eax, edx
inc edi
dec ebx
mov al, byte ptr [eax + ebp*1]
mov byte ptr [edi - 1], al
jne short loc_7d9f8f
loc_7d9fc6:
mov ebx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 018h]
loc_7d9fce:
mov al, byte ptr [edx + 9]
pop edi
mov byte ptr [edx + 0Bh], al
and eax, 0FFh
imul eax, ebx
add eax, 7
pop esi
shr eax, 3
pop ebp
mov byte ptr [edx + 8], 3
mov byte ptr [edx + 0Ah], 1
mov dword ptr [edx + 4], eax
pop ebx
pop ecx
ret
loc_7d9ff3:
cmp al, 6
jne short loc_7da045
test ebp, ebp
je short loc_7da045
cmp byte ptr [edx + 9], cl
jne short loc_7da045
mov ecx, dword ptr [esp + 01Ch]
test ebx, ebx
mov edi, ecx
jbe short loc_7d9fce
loc_7da00a:
xor eax, eax
xor edx, edx
mov al, byte ptr [ecx]
mov dl, byte ptr [ecx + 1]
inc ecx
mov esi, edx
inc ecx
xor edx, edx
and eax, 0F8h
and esi, 0F8h
mov dl, byte ptr [ecx]
add ecx, 2
shl eax, 5
or eax, esi
sar edx, 3
shl eax, 2
and edx, 01Fh
or eax, edx
inc edi
dec ebx
mov al, byte ptr [eax + ebp*1]
mov byte ptr [edi - 1], al
jne short loc_7da00a
jmp short loc_7d9fc6
loc_7da045:
cmp al, 3
jne short loc_7da06c
mov esi, dword ptr [esp + 024h]
test esi, esi
je short loc_7da06c
cmp byte ptr [edx + 9], cl
jne short loc_7da06c
mov eax, dword ptr [esp + 01Ch]
test ebx, ebx
jbe short loc_7da06c
loc_7da05e:
xor ecx, ecx
mov cl, byte ptr [eax]
inc eax
dec ebx
mov dl, byte ptr [ecx + esi*1]
mov byte ptr [eax - 1], dl
jne short loc_7da05e
loc_7da06c:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
