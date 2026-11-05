.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856920:near
public sub_8520e0
.text segment byte public use32 'CODE'
sub_8520e0:
push offset _ZN20CTaskComplexSequenceD2Ev
push offset _ZN20CTaskComplexSequenceC2Ev
push 040h
push 040h
push offset _ZN14CTaskSequences15ms_taskSequenceE
call near ptr __vector_constructor
push offset sub_856920
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
