.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4Fx_cD2Ev:near
extern g_fx:byte
public unknown_libname_154
.text segment byte public use32 'CODE'
unknown_libname_154:
mov ecx, offset g_fx
jmp near ptr _ZN4Fx_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
