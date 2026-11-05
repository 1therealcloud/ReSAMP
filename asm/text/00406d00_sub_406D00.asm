.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_406D00
.text segment byte public use32 'CODE'
_sub_406D00:
fld dword ptr [esp + 4]
fsqrt
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
