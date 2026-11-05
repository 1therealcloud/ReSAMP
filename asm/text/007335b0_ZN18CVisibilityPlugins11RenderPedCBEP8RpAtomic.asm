.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN18CVisibilityPlugins13ms_pedLodDistE:byte
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern _ZN18CVisibilityPlugins20ms_clumpPluginOffsetE:byte
extern _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:near
public _ZN18CVisibilityPlugins11RenderPedCBEP8RpAtomic
public loc_733621
public loc_73362b
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins11RenderPedCBEP8RpAtomic:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 03Ch]
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
add eax, 030h
fld dword ptr [eax + 4]
add esp, 4
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[_ZN18CVisibilityPlugins13ms_pedLodDistE]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_73362b
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins20ms_clumpPluginOffsetE]
mov esi, dword ptr [eax + esi*1 + 4]
cmp esi, 0FFh
jne short loc_733621
push edi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, edi
pop edi
pop esi
ret
loc_733621:
push esi
push edi
call near ptr _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
add esp, 8
loc_73362b:
mov eax, edi
pop edi
pop esi
ret
.text ends
end
