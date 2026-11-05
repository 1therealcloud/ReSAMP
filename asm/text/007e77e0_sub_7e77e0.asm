.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public sub_7e77e0
.text segment byte public use32 'CODE'
sub_7e77e0:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _free
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
