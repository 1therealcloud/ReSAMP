.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventSeenPanickedPed__getPriority
.text segment byte public use32 'CODE'
CEventSeenPanickedPed__getPriority:
mov eax, 0Dh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
