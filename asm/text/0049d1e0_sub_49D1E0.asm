.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_49D1E0
.text segment byte public use32 'CODE'
_sub_49D1E0:
movzx eax, byte ptr [ecx + 0Dh]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
