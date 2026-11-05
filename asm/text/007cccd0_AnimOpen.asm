.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rtAnimAnimationFreeListBlockSize:byte
extern __rtAnimAnimationFreeListPreallocBlocks:byte
extern unk_c9b8e0:byte
extern unk_c9bc20:byte
public _AnimOpen
public loc_7cccfd
.text segment byte public use32 'CODE'
_AnimOpen:
mov eax, dword ptr ds:[__rtAnimAnimationFreeListPreallocBlocks]
mov ecx, dword ptr ds:[__rtAnimAnimationFreeListBlockSize]
push 04001Bh
push offset unk_c9b8e0
push eax
push 4
push ecx
push 018h
call near ptr _RwFreeListCreateAndPreallocateSpace
add esp, 018h
mov dword ptr ds:[unk_c9bc20], eax
test eax, eax
jne short loc_7cccfd
ret
loc_7cccfd:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
