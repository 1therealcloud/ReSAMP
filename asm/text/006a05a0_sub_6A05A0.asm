.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A05A0
.text segment byte public use32 'CODE'
_sub_6A05A0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 010h], edx
ret 010h
db 090h,090h
.text ends
end
