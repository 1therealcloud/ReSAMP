.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern unknown_libname_202:near
public sub_853170
.text segment byte public use32 'CODE'
sub_853170:
push offset unknown_libname_202
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
