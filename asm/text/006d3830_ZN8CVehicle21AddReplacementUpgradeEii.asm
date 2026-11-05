.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z15RemoveObjectsCBP7RwFramePv:near
extern _Z15RemoveObjectsCBP8RwObjectPv:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _Z28SetVehicleAtomicVisibilityCBP7RwFramePv:near
extern _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv:near
extern _ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh:near
extern _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici:near
extern _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict:near
extern _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic:near
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
extern _ZN8CVehicle23CreateReplacementAtomicEP14CBaseModelInfoP7RwFrameibb:near
extern unk_858b18:byte
public _ZN8CVehicle21AddReplacementUpgradeEii
public loc_6d38fa
public loc_6d38ff
public loc_6d3963
public loc_6d396d
public loc_6d398e
public loc_6d39cd
.text segment byte public use32 'CODE'
_ZN8CVehicle21AddReplacementUpgradeEii:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
push ebx
push ebp
push esi
push edi
mov ebx, ecx
mov ecx, dword ptr [ebx + 018h]
push eax
push ecx
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
lea edx, [esp + 018h]
push edx
mov edi, eax
push offset _Z15RemoveObjectsCBP8RwObjectPv
push edi
mov dword ptr [esp + 024h], 0
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
lea eax, [esp + 024h]
push eax
push offset _Z15RemoveObjectsCBP7RwFramePv
push edi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov ecx, dword ptr [esp + 040h]
mov ebp, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [ebp]
add esp, 020h
mov ecx, ebp
mov dword ptr [esp + 018h], edx
call dword ptr [eax + 02Ch]
mov ecx, ebp
mov esi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov edx, dword ptr [ebx + 018h]
mov ecx, dword ptr [esi + 4]
push esi
push edx
mov dword ptr [esp + 01Ch], ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push edi
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 024h]
push eax
call near ptr _Z14RwFrameDestroyP7RwFrame
mov eax, dword ptr [esp + 02Ch]
and eax, 0FFFFFFFCh
push eax
push esi
call near ptr _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici
push 1
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
lea ecx, [esp + 044h]
push ecx
mov byte ptr [esp + 048h], 0
mov edx, dword ptr [esi + 018h]
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push edx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 050h]
add esp, 030h
test al, al
je short loc_6d38fa
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic
jmp short loc_6d38ff
loc_6d38fa:
push offset _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
loc_6d38ff:
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
push 0
push esi
call near ptr _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv
mov eax, dword ptr [esp + 02Ch]
add esp, 8
cmp eax, 013h
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 0
jne short loc_6d3963
mov eax, dword ptr [ebx + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 020h
je short loc_6d398e
mov ecx, dword ptr [esp + 010h]
push 1
push 0
push ecx
push edi
push ebp
mov ecx, ebx
call near ptr _ZN8CVehicle23CreateReplacementAtomicEP14CBaseModelInfoP7RwFrameibb
fld dword ptr [edi + 040h]
mov eax, dword ptr [eax + 4]
add eax, 010h
fmul dword ptr ds:[unk_858b18]
push eax
fstp dword ptr [eax + 030h]
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
jmp short loc_6d398e
loc_6d3963:
cmp eax, 0Ch
je short loc_6d396d
cmp eax, 0Dh
jne short loc_6d398e
loc_6d396d:
movsx edx, word ptr [ebx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 024h]
xor ecx, ecx
mov cl, byte ptr [eax + 031h]
mov eax, dword ptr [ebx + 018h]
push ecx
push edx
push eax
call near ptr _ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh
add esp, 0Ch
loc_6d398e:
mov edx, dword ptr [ebp]
mov ecx, ebp
call dword ptr [edx + 8]
test eax, eax
je short loc_6d39cd
mov eax, dword ptr [esp + 010h]
push 0
push 1
push eax
push edi
push ebp
mov ecx, ebx
call near ptr _ZN8CVehicle23CreateReplacementAtomicEP14CBaseModelInfoP7RwFrameibb
test edi, edi
je short loc_6d39cd
push 1
push offset _Z28SetVehicleAtomicVisibilityCBP8RwObjectPv
push edi
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
push 1
push offset _Z28SetVehicleAtomicVisibilityCBP7RwFramePv
push edi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 018h
loc_6d39cd:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
