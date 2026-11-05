.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpTieFreeListBlockSize:byte
extern __rpTieFreeListPreallocBlocks:byte
public _RpTieSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpTieSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpTieFreeListBlockSize], eax
mov dword ptr ds:[__rpTieFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
