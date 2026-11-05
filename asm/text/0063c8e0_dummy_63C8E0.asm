.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_63C8E0
.text segment byte public use32 'CODE'
dummy_63C8E0:
cmp dword ptr [ecx + 020h], -1
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
