.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleBeHit__getId
.text segment byte public use32 'CODE'
CTaskSimpleBeHit__getId:
mov eax, 03F0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
