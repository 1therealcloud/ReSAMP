.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoC2Ev:near
extern _ZN11CPlayerInfoD2Ev:near
extern _ZN6CWorld7PlayersE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856500:near
public createCWorld_Players
.text segment byte public use32 'CODE'
createCWorld_Players:
push offset _ZN11CPlayerInfoD2Ev
push offset _ZN11CPlayerInfoC2Ev
push 2
push 0190h
push offset _ZN6CWorld7PlayersE
call near ptr __vector_constructor
push offset sub_856500
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
