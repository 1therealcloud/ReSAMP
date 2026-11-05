.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
extern __unlock:near
extern sub_83537e:near
public sub_835960
.text segment byte public use32 'CODE'
sub_835960:
push 6
call near ptr __lock
call near ptr sub_83537e
push 6
call near ptr __unlock
pop ecx
pop ecx
ret
.text ends
end
