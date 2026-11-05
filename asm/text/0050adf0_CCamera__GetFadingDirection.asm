.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCamera__GetFadingDirection
public loc_50adfd
.text segment byte public use32 'CODE'
CCamera__GetFadingDirection:
mov al, byte ptr [ecx + 051h]
test al, al
jne short loc_50adfd
mov eax, 2
ret
loc_50adfd:
xor eax, eax
cmp word ptr [ecx + 0C30h], 1
sete al
ret
db 090h,090h,090h,090h,090h
.text ends
end
