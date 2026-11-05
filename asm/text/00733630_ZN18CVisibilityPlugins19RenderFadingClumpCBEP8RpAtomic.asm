.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
extern _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:near
public _ZN18CVisibilityPlugins19RenderFadingClumpCBEP8RpAtomic
public loc_733656
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins19RenderFadingClumpCBEP8RpAtomic:
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 03Ch]
mov eax, dword ptr [eax + ecx*1 + 4]
cmp eax, 0FFh
jne short loc_733656
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
loc_733656:
push eax
push esi
call near ptr _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
