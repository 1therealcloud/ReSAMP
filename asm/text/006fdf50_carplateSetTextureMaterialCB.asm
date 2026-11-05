.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z43RpGeometryReplaceOldMaterialWithNewMaterialP10RpGeometryP10RpMaterialS2_:near
extern _ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh:near
extern _materialLicenseplate:byte
extern aCarpback:byte
extern aCarplate:byte
extern strcasecmp:near
extern unk_c3ef80:byte
public _carplateSetTextureMaterialCB
public loc_6fdf8e
public loc_6fdfb2
.text segment byte public use32 'CODE'
_carplateSetTextureMaterialCB:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi]
test eax, eax
je short loc_6fdfb2
lea esi, [eax + 010h]
test esi, esi
je short loc_6fdfb2
push esi
push offset aCarplate
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_6fdf8e
mov eax, dword ptr ds:[_materialLicenseplate]
mov ecx, dword ptr [esp + 010h]
push eax
push edi
push ecx
call near ptr _Z43RpGeometryReplaceOldMaterialWithNewMaterialP10RpGeometryP10RpMaterialS2_
add esp, 0Ch
mov eax, edi
pop edi
pop esi
ret
loc_6fdf8e:
push esi
push offset aCarpback
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_6fdfb2
xor edx, edx
mov dl, byte ptr ds:[unk_c3ef80]
push edx
push edi
call near ptr _ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh
add esp, 8
loc_6fdfb2:
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
