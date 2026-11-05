.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _xtoa:near
public __ultoa
.text segment byte public use32 'CODE'
__ultoa:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push 0
push dword ptr [esp + 010h]
call near ptr _xtoa
mov eax, dword ptr [esp + 010h]
pop ecx
pop ecx
ret
.text ends
end
