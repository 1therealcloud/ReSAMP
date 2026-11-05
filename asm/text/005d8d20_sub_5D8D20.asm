.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D8D20
.text segment byte public use32 'CODE'
_sub_5D8D20:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
ret
db 090h
.text ends
end
