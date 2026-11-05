.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins11m_alphaListE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE5ClearEv:near
public _ZN18CVisibilityPlugins19InitAlphaAtomicListEv
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins19InitAlphaAtomicListEv:
mov ecx, offset _ZN18CVisibilityPlugins11m_alphaListE
jmp near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE5ClearEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
