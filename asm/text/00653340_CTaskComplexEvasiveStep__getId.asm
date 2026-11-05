.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexEvasiveStep__getId
.text segment byte public use32 'CODE'
CTaskComplexEvasiveStep__getId:
mov eax, 01F6h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
