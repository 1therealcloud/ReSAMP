.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA6D0
.text segment byte public use32 'CODE'
_sub_5EA6D0:
mov edx, dword ptr [ecx]
lea eax, [edx + 014h]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
ret 8
.text ends
end
