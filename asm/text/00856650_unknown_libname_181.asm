.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17InteriorManager_cD2Ev:near
extern g_interiorMan:byte
public unknown_libname_181
.text segment byte public use32 'CODE'
unknown_libname_181:
mov ecx, offset g_interiorMan
jmp near ptr _ZN17InteriorManager_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
