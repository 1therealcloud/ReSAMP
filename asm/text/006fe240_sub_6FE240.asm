.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern sub_6fe220:near
public _sub_6FE240
.text segment byte public use32 'CODE'
_sub_6FE240:
movzx eax, byte ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 018h]
push eax
push offset sub_6fe220
push ecx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
.text ends
end
