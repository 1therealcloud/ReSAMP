.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwRasterFreeListBlockSize:byte
extern __rwRasterFreeListPreallocBlocks:byte
public _RwRasterSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwRasterSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwRasterFreeListBlockSize], eax
mov dword ptr ds:[__rwRasterFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
