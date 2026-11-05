.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _atomicSetCarplateTextureCB:near
extern _materialLicenseplate:byte
extern unk_c3ef80:byte
public _ZN18CCustomCarPlateMgr10SetupClumpEP7RpClumpPch
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr10SetupClumpEP7RpClumpPch:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov al, byte ptr [esp + 0Ch]
push ecx
push offset _atomicSetCarplateTextureCB
push edx
mov byte ptr ds:[unk_c3ef80], al
mov dword ptr ds:[_materialLicenseplate], 0
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr ds:[_materialLicenseplate]
add esp, 0Ch
ret
.text ends
end
