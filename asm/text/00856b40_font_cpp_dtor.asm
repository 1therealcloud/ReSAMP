.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont6SpriteE:byte
extern _ZN9CSprite2dD2Ev:near
extern __vector_destructor:near
public font_cpp_dtor
.text segment byte public use32 'CODE'
font_cpp_dtor:
push offset _ZN9CSprite2dD2Ev
push 2
push 4
push offset _ZN5CFont6SpriteE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
