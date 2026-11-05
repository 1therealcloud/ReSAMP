.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _872A74__constructor:near
extern _atexit:near
extern unk_c81360:byte
extern unknown_libname_210:near
public sub_855510
.text segment byte public use32 'CODE'
sub_855510:
mov ecx, offset unk_c81360
call near ptr _872A74__constructor
push offset unknown_libname_210
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
