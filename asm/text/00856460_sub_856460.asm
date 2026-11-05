.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern _ZN4CPadD2Ev:near
extern __vector_destructor:near
public sub_856460
.text segment byte public use32 'CODE'
sub_856460:
push offset _ZN4CPadD2Ev
push 2
push 0134h
push offset Pads
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
