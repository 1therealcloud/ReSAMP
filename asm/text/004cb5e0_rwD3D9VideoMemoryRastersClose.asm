.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _VideoMemoryRasters:byte
extern _VideoMemoryRastersFreeList:byte
public __rwD3D9VideoMemoryRastersClose
public loc_4cb5f0
public loc_4cb615
public loc_4cb631
.text segment byte public use32 'CODE'
__rwD3D9VideoMemoryRastersClose:
mov eax, dword ptr ds:[_VideoMemoryRasters]
test eax, eax
je short loc_4cb615
push esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4cb5f0:
mov esi, dword ptr [eax + 4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
mov eax, dword ptr ds:[_VideoMemoryRastersFreeList]
push eax
call dword ptr [ecx + 0148h]
add esp, 8
test esi, esi
mov eax, esi
mov dword ptr ds:[_VideoMemoryRasters], eax
jne short loc_4cb5f0
pop esi
loc_4cb615:
mov eax, dword ptr ds:[_VideoMemoryRastersFreeList]
test eax, eax
je short loc_4cb631
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[_VideoMemoryRastersFreeList], 0
loc_4cb631:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
