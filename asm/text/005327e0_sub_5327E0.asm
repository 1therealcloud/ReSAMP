.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5327E0
.text segment byte public use32 'CODE'
_sub_5327E0:
mov edx, dword ptr [ecx + 014h]
xor eax, eax
test edx, edx
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
