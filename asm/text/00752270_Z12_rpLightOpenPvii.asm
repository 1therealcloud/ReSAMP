.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListCreateAndPreallocateSpace:near
extern __rpLightFreeListBlockSize:byte
extern __rpLightFreeListPreallocBlocks:byte
extern _lightTKList:byte
extern unk_c925b4:byte
extern unk_c925d8:byte
extern unk_c925dc:byte
public _Z12_rpLightOpenPvii
public loc_7522d1
.text segment byte public use32 'CODE'
_Z12_rpLightOpenPvii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[__rpLightFreeListPreallocBlocks]
mov edx, dword ptr ds:[__rpLightFreeListBlockSize]
push 040012h
push offset unk_c925b4
mov dword ptr ds:[unk_c925d8], eax
mov eax, dword ptr ds:[_lightTKList]
push ecx
push 4
push edx
push eax
call near ptr _RwFreeListCreateAndPreallocateSpace
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c925d8]
add esp, 018h
mov dword ptr [ecx + edx*1], eax
mov eax, dword ptr ds:[unk_c925d8]
mov ecx, dword ptr ds:[_RwEngineInstance]
cmp dword ptr [ecx + eax*1], 0
je short loc_7522d1
mov eax, dword ptr ds:[unk_c925dc]
inc eax
mov dword ptr ds:[unk_c925dc], eax
mov eax, dword ptr [esp + 4]
ret
loc_7522d1:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
