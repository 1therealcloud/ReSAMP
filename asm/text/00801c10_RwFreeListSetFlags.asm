.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwFreeListSetFlags
.text segment byte public use32 'CODE'
_RwFreeListSetFlags:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
and ecx, 0FFFFFFFEh
or dword ptr [eax + 018h], ecx
ret
db 090h
.text ends
end
