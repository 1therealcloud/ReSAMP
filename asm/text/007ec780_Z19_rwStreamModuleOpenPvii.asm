.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwStreamFreeListBlockSize:byte
extern __rwStreamFreeListPreallocBlocks:byte
extern unk_c97908:byte
extern unk_c9792c:byte
extern unk_c97930:byte
public _Z19_rwStreamModuleOpenPvii
public loc_7ec7d0
.text segment byte public use32 'CODE'
_Z19_rwStreamModuleOpenPvii:
mov ecx, dword ptr ds:[__rwStreamFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rwStreamFreeListBlockSize]
mov eax, dword ptr [esp + 8]
push 040404h
push offset unk_c97908
push ecx
push 4
push edx
push 024h
mov dword ptr ds:[unk_c9792c], eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9792c]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c9792c]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
jne short loc_7ec7d0
xor eax, eax
ret
loc_7ec7d0:
mov eax, dword ptr ds:[unk_c97930]
inc eax
mov dword ptr ds:[unk_c97930], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
