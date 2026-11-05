.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Pads:byte
extern _ZN4CPadC2Ev:near
extern _ZN4CPadD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856460:near
public Pads_Init
.text segment byte public use32 'CODE'
Pads_Init:
push offset _ZN4CPadD2Ev
push offset _ZN4CPadC2Ev
push 2
push 0134h
push offset Pads
call near ptr __vector_constructor
push offset sub_856460
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
