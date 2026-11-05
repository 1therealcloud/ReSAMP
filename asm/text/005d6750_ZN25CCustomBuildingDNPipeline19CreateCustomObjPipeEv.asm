.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RxD3D9AllInOneGetInstanceCallBack:near
extern _RxD3D9AllInOneGetReinstanceCallBack:near
extern _RxD3D9AllInOneSetReinstanceCallBack:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi:near
extern _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE:near
extern _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE:near
extern _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev:near
extern _ZN25CCustomBuildingDNPipeline18CustomPipeRenderCBEP10RwResEntryPvhj:near
extern sub_5d63e0:near
extern unk_c02c20:byte
public _ZN25CCustomBuildingDNPipeline19CreateCustomObjPipeEv
public loc_5d67d7
public loc_5d67f3
public loc_5d6812
public loc_5d681b
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline19CreateCustomObjPipeEv:
push ebx
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
call near ptr _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
test esi, esi
mov ebx, eax
je near ptr loc_5d681b
push esi
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
test edi, edi
je near ptr loc_5d6812
push 0
push ebx
push 0
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
add esp, 010h
test eax, eax
je near ptr loc_5d6812
push edi
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 4
test eax, eax
je short loc_5d6812
mov eax, dword ptr [ebx]
push 0
push 0
push eax
push esi
call near ptr _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi
mov edi, eax
mov eax, dword ptr ds:[unk_c02c20]
add esp, 010h
test eax, eax
push edi
je short loc_5d67d7
call near ptr _RxD3D9AllInOneGetInstanceCallBack
push eax
push edi
call near ptr _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
push offset sub_5d63e0
push edi
call near ptr _RxD3D9AllInOneSetReinstanceCallBack
add esp, 014h
jmp short loc_5d67f3
loc_5d67d7:
call near ptr _RxD3D9AllInOneGetInstanceCallBack
push eax
push edi
call near ptr _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
push edi
call near ptr _RxD3D9AllInOneGetReinstanceCallBack
push eax
push edi
call near ptr _RxD3D9AllInOneSetReinstanceCallBack
add esp, 018h
loc_5d67f3:
push offset _ZN25CCustomBuildingDNPipeline18CustomPipeRenderCBEP10RwResEntryPvhj
push edi
call near ptr _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE
add esp, 8
mov eax, 053F20098h
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
pop edi
mov eax, esi
pop esi
pop ebx
ret
loc_5d6812:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_5d681b:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
