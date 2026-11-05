.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22WaterCreatureManager_cC2Ev:near
extern _atexit:near
extern g_waterCreatureMan:byte
extern unknown_libname_207:near
public sub_853f10
.text segment byte public use32 'CODE'
sub_853f10:
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_cC2Ev
push offset unknown_libname_207
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
