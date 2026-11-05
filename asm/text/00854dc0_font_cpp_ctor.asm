.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont6SpriteE:byte
extern _ZN9CSprite2dC2Ev:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern font_cpp_dtor:near
public font_cpp_ctor
.text segment byte public use32 'CODE'
font_cpp_ctor:
push offset _ZN9CSprite2dD2Ev
push offset _ZN9CSprite2dC2Ev
push 2
push 4
push offset _ZN5CFont6SpriteE
call near ptr __vector_constructor
push offset font_cpp_dtor
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
