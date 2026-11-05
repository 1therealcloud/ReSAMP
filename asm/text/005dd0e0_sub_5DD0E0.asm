.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern setGrassMaterial:near
public _sub_5DD0E0
.text segment byte public use32 'CODE'
_sub_5DD0E0:
mov edx, dword ptr [ecx + 018h]
lea eax, [esp + 4]
push eax
push offset setGrassMaterial
push edx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
