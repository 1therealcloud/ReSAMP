.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_56cf90:near
public sub_56d050
.text segment byte public use32 'CODE'
sub_56d050:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push 0
push edx
call near ptr sub_56cf90
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
