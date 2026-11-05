.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_824192
.text segment byte public use32 'CODE'
sub_824192:
push 4
call near ptr __unlock
pop ecx
ret
.text ends
end
