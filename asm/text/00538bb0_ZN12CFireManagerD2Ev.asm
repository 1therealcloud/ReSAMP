.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFireD2Ev:near
extern __vector_destructor:near
public _ZN12CFireManagerD2Ev
.text segment byte public use32 'CODE'
_ZN12CFireManagerD2Ev:
push offset _ZN5CFireD2Ev
push 03Ch
push 028h
push ecx
call near ptr __vector_destructor
ret
.text ends
end
