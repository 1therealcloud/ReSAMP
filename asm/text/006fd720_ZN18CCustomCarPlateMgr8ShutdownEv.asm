.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN18CCustomCarPlateMgr11pCharsetTexE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore9RemoveTxdEi:near
extern _rasterPlatecharset:byte
extern _texPlateback1:byte
extern _texPlatecharset:byte
extern aVehicle:byte
public _ZN18CCustomCarPlateMgr8ShutdownEv
public loc_6fd754
public loc_6fd760
public loc_6fd775
public loc_6fd79a
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr8ShutdownEv:
mov eax, dword ptr ds:[_texPlatecharset]
test eax, eax
je short loc_6fd754
mov eax, dword ptr [eax]
push eax
call near ptr _Z14RwRasterUnlockP8RwRaster
mov ecx, dword ptr ds:[_texPlatecharset]
push ecx
mov dword ptr ds:[_rasterPlatecharset], 0
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 8
mov dword ptr ds:[_texPlatecharset], 0
loc_6fd754:
push esi
mov esi, offset _texPlateback1
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6fd760:
mov eax, dword ptr [esi]
test eax, eax
je short loc_6fd775
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_6fd775:
add esi, 4
cmp esi, offset _ZN18CCustomCarPlateMgr11pCharsetTexE
jl short loc_6fd760
push offset aVehicle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
cmp eax, -1
pop esi
je short loc_6fd79a
push eax
call near ptr _ZN9CTxdStore9RemoveTxdEi
pop ecx
loc_6fd79a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
