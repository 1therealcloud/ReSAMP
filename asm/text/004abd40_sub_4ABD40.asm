.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABD40
.text segment byte public use32 'CODE'
_sub_4ABD40:
mov al, byte ptr [ecx + 0Ch]
and al, 2
shr al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
