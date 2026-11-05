.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern unknown_libname_171:near
public sub_84d740
.text segment byte public use32 'CODE'
sub_84d740:
push offset unknown_libname_171
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
