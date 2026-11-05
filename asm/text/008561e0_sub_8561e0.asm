.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_cD2Ev:near
extern g_fxMan:byte
public sub_8561e0
.text segment byte public use32 'CODE'
sub_8561e0:
mov ecx, offset g_fxMan
jmp near ptr _ZN11FxManager_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
