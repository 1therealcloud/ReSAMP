.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_542100
.text segment byte public use32 'CODE'
_sub_542100:
fld dword ptr [ecx + 0D8h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
