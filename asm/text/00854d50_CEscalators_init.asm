.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalatorC2Ev:near
extern _ZN10CEscalatorD2Ev:near
extern _ZN11CEscalators6aArrayE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856b20:near
public CEscalators_init
.text segment byte public use32 'CODE'
CEscalators_init:
push offset _ZN10CEscalatorD2Ev
push offset _ZN10CEscalatorC2Ev
push 020h
push 0150h
push offset _ZN11CEscalators6aArrayE
call near ptr __vector_constructor
push offset sub_856b20
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
