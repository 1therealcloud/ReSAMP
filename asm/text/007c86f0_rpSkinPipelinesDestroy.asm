.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern unk_c978c4:byte
extern unk_c978d4:byte
public __rpSkinPipelinesDestroy
public loc_7c86f6
public loc_7c870b
.text segment byte public use32 'CODE'
__rpSkinPipelinesDestroy:
push esi
mov esi, offset unk_c978c4
loc_7c86f6:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7c870b
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr [esi], 0
loc_7c870b:
add esi, 4
cmp esi, offset unk_c978d4
jl short loc_7c86f6
mov eax, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
