.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CWeapon__AddGunshell:near
extern _ZN10FxSystem_c12SetOffsetPosEP5RwV3d:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity:near
extern _ZN8CVehicle15GetPlaneNumGunsEv:near
extern _Znaj:near
extern aGunflash:byte
extern g_fxMan:byte
extern unk_c1cc19:byte
public _ZN8CVehicle16DoPlaneGunFireFXEP7CWeaponR7CVectorS3_i
public loc_6d4b30
public loc_6d4b49
public loc_6d4b70
public loc_6d4b72
public loc_6d4b92
public loc_6d4bbb
public loc_6d4c00
public loc_6d4c19
public loc_6d4c3c
public loc_6d4c3e
public loc_6d4c5e
public loc_6d4c7e
public loc_6d4c83
public loc_6d4cb5
public loc_6d4d1c
.text segment byte public use32 'CODE'
_ZN8CVehicle16DoPlaneGunFireFXEP7CWeaponR7CVectorS3_i:
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0594h]
cmp eax, 4
push edi
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
jne near ptr loc_6d4bbb
mov eax, dword ptr [esi + 09D4h]
test eax, eax
jne short loc_6d4b49
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
shl eax, 2
push eax
call near ptr _Znaj
add esp, 4
mov ecx, esi
mov dword ptr [esi + 09D4h], eax
xor edx, edx
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
test eax, eax
jle short loc_6d4b49
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6d4b30:
mov eax, dword ptr [esi + 09D4h]
mov dword ptr [eax + edx*4], 0
mov ecx, esi
inc edx
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
cmp edx, eax
jl short loc_6d4b30
loc_6d4b49:
mov eax, dword ptr [esi + 09D4h]
test eax, eax
je near ptr loc_6d4c83
mov edi, dword ptr [esp + 030h]
cmp dword ptr [eax + edi*4], 0
jne short loc_6d4b92
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6d4b70
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_6d4b72
loc_6d4b70:
xor eax, eax
loc_6d4b72:
push 0
push eax
lea ecx, [esp + 01Ch]
push ecx
push offset aGunflash
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov edx, dword ptr [esi + 09D4h]
mov dword ptr [edx + edi*4], eax
loc_6d4b92:
mov eax, dword ptr [esi + 09D4h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je near ptr loc_6d4c83
mov edx, dword ptr [esp + 028h]
push edx
call near ptr _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
mov eax, dword ptr [esi + 09D4h]
mov ecx, dword ptr [eax + edi*4]
jmp near ptr loc_6d4c7e
loc_6d4bbb:
cmp eax, 3
jne near ptr loc_6d4d1c
mov eax, dword ptr [esi + 0A0Ch]
test eax, eax
jne short loc_6d4c19
mov ecx, esi
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
shl eax, 2
push eax
call near ptr _Znaj
add esp, 4
mov ecx, esi
mov dword ptr [esi + 0A0Ch], eax
xor edx, edx
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
test eax, eax
jle short loc_6d4c19
jmp short loc_6d4c00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6d4c00:
mov ecx, dword ptr [esi + 0A0Ch]
mov dword ptr [ecx + edx*4], 0
mov ecx, esi
inc edx
call near ptr _ZN8CVehicle15GetPlaneNumGunsEv
cmp edx, eax
jl short loc_6d4c00
loc_6d4c19:
mov eax, dword ptr [esi + 0A0Ch]
test eax, eax
je short loc_6d4c83
mov edi, dword ptr [esp + 030h]
cmp dword ptr [eax + edi*4], 0
jne short loc_6d4c5e
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_6d4c3c
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_6d4c3e
loc_6d4c3c:
xor eax, eax
loc_6d4c3e:
push 0
push eax
lea edx, [esp + 01Ch]
push edx
push offset aGunflash
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov ecx, dword ptr [esi + 0A0Ch]
mov dword ptr [ecx + edi*4], eax
loc_6d4c5e:
mov edx, dword ptr [esi + 0A0Ch]
mov ecx, dword ptr [edx + edi*4]
test ecx, ecx
je short loc_6d4c83
mov eax, dword ptr [esp + 028h]
push eax
call near ptr _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
mov ecx, dword ptr [esi + 0A0Ch]
mov ecx, dword ptr [ecx + edi*4]
loc_6d4c7e:
call near ptr _ZN10FxSystem_c4PlayEv
loc_6d4c83:
mov al, byte ptr ds:[unk_c1cc19]
test al, al
mov edi, dword ptr [esp + 02Ch]
je short loc_6d4cb5
mov ecx, dword ptr [esp + 024h]
push 03F000000h
lea edx, [esp + 0Ch]
push edx
push edi
push esi
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03DCCCCCDh
call near ptr CWeapon__AddGunshell
loc_6d4cb5:
push 0
push 0
push 0
push 0
push 03ECCCCCDh
push 03F000000h
push 040400000h
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 030h], 0
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 034h], 0
mov edx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi + 4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 8]
mov dword ptr [edx + 4], ecx
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
add esp, 038h
loc_6d4d1c:
pop edi
pop esi
add esp, 018h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
