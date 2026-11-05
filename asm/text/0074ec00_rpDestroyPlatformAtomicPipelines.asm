.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetDefaultPipeline:near
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern __rpD3D9VertexShaderCachePurge:near
extern __rwD3D9LightsClose:near
extern unk_c92520:byte
extern unk_c92524:byte
extern unk_c9bc60:byte
public __rpDestroyPlatformAtomicPipelines
public loc_74ec0b
public loc_74ec34
public loc_74ec51
public loc_74ec95
.text segment byte public use32 'CODE'
__rpDestroyPlatformAtomicPipelines:
push esi
mov esi, dword ptr ds:[unk_c92520]
test esi, esi
je short loc_74ec34
loc_74ec0b:
mov dword ptr [esi], 0
mov eax, dword ptr ds:[unk_c92524]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push eax
call dword ptr [ecx + 0148h]
mov esi, dword ptr [esi + 4]
add esp, 8
test esi, esi
jne short loc_74ec0b
mov dword ptr ds:[unk_c92520], esi
loc_74ec34:
mov eax, dword ptr ds:[unk_c92524]
pop esi
test eax, eax
je short loc_74ec51
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c92524], 0
loc_74ec51:
call near ptr __rpD3D9VertexShaderCachePurge
call near ptr __rwD3D9LightsClose
push 0
call near ptr _RpAtomicSetDefaultPipeline
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
add esp, 4
mov eax, dword ptr [eax + edx*1 + 054h]
test eax, eax
je short loc_74ec95
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9bc60]
add esp, 4
mov dword ptr [edx + ecx*1 + 054h], 0
loc_74ec95:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
