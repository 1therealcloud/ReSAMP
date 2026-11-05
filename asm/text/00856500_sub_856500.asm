.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoD2Ev:near
extern _ZN6CWorld7PlayersE:byte
extern __vector_destructor:near
public sub_856500
.text segment byte public use32 'CODE'
sub_856500:
push offset _ZN11CPlayerInfoD2Ev
push 2
push 0190h
push offset _ZN6CWorld7PlayersE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
