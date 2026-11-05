.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntityScanner5ClearEv:near
extern _ZTV14CEntityScanner:byte
public sub_605fb0
.text segment byte public use32 'CODE'
sub_605fb0:
mov dword ptr [ecx], offset _ZTV14CEntityScanner
jmp near ptr _ZN14CEntityScanner5ClearEv
db 090h,090h,090h,090h,090h
.text ends
end
