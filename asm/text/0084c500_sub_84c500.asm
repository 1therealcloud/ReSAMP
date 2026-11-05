.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEStreamTransformer:byte
extern _ZN20CAEStreamTransformer10InitialiseEv:near
extern _ZN20CAEStreamTransformerD2Ev:near
extern _atexit:near
public sub_84c500
.text segment byte public use32 'CODE'
sub_84c500:
mov ecx, offset AEStreamTransformer
call near ptr _ZN20CAEStreamTransformer10InitialiseEv
push offset _ZN20CAEStreamTransformerD2Ev
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
