.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AddAvailablePaletteIndex:near
extern _PaletteFreeList:byte
extern _RwEngineInstance:byte
extern __RwD3D9RasterExtOffset:byte
extern __rwD3D9RWGetRasterStage:near
extern __rwD3D9RWSetRasterStage:near
extern __rwD3D9VideoMemoryRasters??DestroyFreeList:near
extern sub_730b70:near
extern unk_c97c2c:byte
public __rwD3D9RasterDestroy
public loc_4cbb11
public loc_4cbb29
public loc_4cbb4b
public loc_4cbb92
public loc_4cbba4
public loc_4cbbbd
public loc_4cbc04
public loc_4cbc16
public loc_4cbc2e
public loc_4cbc4f
public loc_4cbc78
public loc_4cbc7e
public loc_4cbc84
public loc_4cbc89
public loc_4cbc94
.text segment byte public use32 'CODE'
__rwD3D9RasterDestroy:
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
lea edi, [eax + esi*1]
xor ebx, ebx
loc_4cbb11:
push ebx
call near ptr __rwD3D9RWGetRasterStage
add esp, 4
cmp eax, esi
jne short loc_4cbb29
push ebx
push 0
call near ptr __rwD3D9RWSetRasterStage
add esp, 8
loc_4cbb29:
inc ebx
cmp ebx, 8
jb short loc_4cbb11
cmp dword ptr [esi], esi
db 0Fh,085h,047h,01h,00h,00h ; jne 0x4cbc7e
movzx eax, byte ptr [esi + 020h]
cmp eax, 5
db 0Fh,087h,034h,01h,00h,00h ; ja 0x4cbc78
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4cbc94]
dd offset loc_4cbc94
loc_4cbb4b:
mov al, byte ptr [esi + 021h]
test al, al
js near ptr loc_4cbc89
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4cbb92
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
mov ecx, dword ptr [edi + 4]
mov esi, dword ptr [ecx + 0400h]
call near ptr _AddAvailablePaletteIndex
mov edx, dword ptr [edi + 4]
mov eax, dword ptr ds:[_PaletteFreeList]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edx
push eax
call dword ptr [ecx + 0148h]
add esp, 8
mov dword ptr [edi + 4], 0
jmp short loc_4cbba4
loc_4cbb92:
mov eax, dword ptr [edi + 018h]
cmp eax, 046h
jl short loc_4cbba4
cmp eax, 050h
jg short loc_4cbba4
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
loc_4cbba4:
mov edi, dword ptr [edi]
test edi, edi
je near ptr loc_4cbc89
mov edx, dword ptr [edi]
push edi
call dword ptr [edx + 8]
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_4cbbbd:
mov al, byte ptr [esi + 021h]
test al, al
js near ptr loc_4cbc89
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4cbc04
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
mov eax, dword ptr [edi + 4]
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
jmp short loc_4cbc16
loc_4cbc04:
mov eax, dword ptr [edi + 018h]
cmp eax, 046h
jl short loc_4cbc16
cmp eax, 050h
jg short loc_4cbc16
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
loc_4cbc16:
mov edi, dword ptr [edi]
test edi, edi
je short loc_4cbc89
push edi
call near ptr sub_730b70
add esp, 4
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_4cbc2e:
mov al, byte ptr [esi + 021h]
test al, al
js short loc_4cbc89
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
mov edi, dword ptr [edi]
test edi, edi
je short loc_4cbc89
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx + 8]
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_4cbc4f:
mov al, byte ptr [esi + 021h]
test al, al
js short loc_4cbc89
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
mov edi, dword ptr [edi]
cmp edi, dword ptr ds:[unk_c97c2c]
je short loc_4cbc89
test edi, edi
je short loc_4cbc89
mov edx, dword ptr [edi]
push edi
call dword ptr [edx + 8]
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_4cbc78:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_4cbc7e:
cmp byte ptr [esi + 020h], 2
jne short loc_4cbc89
loc_4cbc84:
call near ptr __rwD3D9VideoMemoryRasters??DestroyFreeList
loc_4cbc89:
pop edi
pop esi
mov eax, 1
pop ebx
ret
mov edi, edi
loc_4cbc94:
dd offset loc_4cbb4b
dd offset loc_4cbc4f
dd offset loc_4cbc84
dd offset loc_4cbc78
dd offset loc_4cbbbd
dd offset loc_4cbc2e
nop
nop
nop
nop
.text ends
end
