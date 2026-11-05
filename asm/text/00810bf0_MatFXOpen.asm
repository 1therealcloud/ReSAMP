.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpMatFXMaterialDataFreeListBlockSize:byte
extern __rpMatFXMaterialDataFreeListPreallocBlocks:byte
extern __rpMatFXPipelinesCreate:near
extern unk_c9ab50:byte
extern unk_c9ab7c:byte
extern unk_c9ab80:byte
public _MatFXOpen
public loc_810c26
public loc_810c30
.text segment byte public use32 'CODE'
_MatFXOpen:
mov eax, dword ptr ds:[unk_c9ab7c]
test eax, eax
jne short loc_810c30
mov eax, dword ptr ds:[__rpMatFXMaterialDataFreeListPreallocBlocks]
mov ecx, dword ptr ds:[__rpMatFXMaterialDataFreeListBlockSize]
push 040120h
push offset unk_c9ab50
push eax
push 4
push ecx
push 034h
call near ptr _RwFreeListCreateAndPreallocateSpace
add esp, 018h
mov dword ptr ds:[unk_c9ab80], eax
test eax, eax
jne short loc_810c26
ret
loc_810c26:
call near ptr __rpMatFXPipelinesCreate
test eax, eax
jne short loc_810c30
ret
loc_810c30:
mov eax, dword ptr ds:[unk_c9ab7c]
inc eax
mov dword ptr ds:[unk_c9ab7c], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
