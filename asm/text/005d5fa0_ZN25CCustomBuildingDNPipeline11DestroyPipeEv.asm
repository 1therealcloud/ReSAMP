.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _ZN25CCustomBuildingDNPipeline11ObjPipelineE:byte
public _ZN25CCustomBuildingDNPipeline11DestroyPipeEv
public loc_5d5fbc
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline11DestroyPipeEv:
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE]
test eax, eax
je short loc_5d5fbc
push eax
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
mov dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE], 0
loc_5d5fbc:
ret
db 090h,090h,090h
.text ends
end
