.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17InteriorManager_cC2Ev:near
extern _atexit:near
extern g_interiorMan:byte
extern unknown_libname_181:near
public sub_84f740
.text segment byte public use32 'CODE'
sub_84f740:
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_cC2Ev
push offset unknown_libname_181
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
