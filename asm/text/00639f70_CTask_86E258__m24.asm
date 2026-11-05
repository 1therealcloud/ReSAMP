.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_638d30:near
public CTask_86E258__m24
.text segment byte public use32 'CODE'
CTask_86E258__m24:
mov eax, dword ptr [esp + 4]
push eax
push 0F9h
call near ptr sub_638d30
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
