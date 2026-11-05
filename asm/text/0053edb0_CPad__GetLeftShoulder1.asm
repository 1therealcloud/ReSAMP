.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPad__GetLeftShoulder1
.text segment byte public use32 'CODE'
CPad__GetLeftShoulder1:
cmp word ptr [ecx + 8], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
