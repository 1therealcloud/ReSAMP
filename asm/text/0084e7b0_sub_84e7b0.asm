.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _atexit:near
extern nullsub_129:near
extern unk_b7cb10:byte
public sub_84e7b0
.text segment byte public use32 'CODE'
sub_84e7b0:
push 0FFh
push 046h
push 046h
push 046h
mov ecx, offset unk_b7cb10
call near ptr _ZN5CRGBAC2Ehhhh
push offset nullsub_129
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
