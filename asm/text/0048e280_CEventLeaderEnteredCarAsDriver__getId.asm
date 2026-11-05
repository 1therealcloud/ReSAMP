.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventLeaderEnteredCarAsDriver__getId
.text segment byte public use32 'CODE'
CEventLeaderEnteredCarAsDriver__getId:
mov eax, 036h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
