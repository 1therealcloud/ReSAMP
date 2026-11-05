.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision10SetDefaultEv:near
public _sub_602B00
.text segment byte public use32 'CODE'
_sub_602B00:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
imul ecx, ecx, 03Ch
add ecx, eax
call near ptr _ZN9CDecision10SetDefaultEv
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
