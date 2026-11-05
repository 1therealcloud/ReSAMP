.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern unknown_libname_176:near
public sub_84ea40
.text segment byte public use32 'CODE'
sub_84ea40:
push offset unknown_libname_176
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
