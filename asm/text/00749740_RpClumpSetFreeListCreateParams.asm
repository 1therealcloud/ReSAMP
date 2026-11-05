.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpClumpFreeListBlockSize:byte
extern __rpClumpFreeListPreallocBlocks:byte
public _RpClumpSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpClumpSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpClumpFreeListBlockSize], eax
mov dword ptr ds:[__rpClumpFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
