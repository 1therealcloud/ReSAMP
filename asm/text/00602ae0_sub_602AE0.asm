.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision4FromERKS_:near
public _sub_602AE0
.text segment byte public use32 'CODE'
_sub_602AE0:
mov eax, ecx
mov ecx, dword ptr [esp + 8]
push ecx
mov ecx, dword ptr [esp + 8]
imul ecx, ecx, 03Ch
add ecx, eax
call near ptr _ZN9CDecision4FromERKS_
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
