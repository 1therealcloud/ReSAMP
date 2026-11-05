.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CLoadMonitorC2Ev:near
extern _atexit:near
extern g_LoadMonitor:byte
extern nullsub_124:near
public sub_84e010
.text segment byte public use32 'CODE'
sub_84e010:
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitorC2Ev
push offset nullsub_124
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
