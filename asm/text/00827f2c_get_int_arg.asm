.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _get_int_arg
.text segment byte public use32 'CODE'
_get_int_arg:
add dword ptr [eax], 4
mov eax, dword ptr [eax]
mov eax, dword ptr [eax - 4]
ret
.text ends
end
