.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequenceD2Ev:near
extern __vector_destructor:near
public sub_856920
.text segment byte public use32 'CODE'
sub_856920:
push offset _ZN20CTaskComplexSequenceD2Ev
push 040h
push 040h
push offset _ZN14CTaskSequences15ms_taskSequenceE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
