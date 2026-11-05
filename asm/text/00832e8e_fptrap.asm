.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __amsg_exit:near
public __fptrap
.text segment byte public use32 'CODE'
__fptrap:
push 2
call near ptr __amsg_exit
pop ecx
ret
.text ends
end
