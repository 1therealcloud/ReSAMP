.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSetDefaultSectorPipeline:near
extern _RwEngineInstance:byte
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern unk_c9bc60:byte
public __rpDestroyPlatformWorldSectorPipelines
public loc_74eb79
.text segment byte public use32 'CODE'
__rpDestroyPlatformWorldSectorPipelines:
push 0
call near ptr _RpWorldSetDefaultSectorPipeline
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc60]
add esp, 4
mov eax, dword ptr [ecx + eax*1 + 058h]
test eax, eax
je short loc_74eb79
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc60]
add esp, 4
mov dword ptr [eax + edx*1 + 058h], 0
loc_74eb79:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
