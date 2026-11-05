.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CSimpleBuffer__getPosition
.text segment byte public use32 'CODE'
_CSimpleBuffer__getPosition:
mov dword ptr [ecx + 8], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
