.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwMatrixFreeListBlockSize:byte
extern __rwMatrixFreeListPreallocBlocks:byte
public _RwMatrixSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwMatrixSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwMatrixFreeListBlockSize], eax
mov dword ptr ds:[__rwMatrixFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
