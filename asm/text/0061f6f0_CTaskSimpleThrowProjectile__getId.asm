.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleThrowProjectile__getId
.text segment byte public use32 'CODE'
CTaskSimpleThrowProjectile__getId:
mov eax, 03FAh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
