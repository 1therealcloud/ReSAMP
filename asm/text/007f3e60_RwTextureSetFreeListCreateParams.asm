.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwTextureFreeListBlockSize:byte
extern __rwTextureFreeListPreallocBlocks:byte
public _RwTextureSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwTextureSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwTextureFreeListBlockSize], eax
mov dword ptr ds:[__rwTextureFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
