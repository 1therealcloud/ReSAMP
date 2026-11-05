.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D8390
.text segment byte public use32 'CODE'
_sub_4D8390:
mov eax, dword ptr [ecx + 018h]
mov al, byte ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
