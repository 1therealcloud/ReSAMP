.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_85:near
public _ZN12CPatrolRouteD2Ev
.text segment byte public use32 'CODE'
_ZN12CPatrolRouteD2Ev:
push offset nullsub_85
push 8
push 028h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
