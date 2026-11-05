.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A0470
.text segment byte public use32 'CODE'
_sub_6A0470:
mov ax, word ptr [ecx + 0F8h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
