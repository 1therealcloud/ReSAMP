.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv:near
extern _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic:near
extern aWindscreen:byte
extern a_vlo:byte
extern strncmp:near
extern strstr:near
public _ZN17CVehicleModelInfo19SetAtomicRendererCBEP8RpAtomicPv
public loc_4c780a
public loc_4c7841
public loc_4c7848
public loc_4c784d
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19SetAtomicRendererCBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov edi, eax
push offset a_vlo
push edi
call near ptr strstr
add esp, 0Ch
test eax, eax
je short loc_4c780a
push offset _ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic
jmp short loc_4c784d
loc_4c780a:
mov ecx, dword ptr [esi + 018h]
lea eax, [esp + 0Ch]
push eax
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push ecx
mov byte ptr [esp + 018h], 0
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 018h]
add esp, 0Ch
test al, al
jne short loc_4c7841
push 0Ah
push offset aWindscreen
push edi
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4c7848
loc_4c7841:
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic
jmp short loc_4c784d
loc_4c7848:
push offset _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
loc_4c784d:
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
push 0
push esi
call near ptr _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv
add esp, 8
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
