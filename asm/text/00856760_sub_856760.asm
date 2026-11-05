.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGangs4GangE:byte
extern _ZN9CGangInfoD2Ev:near
extern __vector_destructor:near
public sub_856760
.text segment byte public use32 'CODE'
sub_856760:
push offset _ZN9CGangInfoD2Ev
push 0Ah
push 010h
push offset _ZN6CGangs4GangE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
