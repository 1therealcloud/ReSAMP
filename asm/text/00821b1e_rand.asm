.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public _rand
.text segment byte public use32 'CODE'
_rand:
call near ptr __getptd
mov ecx, dword ptr [eax + 014h]
imul ecx, ecx, 0343FDh
add ecx, 0269EC3h
mov dword ptr [eax + 014h], ecx
mov eax, ecx
shr eax, 010h
and eax, 07FFFh
ret
.text ends
end
