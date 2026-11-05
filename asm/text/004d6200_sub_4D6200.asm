.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D6200
.text segment byte public use32 'CODE'
_sub_4D6200:
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
