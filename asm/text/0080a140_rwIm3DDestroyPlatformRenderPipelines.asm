.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwIm3DSetRenderPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern sub_80dfb0:near
public __rwIm3DDestroyPlatformRenderPipelines
public loc_80a187
.text segment byte public use32 'CODE'
__rwIm3DDestroyPlatformRenderPipelines:
push esi
push edi
call near ptr sub_80dfb0
xor edi, edi
push 3
push edi
call near ptr _RwIm3DSetRenderPipeline
push 5
push edi
call near ptr _RwIm3DSetRenderPipeline
push 4
push edi
call near ptr _RwIm3DSetRenderPipeline
push 1
push edi
call near ptr _RwIm3DSetRenderPipeline
push 2
push edi
call near ptr _RwIm3DSetRenderPipeline
mov esi, dword ptr [esp + 034h]
add esp, 028h
mov eax, dword ptr [esi]
cmp eax, edi
je short loc_80a187
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_80a187:
mov dword ptr [esi], edi
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 010h], edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
