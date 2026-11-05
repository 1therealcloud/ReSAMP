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
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailCB_BoatEP8RpAtomic:near
extern _ZN18CVisibilityPlugins28RenderVehicleLoDetailCB_BoatEP8RpAtomic:near
extern _ZN18CVisibilityPlugins33RenderVehicleHiDetailAlphaCB_BoatEP8RpAtomic:near
extern aBoat_hi:byte
extern a_vlo:byte
extern strstr:near
public _ZN17CVehicleModelInfo24SetAtomicRendererCB_BoatEP8RpAtomicPv
public loc_4c79f9
public loc_4c7a08
public loc_4c7a0d
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24SetAtomicRendererCB_BoatEP8RpAtomicPv:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 4]
push ebp
push esi
push edi
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov ecx, dword ptr [ebx + 018h]
mov ebp, eax
lea eax, [esp + 018h]
push eax
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push ecx
mov byte ptr [esp + 024h], 0
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 010h
mov edi, offset aBoat_hi
mov esi, ebp
mov ecx, 8
xor edx, edx
repe cmpsb
je short loc_4c7a08
push offset a_vlo
push ebp
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c79f9
push offset _ZN18CVisibilityPlugins28RenderVehicleLoDetailCB_BoatEP8RpAtomic
jmp short loc_4c7a0d
loc_4c79f9:
mov al, byte ptr [esp + 014h]
test al, al
je short loc_4c7a08
push offset _ZN18CVisibilityPlugins33RenderVehicleHiDetailAlphaCB_BoatEP8RpAtomic
jmp short loc_4c7a0d
loc_4c7a08:
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailCB_BoatEP8RpAtomic
loc_4c7a0d:
push ebx
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
push 0
push ebx
call near ptr _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv
add esp, 8
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
