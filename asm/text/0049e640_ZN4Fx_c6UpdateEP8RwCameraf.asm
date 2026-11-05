.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c6UpdateEP8RwCameraf:near
extern g_fxMan:byte
public _ZN4Fx_c6UpdateEP8RwCameraf
.text segment byte public use32 'CODE'
_ZN4Fx_c6UpdateEP8RwCameraf:
mov ecx, offset g_fxMan
jmp near ptr _ZN11FxManager_c6UpdateEP8RwCameraf
db 090h,090h,090h,090h,090h,090h
.text ends
end
