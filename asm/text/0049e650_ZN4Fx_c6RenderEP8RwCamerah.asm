.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c6RenderEP8RwCamerah:near
extern g_fxMan:byte
public _ZN4Fx_c6RenderEP8RwCamerah
.text segment byte public use32 'CODE'
_ZN4Fx_c6RenderEP8RwCamerah:
mov ecx, offset g_fxMan
jmp near ptr _ZN11FxManager_c6RenderEP8RwCamerah
db 090h,090h,090h,090h,090h,090h
.text ends
end
