.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpLightTieFreeListBlockSize:byte
extern __rpLightTieFreeListPreallocBlocks:byte
public _RpLightTieSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpLightTieSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpLightTieFreeListBlockSize], eax
mov dword ptr ds:[__rpLightTieFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
