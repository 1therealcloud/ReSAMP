.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4041C0
.text segment byte public use32 'CODE'
_sub_4041C0:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], edx
ret 010h
.text ends
end
