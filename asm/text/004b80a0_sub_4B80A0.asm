.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B80A0
.text segment byte public use32 'CODE'
_sub_4B80A0:
mov al, byte ptr [ecx + 025h]
shr al, 2
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
