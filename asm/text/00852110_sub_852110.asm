.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern dummy_62EC40:near
extern nullsub_136:near
extern sub_856900:near
extern unk_c188f0:byte
public sub_852110
.text segment byte public use32 'CODE'
sub_852110:
push offset nullsub_136
push offset dummy_62EC40
push 030h
push 010h
push offset unk_c188f0
call near ptr __vector_constructor
push offset sub_856900
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
