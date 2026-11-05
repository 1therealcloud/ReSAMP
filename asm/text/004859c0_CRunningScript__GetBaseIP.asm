.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CRunningScript__GetBaseIP
.text segment byte public use32 'CODE'
CRunningScript__GetBaseIP:
mov eax, dword ptr [ecx + 010h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
