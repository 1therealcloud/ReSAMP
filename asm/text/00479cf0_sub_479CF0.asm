.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_479CF0
.text segment byte public use32 'CODE'
_sub_479CF0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
ret 010h
db 090h,090h
.text ends
end
