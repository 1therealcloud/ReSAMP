.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwCameraFreeListBlockSize:byte
extern __rwCameraFreeListPreallocBlocks:byte
public _RwCameraSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwCameraSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwCameraFreeListBlockSize], eax
mov dword ptr ds:[__rwCameraFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
