.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABCE0
.text segment byte public use32 'CODE'
_sub_4ABCE0:
fld dword ptr [ecx + 03Ch]
fadd dword ptr [ecx + 038h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
