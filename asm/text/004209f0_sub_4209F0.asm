.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4209F0
.text segment byte public use32 'CODE'
_sub_4209F0:
mov ax, word ptr [ecx]
mov edx, dword ptr [esp + 4]
xor ecx, ecx
cmp ax, word ptr [edx]
setne cl
mov al, cl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
