.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColModelC2Ev:near
extern _atexit:near
extern unk_c1cd38:byte
extern unknown_libname_206:near
public sub_853df0
.text segment byte public use32 'CODE'
sub_853df0:
mov ecx, offset unk_c1cd38
call near ptr _ZN9CColModelC2Ev
push offset unknown_libname_206
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
