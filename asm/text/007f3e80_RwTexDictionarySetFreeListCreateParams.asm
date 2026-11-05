.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwTexDictionaryFreeListBlockSize:byte
extern __rwTexDictionaryFreeListPreallocBlocks:byte
public _RwTexDictionarySetFreeListCreateParams
.text segment byte public use32 'CODE'
_RwTexDictionarySetFreeListCreateParams:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[__rwTexDictionaryFreeListBlockSize], eax
mov dword ptr ds:[__rwTexDictionaryFreeListPreallocBlocks], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
