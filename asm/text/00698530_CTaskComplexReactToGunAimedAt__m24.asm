.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_697b70:near
public CTaskComplexReactToGunAimedAt__m24
.text segment byte public use32 'CODE'
CTaskComplexReactToGunAimedAt__m24:
mov eax, dword ptr [esp + 4]
push eax
push 0CAh
call near ptr sub_697b70
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
