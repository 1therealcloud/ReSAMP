.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rwFrameFreeListBlockSize:byte
extern __rwFrameFreeListPreallocBlocks:byte
extern _frameTKList:byte
extern unk_c9796c:byte
extern unk_c97970:byte
extern unk_c97974:byte
public __rwFrameOpen
public loc_7eff44
.text segment byte public use32 'CODE'
__rwFrameOpen:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rwFrameFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rwFrameFreeListBlockSize]
push 04000Eh
push offset unk_c97974
mov dword ptr ds:[unk_c9796c], eax
mov eax, dword ptr ds:[_frameTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9796c]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9796c]
cmp dword ptr [eax + ecx*1], 0
jne short loc_7eff44
xor eax, eax
ret
loc_7eff44:
add eax, 0BCh
mov dword ptr [eax], eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [eax + 0BCh]
mov dword ptr [eax + 0C0h], edx
mov eax, dword ptr ds:[unk_c97970]
inc eax
mov dword ptr ds:[unk_c97970], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h
.text ends
end
