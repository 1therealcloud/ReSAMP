.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedAnimation__constructor:near
extern _atexit:near
extern unk_bc4020:byte
extern unknown_libname_186:near
public sub_850040
.text segment byte public use32 'CODE'
sub_850040:
mov ecx, offset unk_bc4020
call near ptr CPedAnimation__constructor
push offset unknown_libname_186
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
