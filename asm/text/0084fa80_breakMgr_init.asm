.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14BreakManager_cC2Ev:near
extern _atexit:near
extern g_breakMan:byte
extern unknown_libname_182:near
public breakMgr_init
.text segment byte public use32 'CODE'
breakMgr_init:
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_cC2Ev
push offset unknown_libname_182
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
