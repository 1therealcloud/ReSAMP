.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandShakerC2Ev:near
extern _ZN11CHandShakerD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern gHandShaker:byte
extern sub_8563b0:near
public HandShaker_init
.text segment byte public use32 'CODE'
HandShaker_init:
push offset _ZN11CHandShakerD2Ev
push offset _ZN11CHandShakerC2Ev
push 6
push 094h
push offset gHandShaker
call near ptr __vector_constructor
push offset sub_8563b0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
