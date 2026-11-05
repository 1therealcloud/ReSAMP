.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CF9E0
.text segment byte public use32 'CODE'
_sub_4CF9E0:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
ret 4
db 090h
.text ends
end
