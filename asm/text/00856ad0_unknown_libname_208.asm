.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CRealTimeShadowManagerD2Ev:near
extern g_realTimeShadowMan:byte
public unknown_libname_208
.text segment byte public use32 'CODE'
unknown_libname_208:
mov ecx, offset g_realTimeShadowMan
jmp near ptr _ZN22CRealTimeShadowManagerD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
