.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z21RwRasterUnlockPaletteP8RwRaster:near
extern _ZN18CCustomRoadsignMgr11pCharsetTexE:byte
extern _rasterRoadsignfont:byte
extern unk_c3ef8c:byte
public _ZN18CCustomRoadsignMgr8ShutdownEv
public loc_6fe1a8
public loc_6fe1c4
public loc_6fe1dd
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr8ShutdownEv:
mov eax, dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE]
test eax, eax
je short loc_6fe1dd
push esi
mov esi, dword ptr [eax]
mov eax, dword ptr ds:[unk_c3ef8c]
test eax, eax
je short loc_6fe1a8
push esi
mov dword ptr ds:[unk_c3ef8c], 0
call near ptr _Z21RwRasterUnlockPaletteP8RwRaster
add esp, 4
loc_6fe1a8:
mov eax, dword ptr ds:[_rasterRoadsignfont]
test eax, eax
je short loc_6fe1c4
push esi
mov dword ptr ds:[_rasterRoadsignfont], 0
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
loc_6fe1c4:
mov eax, dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE]
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE], 0
pop esi
loc_6fe1dd:
ret
db 090h,090h
.text ends
end
