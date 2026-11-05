.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpMaterialFreeListBlockSize:byte
extern __rpMaterialFreeListPreallocBlocks:byte
extern _materialTKList:byte
extern unk_c924ec:byte
extern unk_c92514:byte
extern unk_c92518:byte
public _Z15_rpMaterialOpenPvii
public loc_74d934
.text segment byte public use32 'CODE'
_Z15_rpMaterialOpenPvii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rpMaterialFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rpMaterialFreeListBlockSize]
push 040007h
push offset unk_c924ec
mov dword ptr ds:[unk_c92514], eax
mov eax, dword ptr ds:[_materialTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c92514]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c92514]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
jne short loc_74d934
xor eax, eax
ret
loc_74d934:
mov eax, dword ptr ds:[unk_c92518]
inc eax
mov dword ptr ds:[unk_c92518], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
