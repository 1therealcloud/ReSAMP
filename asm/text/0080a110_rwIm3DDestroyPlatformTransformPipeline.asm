.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwIm3DSetTransformPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
public __rwIm3DDestroyPlatformTransformPipeline
public loc_80a134
.text segment byte public use32 'CODE'
__rwIm3DDestroyPlatformTransformPipeline:
push esi
push 0
call near ptr _RwIm3DSetTransformPipeline
mov esi, dword ptr [esp + 0Ch]
add esp, 4
mov eax, dword ptr [esi]
test eax, eax
je short loc_80a134
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr [esi], 0
loc_80a134:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
