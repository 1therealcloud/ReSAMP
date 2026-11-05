.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _memFuncs:byte
public _Z20psGetMemoryFunctionsv
.text segment byte public use32 'CODE'
_Z20psGetMemoryFunctionsv:
mov eax, offset _memFuncs
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
