.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict:near
public _ZN11CTagManager8SetAlphaEP8RpAtomich
.text segment byte public use32 'CODE'
_ZN11CTagManager8SetAlphaEP8RpAtomich:
movzx ax, byte ptr [esp + 8]
mov dword ptr [esp + 8], eax
jmp near ptr _ZN18CVisibilityPlugins12SetUserValueEP8RpAtomict
db 090h
.text ends
end
