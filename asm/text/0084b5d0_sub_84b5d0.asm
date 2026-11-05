.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4Fx_cC2Ev:near
extern _atexit:near
extern g_fx:byte
extern unknown_libname_154:near
public sub_84b5d0
.text segment byte public use32 'CODE'
sub_84b5d0:
mov ecx, offset g_fx
call near ptr _ZN4Fx_cC2Ev
push offset unknown_libname_154
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
