.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_cC2Ev:near
extern _atexit:near
extern g_ikChainMan:byte
extern unknown_libname_194:near
public sub_851b50
.text segment byte public use32 'CODE'
sub_851b50:
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_cC2Ev
push offset unknown_libname_194
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
