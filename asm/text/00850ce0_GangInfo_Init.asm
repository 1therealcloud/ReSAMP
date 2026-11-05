.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGangs4GangE:byte
extern _ZN9CGangInfoC2Ev:near
extern _ZN9CGangInfoD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856760:near
public GangInfo_Init
.text segment byte public use32 'CODE'
GangInfo_Init:
push offset _ZN9CGangInfoD2Ev
push offset _ZN9CGangInfoC2Ev
push 0Ah
push 010h
push offset _ZN6CGangs4GangE
call near ptr __vector_constructor
push offset sub_856760
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
