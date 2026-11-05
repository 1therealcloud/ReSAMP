.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _carplateSetTextureAtomicCB:near
extern _materialLicenseplate:byte
extern unk_c3ef80:byte
public _ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh
public loc_6fdfeb
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr29SetupClumpAfterVehicleUpgradeEP7RpClumpP10RpMaterialh:
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_6fdfeb
xor al, al
ret
loc_6fdfeb:
mov edx, dword ptr [esp + 4]
mov cl, byte ptr [esp + 0Ch]
push 0
push offset _carplateSetTextureAtomicCB
push edx
mov byte ptr ds:[unk_c3ef80], cl
mov dword ptr ds:[_materialLicenseplate], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
