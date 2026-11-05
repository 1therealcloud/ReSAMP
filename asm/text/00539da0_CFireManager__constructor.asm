.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CFire__constructor:near
extern _ZN12CFireManager4InitEv:near
extern _ZN5CFireD2Ev:near
extern __vector_constructor:near
public CFireManager__constructor
.text segment byte public use32 'CODE'
CFireManager__constructor:
push esi
push offset _ZN5CFireD2Ev
push offset CFire__constructor
push 03Ch
mov esi, ecx
push 028h
push esi
call near ptr __vector_constructor
mov ecx, esi
call near ptr _ZN12CFireManager4InitEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
