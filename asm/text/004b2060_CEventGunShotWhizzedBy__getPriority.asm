.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventGunShotWhizzedBy__getPriority
.text segment byte public use32 'CODE'
CEventGunShotWhizzedBy__getPriority:
mov eax, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
