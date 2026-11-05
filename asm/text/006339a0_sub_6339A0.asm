.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6339A0
.text segment byte public use32 'CODE'
_sub_6339A0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + eax*4 + 8]
test edx, edx
sete al
ret 4
.text ends
end
