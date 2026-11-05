.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _x64toa@20:near
public __ui64toa
.text segment byte public use32 'CODE'
__ui64toa:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
push 0
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr _x64toa@20
mov eax, dword ptr [ebp + 010h]
pop ebp
ret
.text ends
end
