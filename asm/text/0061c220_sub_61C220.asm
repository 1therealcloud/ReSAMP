.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61C220
public loc_61c23a
.text segment byte public use32 'CODE'
_sub_61C220:
mov al, byte ptr [ecx + 0Bh]
test al, al
je short loc_61c23a
mov cl, byte ptr [ecx + 010h]
cmp cl, 2
je short loc_61c23a
cmp cl, 3
je short loc_61c23a
mov eax, 1
ret
loc_61c23a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
