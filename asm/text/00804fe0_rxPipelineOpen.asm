.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern _RxHeapCreate:near
extern _RxHeapDestroy:near
extern _RxRenderStateVectorSetDefaultRenderStateVector:near
extern __rxHeapInitialSize:byte
extern __rxPipelineMaxNodes:byte
extern __rxPipesFreeListBlockSize:byte
extern __rxPipesFreeListPreallocBlocks:byte
extern unk_c9a688:byte
extern unk_c9a6ac:byte
extern unk_c9a6b0:byte
extern unk_c9bc60:byte
public __rxPipelineOpen
public loc_80505c
public loc_80505f
.text segment byte public use32 'CODE'
__rxPipelineOpen:
mov eax, dword ptr ds:[unk_c9a6ac]
test eax, eax
jne short loc_80505c
mov eax, dword ptr ds:[__rxHeapInitialSize]
push eax
call near ptr _RxHeapCreate
add esp, 4
mov dword ptr ds:[unk_c9a6b0], eax
test eax, eax
je short loc_80505c
mov ecx, dword ptr ds:[__rxPipesFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rxPipesFreeListBlockSize]
push 040409h
push offset unk_c9a688
push ecx
push 4
push edx
push 034h
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [eax + ecx*1], 0
jne short loc_80505f
mov eax, dword ptr ds:[unk_c9a6b0]
push eax
call near ptr _RxHeapDestroy
add esp, 4
mov dword ptr ds:[unk_c9a6b0], 0
loc_80505c:
xor eax, eax
ret
loc_80505f:
mov edx, dword ptr ds:[__rxPipelineMaxNodes]
mov dword ptr [eax + ecx*1 + 038h], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
lea edx, [ecx + eax*1 + 4]
push edx
call near ptr _RxRenderStateVectorSetDefaultRenderStateVector
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 4
mov dword ptr [eax + ecx*1 + 034h], 0
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
mov dword ptr [eax + edx*1 + 030h], 0
mov eax, 1
mov dword ptr ds:[unk_c9a6ac], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
