.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _get_short_arg
.text segment byte public use32 'CODE'
_get_short_arg:
add dword ptr [eax], 4
mov eax, dword ptr [eax]
mov ax, word ptr [eax - 4]
ret
.text ends
end
