.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_82eb93
.text segment byte public use32 'CODE'
sub_82eb93:
push 0
call near ptr __unlock
pop ecx
ret
.text ends
end
