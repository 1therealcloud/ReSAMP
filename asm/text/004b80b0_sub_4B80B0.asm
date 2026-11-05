.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B80B0
.text segment byte public use32 'CODE'
_sub_4B80B0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 028h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 02Ch], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 034h], edx
ret 010h
db 090h
.text ends
end
