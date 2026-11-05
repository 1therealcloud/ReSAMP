.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _fcos
.text segment byte public use32 'CODE'
_fcos:
fld dword ptr [esp + 4]
fcos
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
