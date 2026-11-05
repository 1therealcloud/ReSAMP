.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AddAvailablePaletteIndex:near
extern _MaxPaletteIndexFree:byte
extern _PaletteFreeList:byte
extern _PaletteIndexFree:byte
extern _RwEngineInstance:byte
extern _VideoMemoryRasters:byte
extern _VideoMemoryRastersFreeList:byte
extern __RwD3DDevice:byte
extern __rwD3D9CheckRasterSize:near
extern __rwFreeListCreate:near
extern __rwRasterConvTable:byte
extern _gtaD3D9CreateTexture:near
extern _rxD3D9VideoMemoryRasterListAdd:near
extern unk_85c675:byte
extern unk_b4e9f0:byte
public _rwD3D9CreateTextureRaster
public loc_4cb7f0
public loc_4cb802
public loc_4cb826
public loc_4cb85f
public loc_4cb86e
public loc_4cb874
public loc_4cb87f
public loc_4cb8e4
public loc_4cb923
public loc_4cb93d
public loc_4cb93f
public loc_4cb943
public loc_4cb97b
public loc_4cb981
public loc_4cb9b7
.text segment byte public use32 'CODE'
_rwD3D9CreateTextureRaster:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ah, byte ptr [ecx + 023h]
push esi
mov esi, eax
and eax, 0F00h
test esi, 06000h
jne short loc_4cb7f0
mov edx, esi
shr edx, 8
and edx, 0Fh
mov eax, dword ptr [edx*8 + __rwRasterConvTable]
mov dword ptr [edi + 018h], eax
jmp near ptr loc_4cb87f
loc_4cb7f0:
cmp eax, 0600h
je short loc_4cb802
cmp eax, 0500h
je short loc_4cb802
xor eax, eax
pop esi
ret
loc_4cb802:
mov eax, dword ptr ds:[_PaletteFreeList]
test eax, eax
jne short loc_4cb826
push 030411h
push 4
push 040h
push 0404h
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[_PaletteFreeList], eax
loc_4cb826:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 030411h
push eax
call dword ptr [ecx + 0144h]
add esp, 8
test eax, eax
mov dword ptr [edi + 4], eax
je short loc_4cb874
mov ecx, dword ptr ds:[_MaxPaletteIndexFree]
test ecx, ecx
je short loc_4cb85f
mov edx, dword ptr ds:[_PaletteIndexFree]
dec ecx
mov dword ptr ds:[_MaxPaletteIndexFree], ecx
movzx ecx, word ptr [edx + ecx*2]
jmp short loc_4cb86e
loc_4cb85f:
mov edx, dword ptr ds:[unk_b4e9f0]
mov ecx, edx
inc edx
mov dword ptr ds:[unk_b4e9f0], edx
loc_4cb86e:
mov dword ptr [eax + 0400h], ecx
loc_4cb874:
mov ecx, dword ptr [esp + 8]
mov dword ptr [edi + 018h], 029h
loc_4cb87f:
mov eax, esi
shr eax, 8
and eax, 0Fh
mov dl, byte ptr [eax*8 + unk_85c675]
push ebx
mov byte ptr [edi + 8], dl
movzx eax, byte ptr [ecx + 020h]
push ebp
or eax, esi
push eax
lea ebp, [ecx + 010h]
lea ebx, [ecx + 0Ch]
push ebp
push ebx
call near ptr __rwD3D9CheckRasterSize
mov al, byte ptr [edi + 9]
add esp, 0Ch
test al, 0Fh
je short loc_4cb8e4
mov edx, dword ptr [edi + 018h]
push 0
mov eax, dword ptr ds:[__RwD3DDevice]
push edi
mov ecx, dword ptr [eax]
push 1
push edx
mov dl, byte ptr [edi + 0Ah]
and dl, 0Fh
neg dl
sbb edx, edx
shr esi, 0Fh
and edx, 0400h
push edx
mov edx, dword ptr [ebx]
not esi
and esi, 1
push esi
push edx
push eax
call dword ptr [ecx + 064h]
jmp short loc_4cb93d
loc_4cb8e4:
mov eax, dword ptr [edi + 018h]
cmp eax, 046h
jl short loc_4cb923
cmp eax, 050h
jg short loc_4cb923
mov ecx, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ecx]
push 0
push edi
push 0
push eax
mov eax, dword ptr [ebp]
push 2
push 1
push eax
mov eax, dword ptr [ebx]
push eax
push ecx
call dword ptr [edx + 05Ch]
mov esi, eax
test esi, esi
jl short loc_4cb943
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _rxD3D9VideoMemoryRasterListAdd
add esp, 4
jmp short loc_4cb93f
loc_4cb923:
mov edx, dword ptr [ebp]
push edi
shr esi, 0Fh
push eax
mov eax, dword ptr [ebx]
not esi
and esi, 1
push esi
push edx
push eax
call near ptr _gtaD3D9CreateTexture
add esp, 014h
loc_4cb93d:
mov esi, eax
loc_4cb93f:
test esi, esi
jge short loc_4cb981
loc_4cb943:
cmp dword ptr [edi + 018h], 029h
jne short loc_4cb97b
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4cb97b
mov esi, dword ptr [eax + 0400h]
call near ptr _AddAvailablePaletteIndex
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr ds:[_PaletteFreeList]
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
push edx
call dword ptr [eax + 0148h]
add esp, 8
mov dword ptr [edi + 4], 0
loc_4cb97b:
pop ebp
pop ebx
xor eax, eax
pop esi
ret
loc_4cb981:
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4cb9b7
mov ecx, dword ptr ds:[_VideoMemoryRastersFreeList]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030411h
push ecx
call dword ptr [edx + 0144h]
mov edx, dword ptr ds:[_VideoMemoryRasters]
mov ecx, dword ptr [esp + 018h]
add esp, 8
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov dword ptr ds:[_VideoMemoryRasters], eax
loc_4cb9b7:
pop ebp
pop ebx
mov eax, 1
pop esi
ret
.text ends
end
