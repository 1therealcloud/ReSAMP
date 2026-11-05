.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE
.text segment byte public use32 'CODE'
_Z33RxD3D9AllInOneSetInstanceCallBackP14RxPipelineNodePFiPvP22RxD3D9MeshInstanceDataiiE:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 014h]
mov dword ptr [ecx], edx
ret
db 090h,090h
.text ends
end
