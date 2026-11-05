.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarageD2Ev:near
extern _ZN8CGarages8aGaragesE:byte
extern __vector_destructor:near
public sub_856130
.text segment byte public use32 'CODE'
sub_856130:
push offset _ZN7CGarageD2Ev
push 032h
push 0D8h
push offset _ZN8CGarages8aGaragesE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
