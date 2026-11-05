.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_68CD00
.text segment byte public use32 'CODE'
_sub_68CD00:
mov al, byte ptr [ecx + 048h]
shr al, 2
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
