.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern __vector_destructor:near
extern sub_563130:near
public sub_856520
.text segment byte public use32 'CODE'
sub_856520:
push offset sub_563130
push 03840h
push 8
push offset _ZN6CWorld11ms_aSectorsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
