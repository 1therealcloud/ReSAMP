.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rtAnimAnimationFreeListBlockSize:byte
extern __rtAnimAnimationFreeListPreallocBlocks:byte
public _RtAnimAnimationFreeListCreateParams
.text segment byte public use32 'CODE'
_RtAnimAnimationFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rtAnimAnimationFreeListBlockSize], eax
mov dword ptr ds:[__rtAnimAnimationFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
