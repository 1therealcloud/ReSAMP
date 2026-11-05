.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineGetPluginOffset:near
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpSkinFreeListBlockSize:byte
extern __rpSkinFreeListPreallocBlocks:byte
extern __rpSkinPipelinesCreate:near
extern unk_c97078:byte
extern unk_c978ac:byte
extern unk_c978b0:byte
extern unk_c978b8:byte
extern unk_c978c0:byte
public _SkinOpen
public loc_7c690b
public loc_7c6920
public loc_7c6989
.text segment byte public use32 'CODE'
_SkinOpen:
mov eax, dword ptr ds:[unk_c978c0]
test eax, eax
jne near ptr loc_7c6989
push esi
push edi
push 0120h
mov esi, 1
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
je short loc_7c690b
mov esi, 3
loc_7c690b:
push 012Eh
call near ptr _RwEngineGetPluginOffset
add esp, 4
cmp eax, -1
je short loc_7c6920
or esi, 4
loc_7c6920:
push esi
call near ptr __rpSkinPipelinesCreate
mov eax, dword ptr ds:[__rpSkinFreeListPreallocBlocks]
mov ecx, dword ptr ds:[__rpSkinFreeListBlockSize]
push 040116h
push offset unk_c97078
push eax
push 4
push ecx
push 040h
call near ptr _RwFreeListCreateAndPreallocateSpace
mov edx, dword ptr ds:[_RwEngineInstance]
push 040116h
push 0400Fh
mov dword ptr ds:[unk_c978b8], eax
call dword ptr [edx + 0134h]
mov edi, eax
mov ecx, 01003h
xor eax, eax
mov dword ptr ds:[unk_c978b0], edi
rep stosd
stosw
stosb
mov eax, dword ptr ds:[unk_c978b0]
add esp, 024h
add eax, 0Fh
and al, 0F0h
pop edi
mov dword ptr ds:[unk_c978ac], eax
pop esi
loc_7c6989:
mov eax, dword ptr ds:[unk_c978c0]
inc eax
mov dword ptr ds:[unk_c978c0], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
