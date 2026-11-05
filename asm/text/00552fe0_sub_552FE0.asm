.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_552FE0
.text segment byte public use32 'CODE'
_sub_552FE0:
mov edx, dword ptr [esp + 4]
mov eax, ecx
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 010h]
lea ecx, [eax + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
ret 018h
.text ends
end
