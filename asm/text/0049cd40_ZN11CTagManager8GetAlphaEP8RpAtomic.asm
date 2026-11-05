.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic:near
public _ZN11CTagManager8GetAlphaEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN11CTagManager8GetAlphaEP8RpAtomic:
jmp near ptr _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
