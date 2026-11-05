.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _RwFreeListForAllUsed:near
extern __rwFreeListAllocReal:near
extern _rwDestroyEntry:near
extern unk_c9a6e4:byte
extern unk_c9a6e8:byte
extern unk_c9a6ec:byte
public _Z22_rwPluginRegistryClosev
public loc_80835e
public loc_808371
public loc_80839e
public loc_8083aa
public loc_8083ca
public loc_8083de
.text segment byte public use32 'CODE'
_Z22_rwPluginRegistryClosev:
mov eax, dword ptr ds:[unk_c9a6e4]
push ebx
xor ebx, ebx
cmp eax, ebx
je near ptr loc_8083de
push eax
push offset _rwDestroyEntry
push eax
call near ptr _RwFreeListForAllUsed
mov eax, dword ptr ds:[_RwEngineInstance]
add esp, 0Ch
cmp dword ptr [eax + 0144h], offset __rwFreeListAllocReal
je short loc_8083ca
mov eax, dword ptr ds:[unk_c9a6ec]
push ebp
xor ebp, ebp
cmp eax, ebx
jbe short loc_8083aa
push esi
push edi
loc_80835e:
mov ecx, dword ptr ds:[unk_c9a6e8]
mov edx, dword ptr [ecx + ebp*4]
mov eax, dword ptr [edx + 010h]
cmp eax, ebx
je short loc_80839e
mov edi, dword ptr [eax + 038h]
loc_808371:
mov esi, dword ptr [eax + 030h]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0148h]
add esp, 8
cmp esi, ebx
mov eax, esi
jne short loc_808371
cmp edi, ebx
je short loc_80839e
cmp dword ptr [edi + 010h], ebx
je short loc_80839e
mov ecx, dword ptr [edi + 4]
mov dword ptr [edi + 010h], ebx
mov dword ptr [edi], ecx
mov dword ptr [edi + 014h], ebx
loc_80839e:
mov eax, dword ptr ds:[unk_c9a6ec]
inc ebp
cmp ebp, eax
jb short loc_80835e
pop edi
pop esi
loc_8083aa:
mov eax, dword ptr ds:[unk_c9a6e8]
pop ebp
cmp eax, ebx
je short loc_8083ca
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c9a6e8], ebx
loc_8083ca:
mov eax, dword ptr ds:[unk_c9a6e4]
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c9a6e4], ebx
loc_8083de:
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
