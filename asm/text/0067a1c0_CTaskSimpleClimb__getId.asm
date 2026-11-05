.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleClimb__getId
.text segment byte public use32 'CODE'
CTaskSimpleClimb__getId:
mov eax, 0FEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
