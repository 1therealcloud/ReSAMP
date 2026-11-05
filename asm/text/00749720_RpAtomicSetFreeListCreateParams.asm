.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpAtomicFreeListBlockSize:byte
extern __rpAtomicFreeListPreallocBlocks:byte
public _RpAtomicSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpAtomicSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpAtomicFreeListBlockSize], eax
mov dword ptr ds:[__rpAtomicFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
