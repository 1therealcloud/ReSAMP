.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_825bc2
.text segment byte public use32 'CODE'
sub_825bc2:
push 0Ch
call near ptr __unlock
pop ecx
ret
.text ends
end
