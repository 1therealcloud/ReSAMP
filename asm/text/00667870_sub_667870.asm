.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6677c0:near
public _sub_667870
.text segment byte public use32 'CODE'
_sub_667870:
mov eax, dword ptr [esp + 4]
push eax
call near ptr sub_6677c0
neg al
sbb eax, eax
inc eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
