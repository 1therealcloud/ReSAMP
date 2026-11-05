.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwIm3DSetTransformPipeline:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern sub_80e990:near
public __rwIm3DCreatePlatformTransformPipeline
public loc_80a0f9
public loc_80a102
.text segment byte public use32 'CODE'
__rwIm3DCreatePlatformTransformPipeline:
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_80a102
push esi
mov dword ptr [esi + 02Ch], 1
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
test edi, edi
je short loc_80a0f9
push 0
call near ptr sub_80e990
push eax
push 0
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
mov esi, eax
add esp, 014h
test esi, esi
je short loc_80a0f9
mov eax, dword ptr [esp + 0Ch]
push esi
mov dword ptr [eax], esi
call near ptr _RwIm3DSetTransformPipeline
add esp, 4
mov eax, 1
pop edi
pop esi
ret
loc_80a0f9:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_80a102:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
