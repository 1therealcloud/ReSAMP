.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_138:near
extern sub_694850:near
extern unk_c196e8:byte
public sub_852f10
.text segment byte public use32 'CODE'
sub_852f10:
mov ecx, offset unk_c196e8
call near ptr sub_694850
push offset nullsub_138
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
