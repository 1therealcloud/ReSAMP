.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalatorD2Ev:near
extern _ZN11CEscalators6aArrayE:byte
extern __vector_destructor:near
public sub_856b20
.text segment byte public use32 'CODE'
sub_856b20:
push offset _ZN10CEscalatorD2Ev
push 020h
push 0150h
push offset _ZN11CEscalators6aArrayE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
