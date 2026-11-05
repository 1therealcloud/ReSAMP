.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv:near
extern _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici:near
extern _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict:near
extern _ZN18CVisibilityPlugins19SetFrameHierarchyIdEP7RwFramei:near
extern _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic:near
extern _ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE:byte
public _ZN8CVehicle23CreateReplacementAtomicEP14CBaseModelInfoP7RwFrameibb
public loc_6d3716
public loc_6d3797
public loc_6d37ab
public loc_6d37c9
public loc_6d37cb
public loc_6d37fd
public loc_6d3802
.text segment byte public use32 'CODE'
_ZN8CVehicle23CreateReplacementAtomicEP14CBaseModelInfoP7RwFrameibb:
mov al, byte ptr [esp + 010h]
push ebx
push ebp
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push esi
mov ebp, ecx
je short loc_6d3716
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], 1
loc_6d3716:
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 02Ch]
mov ecx, edi
mov esi, eax
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov ecx, dword ptr [ebp + 018h]
mov edi, dword ptr [esi + 4]
push esi
push ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
mov al, byte ptr [esp + 02Ch]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
je short loc_6d3797
lea eax, [edi + 010h]
mov ecx, 03F800000h
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax], ecx
mov ecx, dword ptr [eax + 0Ch]
or ecx, 020003h
push eax
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 024h], ebx
mov dword ptr [eax + 020h], ebx
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax + 038h], ebx
mov dword ptr [eax + 034h], ebx
mov dword ptr [eax + 030h], ebx
mov dword ptr [eax + 0Ch], ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push ebx
push edi
call near ptr _ZN18CVisibilityPlugins19SetFrameHierarchyIdEP7RwFramei
mov edx, dword ptr [esp + 024h]
push edi
push edx
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
add esp, 014h
jmp short loc_6d37ab
loc_6d3797:
mov eax, dword ptr [esp + 018h]
push eax
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 0Ch
loc_6d37ab:
mov ecx, dword ptr [esp + 01Ch]
and ecx, 0FFFFFFFCh
push ecx
push esi
call near ptr _ZN18CVisibilityPlugins11SetAtomicIdEP8RpAtomici
mov al, byte ptr [esp + 028h]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
pop edi
je short loc_6d37c9
push 2
jmp short loc_6d37cb
loc_6d37c9:
push 1
loc_6d37cb:
push esi
call near ptr _ZN18CVisibilityPlugins13SetAtomicFlagEP8RpAtomict
add esp, 8
lea edx, [esp + 010h]
push edx
mov byte ptr [esp + 014h], bl
mov eax, dword ptr [esi + 018h]
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 01Ch]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
je short loc_6d37fd
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic
jmp short loc_6d3802
loc_6d37fd:
push offset _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
loc_6d3802:
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
push ebx
push esi
call near ptr _ZN17CVehicleModelInfo20SetRenderPipelinesCBEP8RpAtomicPv
add esp, 8
mov eax, esi
pop esi
pop ebp
mov byte ptr ds:[_ZN22CDamageAtomicModelInfo23m_bCreateDamagedVersionE], bl
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
