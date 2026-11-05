.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9WorldSectorDefaultInstanceCallback:near
extern _D3D9WorldSectorDefaultLightingCallback:near
extern __rxD3D9DefaultRenderCallback:near
public _D3D9WorldSectorAllInOnePipelineInit
.text segment byte public use32 'CODE'
_D3D9WorldSectorAllInOnePipelineInit:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 014h]
mov dword ptr [eax], offset _D3D9WorldSectorDefaultInstanceCallback
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], offset _D3D9WorldSectorDefaultLightingCallback
mov dword ptr [eax + 0Ch], offset __rxD3D9DefaultRenderCallback
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
