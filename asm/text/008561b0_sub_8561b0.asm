.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTextSprite_dtor:near
extern _ZN11CTheScripts15IntroRectanglesE:byte
extern __vector_destructor:near
public sub_8561b0
.text segment byte public use32 'CODE'
sub_8561b0:
push offset CTextSprite_dtor
push 080h
push 03Ch
push offset _ZN11CTheScripts15IntroRectanglesE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
