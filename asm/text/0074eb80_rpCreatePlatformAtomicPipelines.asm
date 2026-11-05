.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetDefaultPipeline:near
extern _RwEngineInstance:byte
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev:near
extern __rpD3D9VertexShaderCacheOpen:near
extern __rwD3D9LightsOpen:near
extern unk_c9bc60:byte
public __rpCreatePlatformAtomicPipelines
public loc_74ebee
public loc_74ebf7
.text segment byte public use32 'CODE'
__rpCreatePlatformAtomicPipelines:
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_74ebf7
push esi
mov dword ptr [esi + 02Ch], 2
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
test edi, edi
je short loc_74ebee
push 0
call near ptr _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
push eax
push 0
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
test eax, eax
je short loc_74ebee
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
push esi
mov dword ptr [ecx + eax*1 + 054h], esi
call near ptr _RpAtomicSetDefaultPipeline
add esp, 4
call near ptr __rwD3D9LightsOpen
test eax, eax
je short loc_74ebee
call near ptr __rpD3D9VertexShaderCacheOpen
pop edi
mov eax, 1
pop esi
ret
loc_74ebee:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_74ebf7:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
