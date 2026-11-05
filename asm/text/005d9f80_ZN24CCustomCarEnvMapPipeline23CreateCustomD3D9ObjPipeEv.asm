.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RxD3D9AllInOneGetInstanceCallBack:near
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
extern _ZN24CCustomCarEnvMapPipeline18CustomPipeRenderCBEP10RwResEntryPvhj:near
extern _ZN24CCustomCarEnvMapPipeline20CustomPipeInstanceCBEPvP22RxD3D9MeshInstanceDataii:near
public _ZN24CCustomCarEnvMapPipeline23CreateCustomD3D9ObjPipeEv
public loc_5da002
public loc_5da00b
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline23CreateCustomD3D9ObjPipeEv:
push ebx
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
test esi, esi
je short loc_5da00b
push esi
call near ptr _Z14RxPipelineLockP10RxPipeline
mov ebx, eax
add esp, 4
test ebx, ebx
je short loc_5da002
call near ptr _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
push 0
mov edi, eax
push edi
push 0
push ebx
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
test eax, eax
je short loc_5da002
mov eax, dword ptr [edi]
push 0
push 0
push eax
push esi
call near ptr _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi
mov edi, eax
push edi
call near ptr _RxD3D9AllInOneGetInstanceCallBack
push eax
push edi
call near ptr _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
push offset _ZN24CCustomCarEnvMapPipeline20CustomPipeInstanceCBEPvP22RxD3D9MeshInstanceDataii
push edi
call near ptr _RxD3D9AllInOneSetReinstanceCallBack
push offset _ZN24CCustomCarEnvMapPipeline18CustomPipeRenderCBEP10RwResEntryPvhj
push edi
call near ptr _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE
add esp, 02Ch
mov eax, 053F2009Ah
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
pop edi
mov eax, esi
pop esi
pop ebx
ret
loc_5da002:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_5da00b:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
