.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_541EC0
.text segment byte public use32 'CODE'
_sub_541EC0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 010h]
shl eax, 5
add eax, edx
ret 4
db 090h
.text ends
end
