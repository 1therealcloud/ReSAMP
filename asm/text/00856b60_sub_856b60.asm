.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont9PS2SpriteE:byte
extern _ZN9CSprite2dD2Ev:near
extern __vector_destructor:near
public sub_856b60
.text segment byte public use32 'CODE'
sub_856b60:
push offset _ZN9CSprite2dD2Ev
push 0Fh
push 4
push offset _ZN5CFont9PS2SpriteE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
