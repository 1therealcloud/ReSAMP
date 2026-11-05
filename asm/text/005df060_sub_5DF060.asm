.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DF060
public loc_5df082
.text segment byte public use32 'CODE'
_sub_5DF060:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 036h
je short loc_5df082
cmp eax, 037h
je short loc_5df082
cmp eax, 03Fh
je short loc_5df082
cmp eax, 03Bh
je short loc_5df082
cmp eax, 03Dh
je short loc_5df082
mov al, 1
ret
loc_5df082:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
