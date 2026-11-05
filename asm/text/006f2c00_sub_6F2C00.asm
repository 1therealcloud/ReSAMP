.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F2C00
.text segment byte public use32 'CODE'
_sub_6F2C00:
mov edx, dword ptr [ecx + 0F0h]
xor eax, eax
test edx, edx
sete al
ret
db 090h,090h
.text ends
end
