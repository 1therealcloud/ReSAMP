.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_cD2Ev:near
extern g_ikChainMan:byte
public unknown_libname_194
.text segment byte public use32 'CODE'
unknown_libname_194:
mov ecx, offset g_ikChainMan
jmp near ptr _ZN16IKChainManager_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
