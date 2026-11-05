.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN17CVehicleModelInfo19SetEnvironmentMapCBEP10RpMaterialPv:near
public _ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo25SetEnvironmentMapAtomicCBEP8RpAtomicPv:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 018h]
push eax
push offset _ZN17CVehicleModelInfo19SetEnvironmentMapCBEP10RpMaterialPv
push ecx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h
.text ends
end
