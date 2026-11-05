.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E760
.text segment byte public use32 'CODE'
_sub_72E760:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
lea eax, [ecx + eax*1 + 010h]
ret
db 090h,090h,090h,090h,090h
.text ends
end
