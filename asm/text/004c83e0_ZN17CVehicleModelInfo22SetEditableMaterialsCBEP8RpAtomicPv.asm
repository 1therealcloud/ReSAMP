.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19RemoveWindowAlphaCBP10RpMaterialPv:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP10RpMaterialPv:near
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
public _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP8RpAtomicPv
public loc_4c8410
public loc_4c8423
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo22SetEditableMaterialsCBEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 2], 4
je short loc_4c8423
push edi
push esi
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
mov edi, dword ptr [esp + 014h]
add esp, 4
test ah, 010h
je short loc_4c8410
mov eax, dword ptr [esi + 018h]
push edi
push offset _Z19RemoveWindowAlphaCBP10RpMaterialPv
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
loc_4c8410:
mov ecx, dword ptr [esi + 018h]
push edi
push offset _ZN17CVehicleModelInfo22SetEditableMaterialsCBEP10RpMaterialPv
push ecx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
pop edi
loc_4c8423:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
