.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_509950
public loc_50995e
.text segment byte public use32 'CODE'
_sub_509950:
mov al, byte ptr [ecx + 010h]
cmp al, 2
je short loc_50995e
cmp al, 3
je short loc_50995e
xor eax, eax
ret
loc_50995e:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
