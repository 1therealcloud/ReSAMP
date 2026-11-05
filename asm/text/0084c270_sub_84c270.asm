.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _atexit:near
extern sub_4d83e0:near
extern unknown_libname_165:near
public sub_84c270
.text segment byte public use32 'CODE'
sub_84c270:
mov ecx, offset AEAudioHardware
call near ptr sub_4d83e0
push offset unknown_libname_165
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
