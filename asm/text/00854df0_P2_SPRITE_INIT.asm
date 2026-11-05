.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont9PS2SpriteE:byte
extern _ZN9CSprite2dC2Ev:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856b60:near
public P2_SPRITE_INIT
.text segment byte public use32 'CODE'
P2_SPRITE_INIT:
push offset _ZN9CSprite2dD2Ev
push offset _ZN9CSprite2dC2Ev
push 0Fh
push 4
push offset _ZN5CFont9PS2SpriteE
call near ptr __vector_constructor
push offset sub_856b60
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
