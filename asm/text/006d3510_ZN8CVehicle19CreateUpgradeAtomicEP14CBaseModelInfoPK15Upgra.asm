.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv:near
extern _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici:near
extern _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict:near
extern _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic:near
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
extern _ZNK11CQuaternion3GetEP11RwMatrixTag:near
public _ZN8CVehicle19CreateUpgradeAtomicEP14CBaseModelInfoPK15UpgradePosnDescP7RwFrameb
public loc_6d3526
public loc_6d359b
public loc_6d359d
public loc_6d35f7
public loc_6d3605
.text segment byte public use32 'CODE'
_ZN8CVehicle19CreateUpgradeAtomicEP14CBaseModelInfoPK15UpgradePosnDescP7RwFrameb:
sub esp, 8
mov al, byte ptr [esp + 018h]
test al, al
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
je short loc_6d3526
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 1
loc_6d3526:
push ebx
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx]
push ebp
push esi
push edi
mov ecx, ebx
call dword ptr [eax + 02Ch]
mov ebp, dword ptr [esp + 020h]
mov esi, eax
mov edi, dword ptr [esi + 4]
mov dword ptr [esp + 014h], edi
add edi, 010h
push edi
lea ecx, [ebp + 0Ch]
call near ptr _ZNK11CQuaternion3GetEP11RwMatrixTag
mov edx, dword ptr [ebp]
lea ecx, [edi + 030h]
mov dword ptr [ecx], edx
mov eax, dword ptr [ebp + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [ebp + 8]
push edi
mov dword ptr [ecx + 8], edx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 018h]
push esi
push ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 030h]
push edx
push eax
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
add esp, 014h
mov ecx, ebx
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov al, byte ptr [esp + 028h]
test al, al
jne short loc_6d359b
push 1
jmp short loc_6d359d
loc_6d359b:
push 2
loc_6d359d:
push esi
call near ptr _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici
add esp, 8
push 0800h
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
push 0400h
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
lea ecx, [esp + 02Ch]
push ecx
mov byte ptr [esp + 030h], 0
mov edx, dword ptr [esi + 018h]
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push edx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 038h]
add esp, 01Ch
test al, al
je short loc_6d35f7
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
push 040h
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
add esp, 010h
jmp short loc_6d3605
loc_6d35f7:
push offset _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
loc_6d3605:
push 0
push esi
call near ptr _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv
add esp, 8
pop edi
mov eax, esi
pop esi
pop ebp
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 0
pop ebx
add esp, 8
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
