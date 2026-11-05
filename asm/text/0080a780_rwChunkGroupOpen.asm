.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern unk_8e26d8:byte
extern unk_8e26dc:byte
extern unk_c9a6f8:byte
extern unk_c9a6fc:byte
extern unk_c9a700:byte
public __rwChunkGroupOpen
public loc_80a7d0
.text segment byte public use32 'CODE'
__rwChunkGroupOpen:
mov ecx, dword ptr ds:[unk_8e26dc]
mov edx, dword ptr ds:[unk_8e26d8]
mov eax, dword ptr [esp + 8]
push 040412h
push offset unk_c9a700
push ecx
push 4
push edx
push 021h
mov dword ptr ds:[unk_c9a6f8], eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a6f8]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c9a6f8]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
jne short loc_80a7d0
xor eax, eax
ret
loc_80a7d0:
mov eax, dword ptr ds:[unk_c9a6fc]
inc eax
mov dword ptr ds:[unk_c9a6fc], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
