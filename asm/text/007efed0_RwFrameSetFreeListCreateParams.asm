.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwFrameFreeListBlockSize:byte
extern __rwFrameFreeListPreallocBlocks:byte
public _RwFrameSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwFrameSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwFrameFreeListBlockSize], eax
mov dword ptr ds:[__rwFrameFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
