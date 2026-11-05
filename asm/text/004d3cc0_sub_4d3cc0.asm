.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z20RpAnimBlendClumpInitP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _animationStyleCount:byte
extern _ifpFilesAllocated:byte
extern strcasecmp:near
extern sub_4ce090:near
extern sub_4ce6e0:near
extern unk_8aa5cc:byte
public sub_4d3cc0
public loc_4d3ce0
public loc_4d3cf4
public loc_4d3d17
public loc_4d3d71
public loc_4d3db7
public loc_4d3de3
public loc_4d3e19
public loc_4d3e22
public loc_4d3e42
.text segment byte public use32 'CODE'
sub_4d3cc0:
sub esp, 8
mov eax, dword ptr ds:[_animationStyleCount]
push esi
xor esi, esi
cmp eax, esi
mov dword ptr [esp + 8], esi
jle near ptr loc_4d3e42
push ebx
push ebp
push edi
mov ebp, offset unk_8aa5cc
nop
loc_4d3ce0:
mov eax, dword ptr ds:[_ifpFilesAllocated]
xor edi, edi
test eax, eax
jle near ptr loc_4d3e22
mov ebx, offset _ZN12CAnimManager14ms_aAnimBlocksE
loc_4d3cf4:
lea eax, [ebp - 014h]
push eax
push ebx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4d3d17
mov eax, dword ptr ds:[_ifpFilesAllocated]
inc edi
add ebx, 020h
cmp edi, eax
jl short loc_4d3cf4
jmp near ptr loc_4d3e22
loc_4d3d17:
shl edi, 5
add edi, offset _ZN12CAnimManager14ms_aAnimBlocksE
test edi, edi
je near ptr loc_4d3e22
mov al, byte ptr [edi + 010h]
test al, al
je near ptr loc_4d3e22
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov ecx, dword ptr [esi + eax*1 + 4]
test ecx, ecx
jne near ptr loc_4d3e22
mov eax, dword ptr [ebp - 4]
xor ebx, ebx
cmp eax, -1
mov dword ptr [esp + 010h], ebx
je short loc_4d3d71
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 02Ch]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Z20RpAnimBlendClumpInitP7RpClump
mov ebx, dword ptr [esp + 014h]
add esp, 4
loc_4d3d71:
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + ecx*1 + 010h], eax
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov dword ptr [esi + ecx*1 + 0Ch], eax
mov edx, dword ptr [ebp]
mov eax, dword ptr [ebp + 4]
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
push edx
push eax
push ebx
lea eax, [ebp - 014h]
push eax
add ecx, esi
call near ptr sub_4ce6e0
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov ecx, dword ptr [esi + eax*1 + 8]
xor edi, edi
test ecx, ecx
jbe short loc_4d3de3
loc_4d3db7:
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [edx + edi*8]
lea ebx, [edx + edi*8]
push ecx
lea ecx, [esi + eax*1]
call near ptr sub_4ce090
mov dx, word ptr [ebx + 4]
or word ptr [eax + 0Ah], dx
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov ecx, dword ptr [esi + eax*1 + 8]
inc edi
cmp edi, ecx
jb short loc_4d3db7
mov ebx, dword ptr [esp + 010h]
loc_4d3de3:
test ebx, ebx
je short loc_4d3e22
push ebx
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4d3e19
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_4d3e19
push 0
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_4d3e19:
push ebx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
loc_4d3e22:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_animationStyleCount]
inc eax
add ebp, 030h
add esi, 014h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_4d3ce0
pop edi
pop ebp
pop ebx
loc_4d3e42:
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
