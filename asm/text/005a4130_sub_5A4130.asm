.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5A4130
.text segment byte public use32 'CODE'
_sub_5A4130:
mov dword ptr [ecx + 02Ch], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
