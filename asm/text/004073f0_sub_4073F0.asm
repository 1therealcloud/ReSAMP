.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4073F0
.text segment byte public use32 'CODE'
_sub_4073F0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + edx*4 + 03Ch], eax
ret 8
db 090h
.text ends
end
