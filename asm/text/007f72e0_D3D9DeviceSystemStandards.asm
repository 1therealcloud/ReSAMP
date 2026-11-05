.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9NullStandard:near
extern __rwD3D9CameraBeginUpdate:near
extern __rwD3D9CameraClear:near
extern __rwD3D9CameraEndUpdate:near
extern __rwD3D9ImageFindRasterFormat:near
extern __rwD3D9ImageGetFromRaster:near
extern __rwD3D9NativeTextureGetSize:near
extern __rwD3D9NativeTextureRead:near
extern __rwD3D9NativeTextureWrite:near
extern __rwD3D9PixelToRGB:near
extern __rwD3D9RGBToPixel:near
extern __rwD3D9RasterClear:near
extern __rwD3D9RasterClearRect:near
extern __rwD3D9RasterCreate:near
extern __rwD3D9RasterDestroy:near
extern __rwD3D9RasterGetMipLevels:near
extern __rwD3D9RasterLock:near
extern __rwD3D9RasterLockPalette:near
extern __rwD3D9RasterRender:near
extern __rwD3D9RasterRenderFast:near
extern __rwD3D9RasterRenderScaled:near
extern __rwD3D9RasterSetFromImage:near
extern __rwD3D9RasterShowRaster:near
extern __rwD3D9RasterSubRaster:near
extern __rwD3D9RasterUnlock:near
extern __rwD3D9RasterUnlockPalette:near
extern __rwD3D9SetRasterContext:near
extern __rwD3D9TextureSetRaster:near
public _D3D9DeviceSystemStandards
public loc_7f7500
public loc_7f7511
.text segment byte public use32 'CODE'
_D3D9DeviceSystemStandards:
sub esp, 0DCh
push ebx
mov ebx, dword ptr [esp + 0E4h]
push esi
mov esi, dword ptr [esp + 0F0h]
mov edx, 01Bh
mov dword ptr [esp + 8], 1
test esi, esi
mov dword ptr [esp + 0Ch], offset __rwD3D9CameraBeginUpdate
mov dword ptr [esp + 010h], 0Ah
mov dword ptr [esp + 014h], offset __rwD3D9CameraEndUpdate
mov dword ptr [esp + 018h], 015h
mov dword ptr [esp + 01Ch], offset __rwD3D9CameraClear
mov dword ptr [esp + 020h], 014h
mov dword ptr [esp + 024h], offset __rwD3D9RasterShowRaster
mov dword ptr [esp + 028h], 2
mov dword ptr [esp + 02Ch], offset __rwD3D9RGBToPixel
mov dword ptr [esp + 030h], 3
mov dword ptr [esp + 034h], offset __rwD3D9PixelToRGB
mov dword ptr [esp + 038h], 7
mov dword ptr [esp + 03Ch], offset __rwD3D9RasterSetFromImage
mov dword ptr [esp + 040h], 6
mov dword ptr [esp + 044h], offset __rwD3D9ImageGetFromRaster
mov dword ptr [esp + 048h], 5
mov dword ptr [esp + 04Ch], offset __rwD3D9RasterDestroy
mov dword ptr [esp + 050h], 4
mov dword ptr [esp + 054h], offset __rwD3D9RasterCreate
mov dword ptr [esp + 058h], 9
mov dword ptr [esp + 05Ch], offset __rwD3D9ImageFindRasterFormat
mov dword ptr [esp + 060h], 8
mov dword ptr [esp + 064h], offset __rwD3D9TextureSetRaster
mov dword ptr [esp + 068h], 0Fh
mov dword ptr [esp + 06Ch], offset __rwD3D9RasterLock
mov dword ptr [esp + 070h], 010h
mov dword ptr [esp + 074h], offset __rwD3D9RasterUnlock
mov dword ptr [esp + 078h], 017h
mov dword ptr [esp + 07Ch], offset __rwD3D9RasterLockPalette
mov dword ptr [esp + 080h], 018h
mov dword ptr [esp + 084h], offset __rwD3D9RasterUnlockPalette
mov dword ptr [esp + 088h], 0Eh
mov dword ptr [esp + 08Ch], offset __rwD3D9RasterClear
mov dword ptr [esp + 090h], 0Dh
mov dword ptr [esp + 094h], offset __rwD3D9RasterClearRect
mov dword ptr [esp + 098h], 011h
mov dword ptr [esp + 09Ch], offset __rwD3D9RasterRender
mov dword ptr [esp + 0A0h], 012h
mov dword ptr [esp + 0A4h], offset __rwD3D9RasterRenderScaled
mov dword ptr [esp + 0A8h], 013h
mov dword ptr [esp + 0ACh], offset __rwD3D9RasterRenderFast
mov dword ptr [esp + 0B0h], 0Bh
mov dword ptr [esp + 0B4h], offset __rwD3D9SetRasterContext
mov dword ptr [esp + 0B8h], 0Ch
mov dword ptr [esp + 0BCh], offset __rwD3D9RasterSubRaster
mov dword ptr [esp + 0C0h], 019h
mov dword ptr [esp + 0C4h], offset __rwD3D9NativeTextureGetSize
mov dword ptr [esp + 0C8h], edx
mov dword ptr [esp + 0CCh], offset __rwD3D9NativeTextureWrite
mov dword ptr [esp + 0D0h], 01Ah
mov dword ptr [esp + 0D4h], offset __rwD3D9NativeTextureRead
mov dword ptr [esp + 0D8h], 01Ch
mov dword ptr [esp + 0DCh], offset __rwD3D9RasterGetMipLevels
jle short loc_7f7500
push edi
mov ecx, esi
mov eax, offset _D3D9NullStandard
mov edi, ebx
rep stosd
pop edi
loc_7f7500:
dec edx
cmp esi, 1
jle short loc_7f7511
mov eax, dword ptr [esp + edx*8 + 8]
mov ecx, dword ptr [esp + edx*8 + 0Ch]
mov dword ptr [ebx + eax*4], ecx
loc_7f7511:
test edx, edx
jne short loc_7f7500
pop esi
mov eax, 1
pop ebx
add esp, 0DCh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
