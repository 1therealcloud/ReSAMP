.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b61c4c:byte
public _sub_4E49B0
public loc_4e49c2
public loc_4e49cf
.text segment byte public use32 'CODE'
_sub_4E49B0:
push esi
mov si, word ptr [esp + 8]
xor eax, eax
mov ecx, offset unk_b61c4c
mov edx, 5
loc_4e49c2:
cmp word ptr [ecx - 014h], 0
je short loc_4e49cf
cmp word ptr [ecx], si
jne short loc_4e49cf
inc eax
loc_4e49cf:
add ecx, 01Ch
dec edx
jne short loc_4e49c2
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
