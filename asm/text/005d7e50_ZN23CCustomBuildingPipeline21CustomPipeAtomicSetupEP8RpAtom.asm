.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13SetPipelineIDP8RpAtomicj:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN23CCustomBuildingPipeline11ObjPipelineE:byte
extern _ZN23CCustomBuildingPipeline23CustomPipeMaterialSetupEP10RpMaterialPv:near
public _ZN23CCustomBuildingPipeline21CustomPipeAtomicSetupEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingPipeline21CustomPipeAtomicSetupEP8RpAtomic:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
push 0
push offset _ZN23CCustomBuildingPipeline23CustomPipeMaterialSetupEP10RpMaterialPv
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
mov ecx, dword ptr ds:[_ZN23CCustomBuildingPipeline11ObjPipelineE]
push 053F2009Ch
push esi
mov dword ptr [esi + 06Ch], ecx
call near ptr _Z13SetPipelineIDP8RpAtomicj
add esp, 014h
mov eax, esi
pop esi
ret
.text ends
end
