.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MaxPaletteIndexFree:byte
extern _NumPaletteIndexFree:byte
extern _PaletteFreeList:byte
extern _PaletteIndexFree:byte
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern __rwD3D9VideoMemoryRastersClose:near
extern unk_b4e9f0:byte
public __rwD3D9RasterClose
public loc_4cc1a8
public loc_4cc1c0
.text segment byte public use32 'CODE'
__rwD3D9RasterClose:
push esi
call near ptr __rwD3D9VideoMemoryRastersClose
mov eax, dword ptr ds:[_PaletteIndexFree]
xor esi, esi
cmp eax, esi
mov dword ptr ds:[_MaxPaletteIndexFree], esi
mov dword ptr ds:[_NumPaletteIndexFree], esi
mov dword ptr ds:[unk_b4e9f0], esi
je short loc_4cc1a8
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr ds:[_PaletteIndexFree], esi
loc_4cc1a8:
mov eax, dword ptr ds:[_PaletteFreeList]
cmp eax, esi
je short loc_4cc1c0
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[_PaletteFreeList], esi
loc_4cc1c0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
