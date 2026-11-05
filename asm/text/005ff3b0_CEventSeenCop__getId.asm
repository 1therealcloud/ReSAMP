.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventSeenCop__getId
.text segment byte public use32 'CODE'
CEventSeenCop__getId:
mov eax, 048h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
