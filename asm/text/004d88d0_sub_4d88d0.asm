.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4e0250:near
public sub_4d88d0
.text segment byte public use32 'CODE'
sub_4d88d0:
mov ecx, dword ptr [ecx + 0D98h]
jmp near ptr sub_4e0250
db 090h,090h,090h,090h,090h
.text ends
end
