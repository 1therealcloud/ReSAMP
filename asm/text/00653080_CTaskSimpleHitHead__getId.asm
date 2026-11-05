.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleHitHead__getId
.text segment byte public use32 'CODE'
CTaskSimpleHitHead__getId:
mov eax, 01F4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
