.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleWaitForBus__getId
.text segment byte public use32 'CODE'
CTaskSimpleWaitForBus__getId:
mov eax, 0EEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
