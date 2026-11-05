.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rxPipesFreeListBlockSize:byte
extern __rxPipesFreeListPreallocBlocks:byte
public _RxPipelineSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RxPipelineSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rxPipesFreeListBlockSize], eax
mov dword ptr ds:[__rxPipesFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
