.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpSkinFreeListBlockSize:byte
extern __rpSkinFreeListPreallocBlocks:byte
public _RpSkinSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RpSkinSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rpSkinFreeListBlockSize], eax
mov dword ptr ds:[__rpSkinFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
