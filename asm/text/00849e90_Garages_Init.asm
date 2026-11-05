.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarageC2Ev:near
extern _ZN7CGarageD2Ev:near
extern _ZN8CGarages8aGaragesE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856130:near
public Garages_Init
.text segment byte public use32 'CODE'
Garages_Init:
push offset _ZN7CGarageD2Ev
push offset _ZN7CGarageC2Ev
push 032h
push 0D8h
push offset _ZN8CGarages8aGaragesE
call near ptr __vector_constructor
push offset sub_856130
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
