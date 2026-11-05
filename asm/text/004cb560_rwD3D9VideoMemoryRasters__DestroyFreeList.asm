.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _VideoMemoryRasters:byte
extern _VideoMemoryRastersFreeList:byte
public __rwD3D9VideoMemoryRasters??DestroyFreeList
public loc_4cb570
public loc_4cb57e
public loc_4cb58a
public loc_4cb597
public loc_4cb5ad
.text segment byte public use32 'CODE'
__rwD3D9VideoMemoryRasters??DestroyFreeList:
mov edx, dword ptr ds:[_VideoMemoryRasters]
xor ecx, ecx
test edx, edx
mov eax, edx
je short loc_4cb5ad
mov edi, edi
loc_4cb570:
cmp dword ptr [eax], esi
je short loc_4cb57e
mov ecx, eax
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_4cb570
ret
loc_4cb57e:
test ecx, ecx
je short loc_4cb58a
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
jmp short loc_4cb597
loc_4cb58a:
cmp edx, eax
jne short loc_4cb597
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[_VideoMemoryRasters], ecx
loc_4cb597:
mov edx, dword ptr ds:[_VideoMemoryRastersFreeList]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_4cb5ad:
ret
db 090h,090h
.text ends
end
