.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimKeyFrameAdd:near
extern _RpHAnimKeyFrameApply:near
extern _RpHAnimKeyFrameBlend:near
extern _RpHAnimKeyFrameInterpolate:near
extern _RpHAnimKeyFrameMulRecip:near
extern _RpHAnimKeyFrameStreamGetSize:near
extern _RpHAnimKeyFrameStreamRead:near
extern _RpHAnimKeyFrameStreamWrite:near
extern _RtAnimRegisterInterpolationScheme:near
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpHAnimHierarchyFreeListBlockSize:byte
extern __rpHAnimHierarchyFreeListPreallocBlocks:byte
extern unk_c97054:byte
extern unk_c9b8cc:byte
public _HAnimOpen
public loc_7c46a4
public loc_7c46a8
.text segment byte public use32 'CODE'
_HAnimOpen:
mov eax, dword ptr ds:[__rpHAnimHierarchyFreeListPreallocBlocks]
mov ecx, dword ptr ds:[__rpHAnimHierarchyFreeListBlockSize]
sub esp, 030h
push esi
push 04011Eh
push offset unk_c97054
push eax
push 4
push ecx
push 024h
call near ptr _RwFreeListCreateAndPreallocateSpace
add esp, 018h
mov dword ptr ds:[unk_c9b8cc], eax
test eax, eax
jne short loc_7c46a4
xor esi, esi
jmp short loc_7c46a8
loc_7c46a4:
mov esi, dword ptr [esp + 038h]
loc_7c46a8:
lea edx, [esp + 4]
mov dword ptr [esp + 4], 1
push edx
mov dword ptr [esp + 0Ch], 024h
mov dword ptr [esp + 010h], 024h
mov dword ptr [esp + 014h], offset _RpHAnimKeyFrameApply
mov dword ptr [esp + 018h], offset _RpHAnimKeyFrameBlend
mov dword ptr [esp + 01Ch], offset _RpHAnimKeyFrameInterpolate
mov dword ptr [esp + 020h], offset _RpHAnimKeyFrameAdd
mov dword ptr [esp + 024h], offset _RpHAnimKeyFrameMulRecip
mov dword ptr [esp + 028h], offset _RpHAnimKeyFrameStreamRead
mov dword ptr [esp + 02Ch], offset _RpHAnimKeyFrameStreamWrite
mov dword ptr [esp + 030h], offset _RpHAnimKeyFrameStreamGetSize
mov dword ptr [esp + 034h], 0
call near ptr _RtAnimRegisterInterpolationScheme
add esp, 4
mov eax, esi
pop esi
add esp, 030h
ret
db 090h,090h,090h,090h
.text ends
end
