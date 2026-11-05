.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_31:near
public _sub_56CE70
.text segment byte public use32 'CODE'
_sub_56CE70:
push offset nullsub_31
push 010h
push 8
push ecx
call near ptr __vector_destructor
ret
.text ends
end
