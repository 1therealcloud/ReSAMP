.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexDie__getId
.text segment byte public use32 'CODE'
CTaskComplexDie__getId:
mov eax, 0D9h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
