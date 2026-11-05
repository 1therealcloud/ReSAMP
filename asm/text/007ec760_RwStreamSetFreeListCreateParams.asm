.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwStreamFreeListBlockSize:byte
extern __rwStreamFreeListPreallocBlocks:byte
public _RwStreamSetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwStreamSetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwStreamFreeListBlockSize], eax
mov dword ptr ds:[__rwStreamFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
