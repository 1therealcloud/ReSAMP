.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern g_InterestingEvents:byte
extern sub_6023a0:near
extern sub_856880:near
public sub_8514e0
.text segment byte public use32 'CODE'
sub_8514e0:
mov ecx, offset g_InterestingEvents
call near ptr sub_6023a0
push offset sub_856880
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
