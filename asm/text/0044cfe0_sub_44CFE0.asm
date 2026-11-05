.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_44CFE0
.text segment byte public use32 'CODE'
_sub_44CFE0:
fld dword ptr [esp + 8]
fsqrt
fdivr dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
