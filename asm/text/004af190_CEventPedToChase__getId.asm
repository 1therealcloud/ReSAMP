.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventPedToChase__getId
.text segment byte public use32 'CODE'
CEventPedToChase__getId:
mov eax, 019h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
