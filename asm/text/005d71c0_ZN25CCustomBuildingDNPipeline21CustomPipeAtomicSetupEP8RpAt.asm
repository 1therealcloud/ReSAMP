.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9GeometrySetUsageFlags:near
extern _Z13SetPipelineIDP8RpAtomicj:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN25CCustomBuildingDNPipeline11ObjPipelineE:byte
extern _ZN25CCustomBuildingDNPipeline23CustomPipeMaterialSetupEP10RpMaterialPv:near
public _ZN25CCustomBuildingDNPipeline21CustomPipeAtomicSetupEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline21CustomPipeAtomicSetupEP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 018h]
push 0
push offset _ZN25CCustomBuildingDNPipeline23CustomPipeMaterialSetupEP10RpMaterialPv
push edi
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
push 8
push edi
call near ptr _RpD3D9GeometrySetUsageFlags
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE]
push 053F20098h
push esi
mov dword ptr [esi + 06Ch], eax
call near ptr _Z13SetPipelineIDP8RpAtomicj
add esp, 01Ch
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
