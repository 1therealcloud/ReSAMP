.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpUVAnimCustomDataFreeListBlockSize:byte
extern __rpUVAnimCustomDataFreeListPreallocBlocks:byte
public _RpUVAnimSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpUVAnimSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpUVAnimCustomDataFreeListBlockSize], eax
mov dword ptr ds:[__rpUVAnimCustomDataFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
