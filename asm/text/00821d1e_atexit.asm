.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __onexit:near
public _atexit
.text segment byte public use32 'CODE'
_atexit:
push dword ptr [esp + 4]
call near ptr __onexit
neg eax
sbb eax, eax
neg eax
pop ecx
dec eax
ret
.text ends
end
