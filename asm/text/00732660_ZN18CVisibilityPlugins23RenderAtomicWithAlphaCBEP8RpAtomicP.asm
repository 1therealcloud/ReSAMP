.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:near
public _ZN18CVisibilityPlugins23RenderAtomicWithAlphaCBEP8RpAtomicPv
public loc_73267b
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins23RenderAtomicWithAlphaCBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 2], 4
je short loc_73267b
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push ecx
push esi
call near ptr _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
add esp, 8
loc_73267b:
mov eax, esi
pop esi
ret
db 090h
.text ends
end
