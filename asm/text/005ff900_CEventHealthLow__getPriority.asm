.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventHealthLow__getPriority
.text segment byte public use32 'CODE'
CEventHealthLow__getPriority:
mov eax, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
