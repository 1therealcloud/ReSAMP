.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern _RwFreeListDestroy:near
extern __rpAtomicFreeListBlockSize:byte
extern __rpAtomicFreeListPreallocBlocks:byte
extern __rpClumpFreeListBlockSize:byte
extern __rpClumpFreeListPreallocBlocks:byte
extern _atomicTKList:byte
extern _clumpTKList:byte
extern unk_c92484:byte
extern unk_c924ac:byte
extern unk_c924b0:byte
extern unk_c924b4:byte
public _Z12_rpClumpOpenPvii
public loc_74980c
public loc_74982a
.text segment byte public use32 'CODE'
_Z12_rpClumpOpenPvii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rpAtomicFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rpAtomicFreeListBlockSize]
push 040010h
push offset unk_c92484
mov dword ptr ds:[unk_c924ac], eax
mov eax, dword ptr ds:[_atomicTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c924ac]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
je short loc_74982a
mov edx, dword ptr ds:[__rpClumpFreeListPreallocBlocks]
mov eax, dword ptr ds:[__rpClumpFreeListBlockSize]
mov ecx, dword ptr ds:[_clumpTKList]
push 040014h
push offset unk_c924b4
push edx
push 4
push eax
push ecx
call near ptr _RwFreeListCreateAndPreallocateSpace
mov edx, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
add esp, 018h
mov dword ptr [edx + ecx*1 + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
mov edx, dword ptr [eax + ecx*1 + 4]
test edx, edx
je short loc_74980c
mov eax, dword ptr ds:[unk_c924b0]
inc eax
mov dword ptr ds:[unk_c924b0], eax
mov eax, dword ptr [esp + 4]
ret
loc_74980c:
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[unk_c924ac]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [ecx + eax*1], 0
loc_74982a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
