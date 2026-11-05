.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_509A00
.text segment byte public use32 'CODE'
_sub_509A00:
mov al, byte ptr [ecx + 02Dh]
and al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
