.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern unk_968e80:byte
extern unknown_libname_144:near
public sub_849520
.text segment byte public use32 'CODE'
sub_849520:
mov ecx, offset unk_968e80
call near ptr _ZN9CColModelC2Ev
push offset unknown_libname_144
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
