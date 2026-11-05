.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwCameraFreeListBlockSize:byte
extern __rwCameraFreeListPreallocBlocks:byte
extern _cameraTKList:byte
extern unk_c9793c:byte
extern unk_c97960:byte
extern unk_c97964:byte
public __rwCameraOpen
public loc_7ee164
.text segment byte public use32 'CODE'
__rwCameraOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rwCameraFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rwCameraFreeListBlockSize]
push 040005h
push offset unk_c9793c
mov dword ptr ds:[unk_c97960], eax
mov eax, dword ptr ds:[_cameraTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97960]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c97960]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
jne short loc_7ee164
xor eax, eax
ret
loc_7ee164:
mov eax, dword ptr ds:[unk_c97964]
inc eax
mov dword ptr ds:[unk_c97964], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
