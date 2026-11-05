.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix8SetScaleEf:near
extern _atexit:near
extern gDummyMatrix:byte
extern unknown_libname_174:near
public sub_84e2e0
.text segment byte public use32 'CODE'
sub_84e2e0:
push 03F800000h
mov ecx, offset gDummyMatrix
call near ptr _ZN7CMatrix8SetScaleEf
push offset unknown_libname_174
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
