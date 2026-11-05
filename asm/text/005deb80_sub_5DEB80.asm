.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DEB80
.text segment byte public use32 'CODE'
_sub_5DEB80:
fld dword ptr [esp + 4]
fadd dword ptr [ecx + 054h]
fst dword ptr [ecx + 054h]
ret 4
db 090h,090h,090h
.text ends
end
