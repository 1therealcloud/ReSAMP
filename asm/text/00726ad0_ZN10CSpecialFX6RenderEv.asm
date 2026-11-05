.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers6RenderEv:near
extern _ZN11CShinyTexts6RenderEv:near
extern _ZN12CCheckpoints6RenderEv:near
extern _ZN13CBrightLights6RenderEv:near
extern _ZN13CBulletTraces6RenderEv:near
extern _ZN18CMotionBlurStreaks6RenderEv:near
public _ZN10CSpecialFX6RenderEv
.text segment byte public use32 'CODE'
_ZN10CSpecialFX6RenderEv:
call near ptr _ZN18CMotionBlurStreaks6RenderEv
call near ptr _ZN13CBulletTraces6RenderEv
call near ptr _ZN13CBrightLights6RenderEv
call near ptr _ZN11CShinyTexts6RenderEv
call near ptr _ZN10C3dMarkers6RenderEv
jmp near ptr _ZN12CCheckpoints6RenderEv
db 090h,090h
.text ends
end
