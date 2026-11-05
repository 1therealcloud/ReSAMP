.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_95:near
public sub_59e640
.text segment byte public use32 'CODE'
sub_59e640:
push offset nullsub_95
push 040h
push 020h
push ecx
call near ptr __vector_destructor
ret
.text ends
end
