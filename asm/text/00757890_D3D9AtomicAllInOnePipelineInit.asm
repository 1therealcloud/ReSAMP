.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9AtomicDefaultInstanceCallback:near
extern _D3D9AtomicDefaultReinstanceCallback:near
extern __rwD3D9AtomicDefaultLightingCallback:near
extern __rxD3D9DefaultRenderCallback:near
public _D3D9AtomicAllInOnePipelineInit
.text segment byte public use32 'CODE'
_D3D9AtomicAllInOnePipelineInit:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 014h]
mov dword ptr [eax], offset _D3D9AtomicDefaultInstanceCallback
mov dword ptr [eax + 4], offset _D3D9AtomicDefaultReinstanceCallback
mov dword ptr [eax + 8], offset __rwD3D9AtomicDefaultLightingCallback
mov dword ptr [eax + 0Ch], offset __rxD3D9DefaultRenderCallback
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
