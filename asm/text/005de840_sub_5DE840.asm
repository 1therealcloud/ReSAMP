.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DE840
.text segment byte public use32 'CODE'
_sub_5DE840:
mov edx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [esp + 4]
or edx, eax
mov dword ptr [ecx + 01Ch], edx
ret 4
db 090h
.text ends
end
