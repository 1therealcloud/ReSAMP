.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump:near
extern g_fxMan:byte
public _ZN4CPed17RemoveWeaponModelEi
public loc_5e39a6
public loc_5e39cc
public loc_5e39f7
public loc_5e3a4a
public loc_5e3a65
.text segment byte public use32 'CODE'
_ZN4CPed17RemoveWeaponModelEi:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0598h]
xor ebx, ebx
cmp eax, ebx
push edi
je short loc_5e39a6
cmp eax, 1
jne short loc_5e39cc
loc_5e39a6:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea edi, [eax + esi*1 + 05A0h]
mov eax, dword ptr [edi + 018h]
cmp eax, ebx
je short loc_5e39cc
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [edi + 018h], ebx
loc_5e39cc:
mov eax, dword ptr [esi + 04F4h]
cmp eax, ebx
je near ptr loc_5e3a65
mov ecx, dword ptr [esp + 010h]
cmp ecx, -1
je short loc_5e39f7
mov edi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push eax
call near ptr _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump
add esp, 4
cmp eax, edi
jne short loc_5e3a65
loc_5e39f7:
mov ecx, dword ptr [esi + 04F4h]
push ecx
call near ptr _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump
add esp, 4
mov ecx, eax
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, dword ptr [esi + 04F4h]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
cmp eax, ebx
je short loc_5e3a4a
mov edx, dword ptr [eax + 018h]
push edx
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
db 03Ah,0C3h ; cmp al, bl
je short loc_5e3a4a
mov eax, dword ptr [esi + 04F4h]
push ebx
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_5e3a4a:
mov ecx, dword ptr [esi + 04F4h]
push ecx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
mov dword ptr [esi + 04F4h], ebx
mov dword ptr [esi + 04F8h], ebx
loc_5e3a65:
pop edi
mov word ptr [esi + 0504h], bx
mov word ptr [esi + 0508h], bx
mov dword ptr [esi + 0740h], 0FFFFFFFFh
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
