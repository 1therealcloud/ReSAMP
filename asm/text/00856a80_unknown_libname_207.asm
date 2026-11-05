.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22WaterCreatureManager_cD2Ev:near
extern g_waterCreatureMan:byte
public unknown_libname_207
.text segment byte public use32 'CODE'
unknown_libname_207:
mov ecx, offset g_waterCreatureMan
jmp near ptr _ZN22WaterCreatureManager_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
