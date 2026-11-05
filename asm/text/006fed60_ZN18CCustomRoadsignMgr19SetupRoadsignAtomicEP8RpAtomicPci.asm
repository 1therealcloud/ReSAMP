.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci:near
extern sub_6fe200:near
public _ZN18CCustomRoadsignMgr19SetupRoadsignAtomicEP8RpAtomicPci
public loc_6fed82
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr19SetupRoadsignAtomicEP8RpAtomicPci:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 018h]
push eax
push ecx
call near ptr _ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci
add esp, 8
test eax, eax
jne short loc_6fed82
pop edi
pop esi
ret
loc_6fed82:
push eax
push offset sub_6fe200
push edi
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
add esp, 0Ch
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
