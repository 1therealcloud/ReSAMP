.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad5ClearEbb:near
public _ZN4CPadC2Ev
.text segment byte public use32 'CODE'
_ZN4CPadC2Ev:
push esi
push 1
push 1
mov esi, ecx
call near ptr _ZN4CPad5ClearEbb
mov eax, esi
pop esi
ret
.text ends
end
