.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandShakerD2Ev:near
extern __vector_destructor:near
extern gHandShaker:byte
public sub_8563b0
.text segment byte public use32 'CODE'
sub_8563b0:
push offset _ZN11CHandShakerD2Ev
push 6
push 094h
push offset gHandShaker
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
