.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CFallingGlassPaneC2Ev:near
extern _ZN17CFallingGlassPaneD2Ev:near
extern _ZN6CGlass11aGlassPanesE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856ba0:near
public Glass_init
.text segment byte public use32 'CODE'
Glass_init:
push offset _ZN17CFallingGlassPaneD2Ev
push offset _ZN17CFallingGlassPaneC2Ev
push 02Dh
push 070h
push offset _ZN6CGlass11aGlassPanesE
call near ptr __vector_constructor
push offset sub_856ba0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
