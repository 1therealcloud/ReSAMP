.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41B930
.text segment byte public use32 'CODE'
_sub_41B930:
movzx eax, word ptr [esp + 4]
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
add eax, dword ptr [ecx + edx*4 + 0924h]
ret 4
db 090h,090h,090h,090h
.text ends
end
