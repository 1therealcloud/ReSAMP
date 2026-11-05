.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAD2Ev:near
extern _ZN6CRadar15ArrowBlipColourE:byte
extern __vector_destructor:near
public sub_856570
.text segment byte public use32 'CODE'
sub_856570:
push offset _ZN5CRGBAD2Ev
push 6
push 4
push offset _ZN6CRadar15ArrowBlipColourE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
