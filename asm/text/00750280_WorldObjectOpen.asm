.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern _RwFreeListDestroy:near
extern __rpLightTieFreeListBlockSize:byte
extern __rpLightTieFreeListPreallocBlocks:byte
extern __rpTieFreeListBlockSize:byte
extern __rpTieFreeListPreallocBlocks:byte
extern unk_c92554:byte
extern unk_c92578:byte
extern unk_c9259c:byte
extern unk_c925a0:byte
public _WorldObjectOpen
public loc_7502d0
public loc_750338
.text segment byte public use32 'CODE'
_WorldObjectOpen:
mov ecx, dword ptr ds:[__rpTieFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rpTieFreeListBlockSize]
mov eax, dword ptr [esp + 8]
push 040507h
push offset unk_c92578
push ecx
push 4
push edx
push 018h
mov dword ptr ds:[unk_c9259c], eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
jne short loc_7502d0
xor eax, eax
ret
loc_7502d0:
mov edx, dword ptr ds:[__rpLightTieFreeListPreallocBlocks]
mov eax, dword ptr ds:[__rpLightTieFreeListBlockSize]
push 040507h
push offset unk_c92554
push edx
push 4
push eax
push 018h
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
add esp, 018h
mov dword ptr [ecx + edx*1 + 4], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [eax + ecx*1 + 4]
test edx, edx
jne short loc_750338
mov eax, dword ptr [eax + ecx*1]
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
xor eax, eax
mov dword ptr [edx + ecx*1], 0
ret
loc_750338:
mov word ptr [eax + 8], 1
mov eax, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + eax*1 + 8], 0
mov eax, dword ptr ds:[unk_c925a0]
inc eax
mov dword ptr ds:[unk_c925a0], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
