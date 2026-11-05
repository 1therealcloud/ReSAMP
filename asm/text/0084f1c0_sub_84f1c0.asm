.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud7SpritesE:byte
extern _ZN9CSprite2dC2Ev:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_8565b0:near
public sub_84f1c0
.text segment byte public use32 'CODE'
sub_84f1c0:
push offset _ZN9CSprite2dD2Ev
push offset _ZN9CSprite2dC2Ev
push 6
push 4
push offset _ZN4CHud7SpritesE
call near ptr __vector_constructor
push offset sub_8565b0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
