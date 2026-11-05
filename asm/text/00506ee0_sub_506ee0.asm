.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4da070:near
public sub_506ee0
.text segment byte public use32 'CODE'
sub_506ee0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push 0
push eax
push edx
add ecx, 04BCh
call near ptr sub_4da070
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
