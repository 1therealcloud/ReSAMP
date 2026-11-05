.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _Z33forceLinearFilteringMatTexturesCBP10RpMaterialPv:near
public _Z30SetFilterModeOnAtomicsTexturesP8RpAtomic19RwTextureFilterMode
.text segment byte public use32 'CODE'
_Z30SetFilterModeOnAtomicsTexturesP8RpAtomic19RwTextureFilterMode:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 018h]
push eax
push offset _Z33forceLinearFilteringMatTexturesCBP10RpMaterialPv
push edx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov al, 1
ret
db 090h,090h,090h
.text ends
end
