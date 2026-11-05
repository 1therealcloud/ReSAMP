.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CRealTimeShadowManagerC2Ev:near
extern _atexit:near
extern g_realTimeShadowMan:byte
extern unknown_libname_208:near
public sub_854980
.text segment byte public use32 'CODE'
sub_854980:
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManagerC2Ev
push offset unknown_libname_208
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
