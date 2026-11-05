.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CCustomCarPlateMgr25SetupMaterialPlateTextureEP10RpMaterialPch:near
extern _ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh:near
extern _materialLicenseplate:byte
extern aCarpback:byte
extern aCarplate:byte
extern strcasecmp:near
extern unk_c3ef80:byte
public _materialSetCarplateTextureCB
public loc_6fe0a6
public loc_6fe0ca
.text segment byte public use32 'CODE'
_materialSetCarplateTextureCB:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
test eax, eax
push edi
je short loc_6fe0ca
lea edi, [eax + 010h]
test edi, edi
je short loc_6fe0ca
push edi
push offset aCarplate
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_6fe0a6
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov al, byte ptr ds:[unk_c3ef80]
mov dword ptr ds:[_materialLicenseplate], esi
push eax
push ecx
push esi
call near ptr _ZN18CCustomCarPlateMgr25SetupMaterialPlateTextureEP10RpMaterialPch
add esp, 0Ch
pop edi
mov eax, esi
pop esi
ret
loc_6fe0a6:
push edi
push offset aCarpback
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_6fe0ca
xor edx, edx
mov dl, byte ptr ds:[unk_c3ef80]
push edx
push esi
call near ptr _ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh
add esp, 8
loc_6fe0ca:
pop edi
mov eax, esi
pop esi
ret
db 090h
.text ends
end
