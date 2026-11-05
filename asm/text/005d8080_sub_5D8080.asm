.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D8080
.text segment byte public use32 'CODE'
_sub_5D8080:
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [ecx + 010h]
xor eax, eax
cmp dl, 078h
sete al
ret
.text ends
end
