.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN18CCustomCarPlateMgr18CreatePlateTextureEPch:near
public _ZN18CCustomCarPlateMgr25SetupMaterialPlateTextureEP10RpMaterialPch
public loc_6fe02d
public loc_6fe049
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr25SetupMaterialPlateTextureEP10RpMaterialPch:
push edi
mov edi, dword ptr [esp + 8]
test edi, edi
jne short loc_6fe02d
xor eax, eax
pop edi
ret
loc_6fe02d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push esi
push eax
push ecx
call near ptr _ZN18CCustomCarPlateMgr18CreatePlateTextureEPch
mov esi, eax
add esp, 8
test esi, esi
jne short loc_6fe049
pop esi
pop edi
ret
loc_6fe049:
push esi
push edi
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
pop esi
mov eax, edi
pop edi
ret
db 090h,090h
.text ends
end
