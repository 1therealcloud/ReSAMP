.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public __unlockexit_2
.text segment byte public use32 'CODE'
__unlockexit_2:
push 0Dh
call near ptr __unlock
pop ecx
ret
mov esi, dword ptr [ebp + 8]
.text ends
end
