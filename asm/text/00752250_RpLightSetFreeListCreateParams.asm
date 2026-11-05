.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpLightFreeListBlockSize:byte
extern __rpLightFreeListPreallocBlocks:byte
public _RpLightSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpLightSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpLightFreeListBlockSize], eax
mov dword ptr ds:[__rpLightFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
