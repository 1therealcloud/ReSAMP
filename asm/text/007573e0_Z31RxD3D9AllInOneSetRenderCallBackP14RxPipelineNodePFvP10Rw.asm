.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE
.text segment byte public use32 'CODE'
_Z31RxD3D9AllInOneSetRenderCallBackP14RxPipelineNodePFvP10RwResEntryPvhjE:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 014h]
mov dword ptr [ecx + 0Ch], edx
ret
db 090h
.text ends
end
