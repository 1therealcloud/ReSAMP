.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _carplateSetTextureMaterialCB:near
public _carplateSetTextureAtomicCB
.text segment byte public use32 'CODE'
_carplateSetTextureAtomicCB:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
push eax
push offset _carplateSetTextureMaterialCB
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
