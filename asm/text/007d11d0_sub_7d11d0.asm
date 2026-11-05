.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d11d0
.text segment byte public use32 'CODE'
sub_7d11d0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 019Ch], eax
ret
db 090h
.text ends
end
