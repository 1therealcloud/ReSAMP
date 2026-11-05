.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv:near
extern _ZN17CVehicleModelInfo19HideDamagedAtomicCBEP8RpAtomicPv:near
extern _ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic:near
extern aMoving_rotor:byte
extern aMoving_rotor2:byte
extern aWindscreen:byte
extern a_vlo:byte
extern strncmp:near
extern strstr:near
public _ZN17CVehicleModelInfo28SetAtomicRendererCB_RealHeliEP8RpAtomicPv
public loc_4c789f
public loc_4c78b8
public loc_4c78d1
public loc_4c7908
public loc_4c790f
public loc_4c7914
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo28SetAtomicRendererCB_RealHeliEP8RpAtomicPv:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx + 4]
push ebp
push esi
push edi
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov ebp, eax
add esp, 4
mov edi, offset aMoving_rotor
mov esi, ebp
mov ecx, 0Dh
xor eax, eax
repe cmpsb
jne short loc_4c789f
push offset _ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic
jmp short loc_4c7914
loc_4c789f:
mov edi, offset aMoving_rotor2
mov esi, ebp
mov ecx, 0Eh
xor edx, edx
repe cmpsb
jne short loc_4c78b8
push offset _ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic
jmp short loc_4c7914
loc_4c78b8:
push offset a_vlo
push ebp
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c78d1
push offset _ZN18CVisibilityPlugins30RenderVehicleReallyLowDetailCBEP8RpAtomic
jmp short loc_4c7914
loc_4c78d1:
mov ecx, dword ptr [ebx + 018h]
lea eax, [esp + 014h]
push eax
push offset _ZN17CVehicleModelInfo18HasAlphaMaterialCBEP10RpMaterialPv
push ecx
mov byte ptr [esp + 020h], 0
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov al, byte ptr [esp + 020h]
add esp, 0Ch
test al, al
jne short loc_4c7908
push 0Ah
push offset aWindscreen
push ebp
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4c790f
loc_4c7908:
push offset _ZN18CVisibilityPlugins28RenderVehicleHiDetailAlphaCBEP8RpAtomic
jmp short loc_4c7914
loc_4c790f:
push offset _ZN18CVisibilityPlugins23RenderVehicleHiDetailCBEP8RpAtomic
loc_4c7914:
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
db 090h
.text ends
end
