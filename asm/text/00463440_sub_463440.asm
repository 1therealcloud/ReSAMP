.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_463440
.text segment byte public use32 'CODE'
_sub_463440:
mov eax, dword ptr [esp + 8]
mov cx, word ptr [eax]
mov edx, dword ptr [esp + 4]
mov word ptr [edx], cx
ret
db 090h
.text ends
end
