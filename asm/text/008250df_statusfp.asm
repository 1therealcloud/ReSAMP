.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __abstract_sw:near
public __statusfp
.text segment byte public use32 'CODE'
__statusfp:
push ecx
wait
db 0DDh,07Ch,024h,00h ; fnstsw word ptr [esp]
db 0FFh,074h,024h,00h ; push dword ptr [esp]
call near ptr __abstract_sw
pop ecx
pop ecx
ret
.text ends
end
