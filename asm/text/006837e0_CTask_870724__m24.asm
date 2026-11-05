.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_870724__m24
.text segment byte public use32 'CODE'
CTask_870724__m24:
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 020h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
