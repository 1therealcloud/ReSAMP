.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14SetCompAlphaCBP10RpMaterialPv:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
public _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
.text segment byte public use32 'CODE'
_ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 018h]
or dword ptr [eax + 8], 040h
mov ecx, dword ptr [esp + 8]
push ecx
push offset _Z14SetCompAlphaCBP10RpMaterialPv
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
ret
db 090h
.text ends
end
