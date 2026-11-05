.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rpCreatePlatformAtomicPipelines:near
extern __rpCreatePlatformMaterialPipelines:near
extern __rpCreatePlatformWorldSectorPipelines:near
extern __rpDestroyPlatformAtomicPipelines:near
extern __rpDestroyPlatformMaterialPipelines:near
extern __rpDestroyPlatformWorldSectorPipelines:near
extern unk_c9bc60:byte
public __rpWorldPipelineOpen
public loc_75e3bf
.text segment byte public use32 'CODE'
__rpWorldPipelineOpen:
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
xor esi, esi
mov dword ptr [eax + ecx*1 + 03Ch], esi
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + eax*1 + 040h], esi
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + edx*1 + 044h], esi
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + ecx*1 + 048h], esi
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + eax*1 + 04Ch], esi
mov ecx, dword ptr ds:[unk_c9bc60]
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + edx*1 + 050h], esi
mov eax, dword ptr ds:[unk_c9bc60]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + ecx*1 + 054h], esi
mov edx, dword ptr ds:[unk_c9bc60]
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + eax*1 + 058h], esi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
mov dword ptr [edx + ecx*1 + 05Ch], esi
call near ptr __rpCreatePlatformMaterialPipelines
cmp eax, esi
je short loc_75e3bf
call near ptr __rpCreatePlatformAtomicPipelines
cmp eax, esi
je short loc_75e3bf
call near ptr __rpCreatePlatformWorldSectorPipelines
cmp eax, esi
je short loc_75e3bf
mov eax, 1
pop esi
ret
loc_75e3bf:
call near ptr __rpDestroyPlatformWorldSectorPipelines
call near ptr __rpDestroyPlatformAtomicPipelines
call near ptr __rpDestroyPlatformMaterialPipelines
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
