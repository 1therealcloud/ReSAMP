.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpHAnimHierarchyFreeListBlockSize:byte
extern __rpHAnimHierarchyFreeListPreallocBlocks:byte
public _RpHAnimHierarchySetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpHAnimHierarchySetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpHAnimHierarchyFreeListBlockSize], eax
mov dword ptr ds:[__rpHAnimHierarchyFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
