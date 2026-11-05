.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwPluginRegFreeListBlockSize:byte
extern __rwPluginRegListPreallocBlocks:byte
public _RwPluginRegistrySetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwPluginRegistrySetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwPluginRegFreeListBlockSize], eax
mov dword ptr ds:[__rwPluginRegListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
