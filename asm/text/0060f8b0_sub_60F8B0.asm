.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_60F8B0
.text segment byte public use32 'CODE'
_sub_60F8B0:
mov al, byte ptr [ecx + 03Ah]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
