.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern _RwFreeListDestroy:near
extern _RwImageSetGamma:near
extern entriesPerBlock:byte
extern numBlocksToPreallocate:byte
extern unk_8e2670:byte
extern unk_8e2694:byte
extern unk_c9a638:byte
extern unk_c9a65c:byte
extern unk_c9a660:byte
extern unk_c9a664:byte
public __rwImageOpen
public loc_8022d7
public loc_802340
public loc_8023d3
public loc_8024da
.text segment byte public use32 'CODE'
__rwImageOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[numBlocksToPreallocate]
mov edx, dword ptr ds:[entriesPerBlock]
push ebx
push 040018h
push offset unk_c9a664
mov dword ptr ds:[unk_c9a65c], eax
mov eax, dword ptr ds:[unk_8e2670]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
xor ebx, ebx
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], ebx
jne short loc_8022d7
xor eax, eax
pop ebx
ret
loc_8022d7:
mov edx, dword ptr ds:[unk_8e2694]
mov eax, dword ptr ds:[entriesPerBlock]
push 040406h
push offset unk_c9a638
push edx
push 4
push eax
push 034h
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
add esp, 018h
mov dword ptr [ecx + edx*1 + 0218h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
cmp dword ptr [eax + ecx*1 + 0218h], ebx
jne short loc_802340
mov eax, dword ptr [eax + ecx*1]
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 4
xor eax, eax
mov dword ptr [edx + ecx*1], ebx
pop ebx
ret
loc_802340:
mov dword ptr [eax + ecx*1 + 8], 0100h
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
push 01040406h
mov edx, dword ptr [eax + ecx*1 + 8]
push edx
call dword ptr [eax + 0134h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
add esp, 8
mov dword ptr [ecx + edx*1 + 4], eax
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr [ecx + edx*1 + 4]
cmp eax, ebx
jne short loc_8023d3
mov eax, dword ptr [ecx + edx*1 + 0218h]
push eax
call near ptr _RwFreeListDestroy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + edx*1 + 0218h], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr [eax + ecx*1]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 8
mov dword ptr [ecx + eax*1], ebx
xor eax, eax
pop ebx
ret
loc_8023d3:
mov byte ptr [eax], bl
mov edx, dword ptr ds:[unk_c9a660]
inc edx
push 03F800000h
mov dword ptr ds:[unk_c9a660], edx
call near ptr _RwImageSetGamma
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
push 01040018h
mov dword ptr [edx + eax*1 + 021Ch], ebx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + edx*1 + 0214h], 0100h
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr [eax + ecx*1 + 0214h]
push edx
call dword ptr [eax + 0134h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
add esp, 0Ch
mov dword ptr [ecx + edx*1 + 0210h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
cmp dword ptr [eax + ecx*1 + 0210h], ebx
jne short loc_8024da
mov ecx, dword ptr [eax + ecx*1 + 4]
push ecx
call dword ptr [eax + 0138h]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
mov dword ptr [edx + eax*1 + 4], ebx
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
mov dword ptr [ecx + edx*1 + 8], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr [eax + ecx*1 + 0218h]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov dword ptr [eax + ecx*1 + 0218h], ebx
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9a65c]
mov ecx, dword ptr [edx + eax*1]
push ecx
call near ptr _RwFreeListDestroy
mov edx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 0Ch
mov dword ptr [eax + edx*1], ebx
xor eax, eax
pop ebx
ret
loc_8024da:
mov eax, dword ptr [esp + 8]
pop ebx
ret
.text ends
end
