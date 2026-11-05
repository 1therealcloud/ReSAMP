.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventGunShot__getPriority
.text segment byte public use32 'CODE'
CEventGunShot__getPriority:
mov eax, 023h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
