.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d6d60
public loc_4d6d78
public loc_4d6d7f
.text segment byte public use32 'CODE'
sub_4d6d60:
mov eax, dword ptr [ecx + 8]
xor edx, edx
cmp eax, edx
je short loc_4d6d78
cmp eax, 1
je short loc_4d6d78
cmp eax, 2
je short loc_4d6d78
cmp eax, 3
jne short loc_4d6d7f
loc_4d6d78:
mov dword ptr [ecx + 8], 4
loc_4d6d7f:
or eax, 0FFFFFFFFh
mov dword ptr [ecx + 0Ch], eax
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], dl
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], edx
mov byte ptr [ecx + 2], dl
mov byte ptr [ecx + 3], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
