.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4E3480
.text segment byte public use32 'CODE'
_sub_4E3480:
movzx ax, byte ptr [ecx + 019h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
