.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12SetTextureCBP10RpMaterialPv:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern unk_b7cf1c:byte
public _ZN18CVisibilityPlugins14RenderPlayerCBEP8RpAtomic
public loc_732890
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins14RenderPlayerCBEP8RpAtomic:
mov eax, dword ptr ds:[unk_b7cf1c]
test eax, eax
push esi
mov esi, dword ptr [esp + 8]
je short loc_732890
push eax
mov eax, dword ptr [esi + 018h]
push offset _Z12SetTextureCBP10RpMaterialPv
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
loc_732890:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
