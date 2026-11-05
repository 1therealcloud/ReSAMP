.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSetDefaultSectorPipeline:near
extern _RwEngineInstance:byte
extern _RxNodeDefinitionGetD3D9WorldSectorAllInOne:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern unk_c9bc60:byte
public __rpCreatePlatformWorldSectorPipelines
public loc_74eb30
public loc_74eb39
.text segment byte public use32 'CODE'
__rpCreatePlatformWorldSectorPipelines:
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_74eb39
push esi
mov dword ptr [esi + 02Ch], 2
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
test edi, edi
je short loc_74eb30
push 0
call near ptr _RxNodeDefinitionGetD3D9WorldSectorAllInOne
push eax
push 0
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
test eax, eax
je short loc_74eb30
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
push esi
mov dword ptr [ecx + eax*1 + 058h], esi
call near ptr _RpWorldSetDefaultSectorPipeline
add esp, 4
mov eax, 1
pop edi
pop esi
ret
loc_74eb30:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_74eb39:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h
.text ends
end
