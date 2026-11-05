.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins34RenderVehicleHiDetailCB_BigVehicleEP8RpAtomic:near
extern _ZN18CVisibilityPlugins39RenderVehicleHiDetailAlphaCB_BigVehicleEP8RpAtomic:near
extern _ZN18CVisibilityPlugins41RenderVehicleReallyLowDetailCB_BigVehicleEP8RpAtomic:near
extern a_vlo:byte
extern strstr:near
public _ZN17CVehicleModelInfo30SetAtomicRendererCB_BigVehicleEP8RpAtomicPv
public loc_4c7957
public loc_4c7981
public loc_4c7986
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo30SetAtomicRendererCB_BigVehicleEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
push offset a_vlo
push eax
call near ptr strstr
add esp, 0Ch
test eax, eax
je short loc_4c7957
push offset _ZN18CVisibilityPlugins41RenderVehicleReallyLowDetailCB_BigVehicleEP8RpAtomic
jmp short loc_4c7986
loc_4c7957:
mov ecx, dword ptr [esi + 018h]
lea eax, [esp + 8]
push eax
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push ecx
mov byte ptr [esp + 014h], 0
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 014h]
add esp, 0Ch
test al, al
je short loc_4c7981
push offset _ZN18CVisibilityPlugins39RenderVehicleHiDetailAlphaCB_BigVehicleEP8RpAtomic
jmp short loc_4c7986
loc_4c7981:
push offset _ZN18CVisibilityPlugins34RenderVehicleHiDetailCB_BigVehicleEP8RpAtomic
loc_4c7986:
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
push 0
push esi
call near ptr _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
