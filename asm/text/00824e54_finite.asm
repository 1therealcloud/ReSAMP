.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __finite
.text segment byte public use32 'CODE'
__finite:
mov ax, word ptr [esp + 0Ah]
and ax, 07FF0h
xor ecx, ecx
cmp ax, 07FF0h
setne cl
mov eax, ecx
ret
.text ends
end
