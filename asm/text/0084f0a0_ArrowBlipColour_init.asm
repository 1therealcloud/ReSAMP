.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ev:near
extern _ZN5CRGBAD2Ev:near
extern _ZN6CRadar15ArrowBlipColourE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856570:near
public ArrowBlipColour_init
.text segment byte public use32 'CODE'
ArrowBlipColour_init:
push offset _ZN5CRGBAD2Ev
push offset _ZN5CRGBAC2Ev
push 6
push 4
push offset _ZN6CRadar15ArrowBlipColourE
call near ptr __vector_constructor
push offset sub_856570
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
