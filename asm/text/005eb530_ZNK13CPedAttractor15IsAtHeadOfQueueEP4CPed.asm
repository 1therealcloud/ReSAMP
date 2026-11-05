.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK13CPedAttractor15IsAtHeadOfQueueEP4CPed
.text segment byte public use32 'CODE'
_ZNK13CPedAttractor15IsAtHeadOfQueueEP4CPed:
mov eax, dword ptr [ecx + 020h]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 4]
xor ecx, ecx
cmp edx, eax
sete cl
mov al, cl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
