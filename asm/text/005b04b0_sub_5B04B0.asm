.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B04B0
.text segment byte public use32 'CODE'
_sub_5B04B0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx + 0180h], 0
mov dword ptr [ecx + 017Ch], eax
ret
db 090h
.text ends
end
