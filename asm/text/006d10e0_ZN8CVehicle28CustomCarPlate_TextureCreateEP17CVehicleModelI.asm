.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo21GetCustomCarPlateTextEv:near
extern _ZN17CVehicleModelInfo21SetCustomCarPlateTextEPc:near
extern _ZN18CCustomCarPlateMgr18CreatePlateTextureEPch:near
public _ZN8CVehicle28CustomCarPlate_TextureCreateEP17CVehicleModelInfo
public loc_6d1133
public loc_6d1148
.text segment byte public use32 'CODE'
_ZN8CVehicle28CustomCarPlate_TextureCreateEP17CVehicleModelInfo:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov dword ptr [edi + 0588h], 0
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_6d1148
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo21GetCustomCarPlateTextEv
test eax, eax
je short loc_6d1133
mov cl, byte ptr [esi + 031h]
mov byte ptr [esp + 0Ch], cl
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr _ZN18CCustomCarPlateMgr18CreatePlateTextureEPch
add esp, 8
push 0
mov ecx, esi
mov dword ptr [edi + 0588h], eax
call near ptr _ZN17CVehicleModelInfo21SetCustomCarPlateTextEPc
pop edi
mov byte ptr [esi + 031h], 0FFh
mov al, 1
pop esi
ret 4
loc_6d1133:
mov eax, dword ptr [esi + 024h]
mov eax, dword ptr [eax]
inc dword ptr [eax + 054h]
mov dword ptr [edi + 0588h], eax
pop edi
mov al, 1
pop esi
ret 4
loc_6d1148:
pop edi
xor al, al
pop esi
ret 4
db 090h
.text ends
end
