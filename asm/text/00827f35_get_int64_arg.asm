.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _get_int64_arg
.text segment byte public use32 'CODE'
_get_int64_arg:
add dword ptr [eax], 8
mov ecx, dword ptr [eax]
mov eax, dword ptr [ecx - 8]
mov edx, dword ptr [ecx - 4]
ret
.text ends
end
