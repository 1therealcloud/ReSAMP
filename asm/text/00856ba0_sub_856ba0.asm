.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CFallingGlassPaneD2Ev:near
extern _ZN6CGlass11aGlassPanesE:byte
extern __vector_destructor:near
public sub_856ba0
.text segment byte public use32 'CODE'
sub_856ba0:
push offset _ZN17CFallingGlassPaneD2Ev
push 02Dh
push 070h
push offset _ZN6CGlass11aGlassPanesE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
