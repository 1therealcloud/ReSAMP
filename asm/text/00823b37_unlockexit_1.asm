.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public __unlockexit_1
.text segment byte public use32 'CODE'
__unlockexit_1:
push 8
call near ptr __unlock
pop ecx
ret
.text ends
end
