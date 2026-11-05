.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwPluginRegFreeListBlockSize:byte
extern __rwPluginRegListPreallocBlocks:byte
extern unk_c9a6c0:byte
extern unk_c9a6e4:byte
extern unk_c9a6ec:byte
public _Z21_rwPluginRegistryOpenv
public loc_80830d
.text segment byte public use32 'CODE'
_Z21_rwPluginRegistryOpenv:
mov eax, dword ptr ds:[__rwPluginRegListPreallocBlocks]
mov ecx, dword ptr ds:[__rwPluginRegFreeListBlockSize]
push 040000h
push offset unk_c9a6c0
push eax
push 4
push ecx
push 03Ch
call near ptr _RwFreeListCreateAndPreallocateSpace
add esp, 018h
mov dword ptr ds:[unk_c9a6e4], eax
test eax, eax
jne short loc_80830d
ret
loc_80830d:
mov dword ptr ds:[unk_c9a6ec], 0
mov eax, 1
ret
db 090h,090h,090h
.text ends
end
