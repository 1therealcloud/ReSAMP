.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1730
public loc_7d175d
public loc_7d176f
public loc_7d177e
public loc_7d1790
public loc_7d17a6
public loc_7d17c4
public loc_7d17d4
public loc_7d17f0
.text segment byte public use32 'CODE'
sub_7d1730:
mov eax, dword ptr [esp + 4]
push esi
mov dl, byte ptr [eax + 8]
test dl, 2
je near ptr loc_7d17f0
mov ecx, dword ptr [eax]
mov al, byte ptr [eax + 9]
cmp al, 8
jne short loc_7d1790
cmp dl, 2
jne short loc_7d176f
mov eax, dword ptr [esp + 0Ch]
test ecx, ecx
jbe near ptr loc_7d17f0
mov esi, ecx
loc_7d175d:
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 2]
mov byte ptr [eax], cl
mov byte ptr [eax + 2], dl
add eax, 3
dec esi
jne short loc_7d175d
pop esi
ret
loc_7d176f:
cmp dl, 6
jne short loc_7d17f0
mov eax, dword ptr [esp + 0Ch]
test ecx, ecx
jbe short loc_7d17f0
mov esi, ecx
loc_7d177e:
mov dl, byte ptr [eax]
mov cl, byte ptr [eax + 2]
mov byte ptr [eax], cl
mov byte ptr [eax + 2], dl
add eax, 4
dec esi
jne short loc_7d177e
pop esi
ret
loc_7d1790:
cmp al, 010h
jne short loc_7d17f0
cmp dl, 2
jne short loc_7d17c4
test ecx, ecx
jbe short loc_7d17f0
mov edx, dword ptr [esp + 0Ch]
mov esi, ecx
lea eax, [edx + 1]
loc_7d17a6:
mov cl, byte ptr [eax - 1]
mov dl, byte ptr [eax + 3]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [eax + 4]
mov byte ptr [eax + 3], cl
mov cl, byte ptr [eax]
mov byte ptr [eax], dl
mov byte ptr [eax + 4], cl
add eax, 6
dec esi
jne short loc_7d17a6
pop esi
ret
loc_7d17c4:
cmp dl, 6
jne short loc_7d17f0
test ecx, ecx
jbe short loc_7d17f0
mov eax, dword ptr [esp + 0Ch]
mov esi, ecx
inc eax
loc_7d17d4:
mov cl, byte ptr [eax - 1]
mov dl, byte ptr [eax + 3]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [eax + 4]
mov byte ptr [eax + 3], cl
mov cl, byte ptr [eax]
mov byte ptr [eax], dl
mov byte ptr [eax + 4], cl
add eax, 8
dec esi
jne short loc_7d17d4
loc_7d17f0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
