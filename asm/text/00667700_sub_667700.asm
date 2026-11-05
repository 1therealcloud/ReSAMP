.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_667690:near
public _sub_667700
.text segment byte public use32 'CODE'
_sub_667700:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _sub_667690
neg al
sbb eax, eax
inc eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
