.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _materialSetCarplateTextureCB:near
public _atomicSetCarplateTextureCB
.text segment byte public use32 'CODE'
_atomicSetCarplateTextureCB:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 018h]
push eax
push offset _materialSetCarplateTextureCB
push ecx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h
.text ends
end
