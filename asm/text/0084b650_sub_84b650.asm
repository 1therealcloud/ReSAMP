.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_cC2Ev:near
extern _atexit:near
extern g_fxMan:byte
extern sub_8561e0:near
public sub_84b650
.text segment byte public use32 'CODE'
sub_84b650:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_cC2Ev
push offset sub_8561e0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
