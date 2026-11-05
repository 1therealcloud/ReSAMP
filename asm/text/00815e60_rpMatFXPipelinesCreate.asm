.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9AtomicMatFXInstanceCallback:near
extern _D3D9WorldSectorMatFXInstanceCallback:near
extern _RwD3D9CreatePixelShader:near
extern _RwD3D9GetCaps:near
extern _RxD3D9AllInOneGetInstanceCallBack:near
extern _RxNodeDefinitionGetD3D9WorldSectorAllInOne:near
extern _Z14RxPipelineLockP10RxPipeline:near
extern _Z16RxPipelineCreatev:near
extern _Z18RxLockedPipeUnlockP10RxPipeline:near
extern _Z18_rxPipelineDestroyP10RxPipeline:near
extern _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz:near
extern _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi:near
extern _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE:near
extern _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE:near
extern _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev:near
extern __rwD3D9AtomicMatFXRenderCallback:near
extern unk_8852f0:byte
extern unk_885350:byte
extern unk_8853a0:byte
extern unk_8853e0:byte
extern unk_885468:byte
extern unk_885518:byte
extern unk_8e29c0:byte
extern unk_8e29c4:byte
extern unk_c9ab8c:byte
extern unk_c9ab90:byte
extern unk_c9ab94:byte
extern unk_c9ab98:byte
extern unk_c9ab9c:byte
extern unk_c9aba0:byte
extern unk_c9aba4:byte
extern unk_c9aba8:byte
extern unk_c9abac:byte
extern unk_c9abb0:byte
extern unk_c9abb4:byte
extern unk_c9abb8:byte
extern unk_c9abbc:byte
extern unk_c9abc0:byte
extern unk_c9abc4:byte
extern unk_c9abc8:byte
public __rpMatFXPipelinesCreate
public loc_815e9f
public loc_815ea8
public loc_815eaa
public loc_815f26
public loc_815f2f
public loc_815f31
public loc_815fbb
public loc_815fdf
public loc_816063
.text segment byte public use32 'CODE'
__rpMatFXPipelinesCreate:
push ebx
push esi
push edi
call near ptr _Z16RxPipelineCreatev
mov esi, eax
xor ebx, ebx
cmp esi, ebx
je short loc_815ea8
push esi
mov dword ptr [esi + 02Ch], 0120h
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
cmp edi, ebx
je short loc_815e9f
call near ptr _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
push ebx
push eax
push ebx
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
jmp short loc_815eaa
loc_815e9f:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_815ea8:
xor esi, esi
loc_815eaa:
mov dword ptr ds:[unk_c9ab8c], esi
call near ptr _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
mov eax, dword ptr [eax]
mov ecx, dword ptr ds:[unk_c9ab8c]
push ebx
push ebx
push eax
push ecx
call near ptr _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi
mov esi, eax
push esi
call near ptr _RxD3D9AllInOneGetInstanceCallBack
push offset _D3D9AtomicMatFXInstanceCallback
push esi
mov dword ptr ds:[unk_c9abc4], eax
call near ptr _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
push offset __rwD3D9AtomicMatFXRenderCallback
push esi
call near ptr _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE
add esp, 024h
call near ptr _Z16RxPipelineCreatev
mov esi, eax
cmp esi, ebx
je short loc_815f2f
push esi
mov dword ptr [esi + 02Ch], 0120h
call near ptr _Z14RxPipelineLockP10RxPipeline
mov edi, eax
add esp, 4
cmp edi, ebx
je short loc_815f26
call near ptr _RxNodeDefinitionGetD3D9WorldSectorAllInOne
push ebx
push eax
push ebx
push edi
call near ptr _Z23RxLockedPipeAddFragmentP10RxPipelinePjP16RxNodeDefinitionz
push eax
call near ptr _Z18RxLockedPipeUnlockP10RxPipeline
add esp, 014h
jmp short loc_815f31
loc_815f26:
push esi
call near ptr _Z18_rxPipelineDestroyP10RxPipeline
add esp, 4
loc_815f2f:
xor esi, esi
loc_815f31:
mov dword ptr ds:[unk_c9ab90], esi
call near ptr _RxNodeDefinitionGetD3D9WorldSectorAllInOne
mov edx, dword ptr [eax]
mov eax, dword ptr ds:[unk_c9ab90]
push ebx
push ebx
push edx
push eax
call near ptr _Z24RxPipelineFindNodeByNameP10RxPipelinePKcP14RxPipelineNodePi
mov esi, eax
push esi
call near ptr _RxD3D9AllInOneGetInstanceCallBack
push offset _D3D9WorldSectorMatFXInstanceCallback
push esi
mov dword ptr ds:[unk_c9abc8], eax
call near ptr _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
push offset __rwD3D9AtomicMatFXRenderCallback
push esi
call near ptr _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE
add esp, 024h
call near ptr _RwD3D9GetCaps
mov ecx, dword ptr [eax + 094h]
cmp ecx, 2
mov dword ptr ds:[unk_c9abbc], ecx
jb short loc_815fbb
cmp dword ptr [eax + 098h], 2
sbb ecx, ecx
inc ecx
mov dword ptr ds:[unk_c9abac], ecx
mov edx, dword ptr [eax + 090h]
and edx, 01000000h
mov dword ptr ds:[unk_c9abb0], edx
mov ecx, dword ptr [eax + 090h]
and ecx, 010h
mov dword ptr ds:[unk_c9abb4], ecx
jmp short loc_815fdf
loc_815fbb:
mov dword ptr ds:[unk_c9abac], ebx
mov dword ptr ds:[unk_c9abb0], ebx
mov dword ptr ds:[unk_c9abb4], ebx
mov dword ptr ds:[unk_c9abb8], ebx
mov dword ptr ds:[unk_8e29c0], ebx
mov dword ptr ds:[unk_8e29c4], ebx
loc_815fdf:
mov edx, dword ptr [eax + 0CCh]
and edx, 0FFFFh
cmp edx, 0101h
jb short loc_816063
push offset unk_c9ab94
push offset unk_8852f0
mov dword ptr ds:[unk_c9abc0], 1
call near ptr _RwD3D9CreatePixelShader
push offset unk_c9ab98
push offset unk_885350
call near ptr _RwD3D9CreatePixelShader
push offset unk_c9ab9c
push offset unk_8853a0
call near ptr _RwD3D9CreatePixelShader
push offset unk_c9aba0
push offset unk_8853e0
call near ptr _RwD3D9CreatePixelShader
push offset unk_c9aba4
push offset unk_885468
call near ptr _RwD3D9CreatePixelShader
push offset unk_c9aba8
push offset unk_885518
call near ptr _RwD3D9CreatePixelShader
add esp, 030h
mov eax, 1
pop edi
pop esi
pop ebx
ret
loc_816063:
pop edi
mov dword ptr ds:[unk_c9abc0], ebx
mov dword ptr ds:[unk_c9ab94], ebx
mov dword ptr ds:[unk_c9ab98], ebx
mov dword ptr ds:[unk_c9ab9c], ebx
mov dword ptr ds:[unk_c9aba0], ebx
mov dword ptr ds:[unk_c9aba4], ebx
mov dword ptr ds:[unk_c9aba8], ebx
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
