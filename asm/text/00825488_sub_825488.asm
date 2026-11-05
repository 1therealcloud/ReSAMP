.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_825488
.text segment byte public use32 'CODE'
sub_825488:
push 0Ch
call near ptr __unlock
pop ecx
ret
.text ends
end
