.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventDeadPed__getId
.text segment byte public use32 'CODE'
CEventDeadPed__getId:
mov eax, 0Bh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
