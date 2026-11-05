.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _ZN23CCustomBuildingPipeline11ObjPipelineE:byte
public _ZN23CCustomBuildingPipeline11DestroyPipeEv
public loc_5d739c
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingPipeline11DestroyPipeEv:
mov eax, dword ptr ds:[_ZN23CCustomBuildingPipeline11ObjPipelineE]
test eax, eax
je short loc_5d739c
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr ds:[_ZN23CCustomBuildingPipeline11ObjPipelineE], 0
loc_5d739c:
ret
db 090h,090h,090h
.text ends
end
