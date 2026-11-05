.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41B8B0
.text segment byte public use32 'CODE'
_sub_41B8B0:
movzx eax, word ptr [ecx]
shr eax, 0Ah
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
