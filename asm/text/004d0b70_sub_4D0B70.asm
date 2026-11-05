.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D0B70
.text segment byte public use32 'CODE'
_sub_4D0B70:
mov ax, word ptr [esp + 4]
or word ptr [ecx + 4], ax
ret 4
db 090h,090h,090h,090h
.text ends
end
