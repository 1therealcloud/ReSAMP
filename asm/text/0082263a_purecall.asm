.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __amsg_exit:near
public __purecall
.text segment byte public use32 'CODE'
__purecall:
push 019h
call near ptr __amsg_exit
pop ecx
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
