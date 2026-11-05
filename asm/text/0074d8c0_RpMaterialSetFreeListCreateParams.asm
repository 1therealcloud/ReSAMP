.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMaterialFreeListBlockSize:byte
extern __rpMaterialFreeListPreallocBlocks:byte
public _RpMaterialSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpMaterialSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpMaterialFreeListBlockSize], eax
mov dword ptr ds:[__rpMaterialFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
