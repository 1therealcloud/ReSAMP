.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern __vector_destructor:near
public sub_4efd60
.text segment byte public use32 'CODE'
sub_4efd60:
push offset _ZN8CAESoundD2Ev
push 012Ch
push 074h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
