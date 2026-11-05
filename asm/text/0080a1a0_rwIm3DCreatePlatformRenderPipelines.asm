.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwIm3DSetRenderPipeline:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern __rwD3D9Im3DRenderOpen:near
extern sub_80e9a0:near
public __rwIm3DCreatePlatformRenderPipelines
public loc_80a22a
public loc_80a233
.text segment byte public use32 'CODE'
__rwIm3DCreatePlatformRenderPipelines:
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je near ptr loc_80a233
push esi
mov dword ptr [esi + 02Ch], 1
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
test edi, edi
je short loc_80a22a
push 0
call near ptr sub_80e9a0
push eax
push 0
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
mov esi, eax
add esp, 014h
test esi, esi
je short loc_80a22a
mov eax, dword ptr [esp + 0Ch]
push 3
push esi
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
mov dword ptr [eax + 0Ch], esi
mov dword ptr [eax + 010h], esi
call near ptr _RwIm3DSetRenderPipeline
push 5
push esi
call near ptr _RwIm3DSetRenderPipeline
push 4
push esi
call near ptr _RwIm3DSetRenderPipeline
push 1
push esi
call near ptr _RwIm3DSetRenderPipeline
push 2
push esi
call near ptr _RwIm3DSetRenderPipeline
add esp, 028h
pop edi
pop esi
jmp near ptr __rwD3D9Im3DRenderOpen
loc_80a22a:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_80a233:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
