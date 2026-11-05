.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTextSprite_ctor_463770:near
extern CTextSprite_dtor:near
extern _ZN11CTheScripts15IntroRectanglesE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_8561b0:near
public IntroRectangles_init
.text segment byte public use32 'CODE'
IntroRectangles_init:
push offset CTextSprite_dtor
push offset CTextSprite_ctor_463770
push 080h
push 03Ch
push offset _ZN11CTheScripts15IntroRectanglesE
call near ptr __vector_constructor
push offset sub_8561b0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
