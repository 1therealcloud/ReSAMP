.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMatFXMaterialDataFreeListBlockSize:byte
extern __rpMatFXMaterialDataFreeListPreallocBlocks:byte
public _RpMatFXMaterialDataSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpMatFXMaterialDataSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpMatFXMaterialDataFreeListBlockSize], eax
mov dword ptr ds:[__rpMatFXMaterialDataFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
