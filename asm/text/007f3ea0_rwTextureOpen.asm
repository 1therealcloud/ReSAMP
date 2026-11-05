.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern _RwFreeListDestroy:near
extern _TextureDefaultFind:near
extern _TextureDefaultMipmapName:near
extern _TextureDefaultRead:near
extern _TextureRasterDefaultBuildMipmaps:near
extern _Z21RwTexDictionaryCreatev:near
extern __rwTexDictionaryFreeListBlockSize:byte
extern __rwTexDictionaryFreeListPreallocBlocks:byte
extern __rwTextureFreeListBlockSize:byte
extern __rwTextureFreeListPreallocBlocks:byte
extern _texDictTKList:byte
extern _textureTKList:byte
extern unk_c97b28:byte
extern unk_c97b4c:byte
extern unk_c97b50:byte
extern unk_c97b54:byte
extern unk_c97b78:byte
public __rwTextureOpen
public loc_7f3ef9
public loc_7f3f62
public loc_7f3ff1
.text segment byte public use32 'CODE'
__rwTextureOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rwTextureFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rwTextureFreeListBlockSize]
push esi
push 040006h
push offset unk_c97b54
mov dword ptr ds:[unk_c97b4c], eax
mov eax, dword ptr ds:[_textureTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
xor esi, esi
add esp, 018h
mov dword ptr [ecx + edx*1 + 8], eax
mov eax, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1 + 8], esi
jne short loc_7f3ef9
xor eax, eax
pop esi
ret
loc_7f3ef9:
mov edx, dword ptr ds:[__rwTexDictionaryFreeListPreallocBlocks]
mov eax, dword ptr ds:[__rwTexDictionaryFreeListBlockSize]
mov ecx, dword ptr ds:[_texDictTKList]
push 040408h
push offset unk_c97b28
push edx
push 4
push eax
push ecx
call near ptr _RwFreeListCreateAndPreallocateSpace
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
add esp, 018h
mov dword ptr [edx + ecx*1 + 0Ch], eax
mov edx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr ds:[_RwEngineInstance]
add eax, edx
cmp dword ptr [eax + 0Ch], esi
jne short loc_7f3f62
mov ecx, dword ptr [eax + 8]
push ecx
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [eax + edx*1 + 8], esi
xor eax, eax
pop esi
ret
loc_7f3f62:
mov dword ptr [eax], eax
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr ds:[_RwEngineInstance]
lea eax, [edx + ecx*1]
mov dword ptr [eax + 4], eax
mov eax, dword ptr ds:[unk_c97b50]
inc eax
mov dword ptr ds:[unk_c97b50], eax
call near ptr _Z21RwTexDictionaryCreatev
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov dword ptr ds:[unk_c97b78], eax
mov dword ptr [ecx + edx*1 + 010h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
cmp dword ptr [eax + ecx*1 + 010h], esi
jne short loc_7f3ff1
mov eax, dword ptr [eax + ecx*1 + 0Ch]
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov dword ptr [ecx + edx*1 + 0Ch], esi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov edx, dword ptr [eax + ecx*1 + 8]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[unk_c97b4c]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 8
mov dword ptr [ecx + eax*1 + 8], esi
xor eax, eax
pop esi
ret
loc_7f3ff1:
mov dword ptr [eax + ecx*1 + 01Ch], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97b4c]
mov dword ptr [edx + eax*1 + 020h], esi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov dword ptr [ecx + edx*1 + 018h], offset _TextureDefaultFind
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov dword ptr [eax + ecx*1 + 014h], offset _TextureDefaultRead
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c97b4c]
mov dword ptr [edx + eax*1 + 02Ch], offset _TextureRasterDefaultBuildMipmaps
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov dword ptr [ecx + edx*1 + 030h], offset _TextureDefaultMipmapName
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov dword ptr [eax + ecx*1 + 024h], esi
mov edx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr ds:[_RwEngineInstance]
mov word ptr [eax + edx*1 + 028h], si
mov eax, dword ptr [esp + 8]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
