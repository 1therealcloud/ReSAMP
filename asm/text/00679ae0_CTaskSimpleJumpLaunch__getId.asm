.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleJumpLaunch__getId
.text segment byte public use32 'CODE'
CTaskSimpleJumpLaunch__getId:
mov eax, 0D2h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
