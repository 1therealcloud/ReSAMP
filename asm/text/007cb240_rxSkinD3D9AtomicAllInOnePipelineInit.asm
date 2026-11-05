.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpD3D9SkinVertexShaderBeginCallBack:near
extern __rwD3D9AtomicDefaultLightingCallback:near
extern __rxD3D9DefaultRenderCallback:near
extern __rxD3D9VertexShaderDefaultEndCallBack:near
extern __rxD3D9VertexShaderDefaultGetMaterialShaderCallBack:near
extern __rxD3D9VertexShaderDefaultLightingCallBack:near
extern __rxD3D9VertexShaderDefaultMeshRenderCallBack:near
extern unk_c978e4:byte
public __rxSkinD3D9AtomicAllInOnePipelineInit
public loc_7cb287
.text segment byte public use32 'CODE'
__rxSkinD3D9AtomicAllInOnePipelineInit:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov eax, dword ptr [eax + 014h]
mov dword ptr [eax], offset __rxD3D9DefaultRenderCallback
mov dword ptr [eax + 4], offset __rwD3D9AtomicDefaultLightingCallback
cmp dword ptr ds:[unk_c978e4], ecx
je short loc_7cb287
mov dword ptr [eax + 8], offset __rpD3D9SkinVertexShaderBeginCallBack
mov dword ptr [eax + 0Ch], offset __rxD3D9VertexShaderDefaultLightingCallBack
mov dword ptr [eax + 010h], offset __rxD3D9VertexShaderDefaultGetMaterialShaderCallBack
mov dword ptr [eax + 014h], offset __rxD3D9VertexShaderDefaultMeshRenderCallBack
mov dword ptr [eax + 018h], offset __rxD3D9VertexShaderDefaultEndCallBack
mov eax, 1
ret
loc_7cb287:
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov eax, 1
ret
db 090h,090h,090h,090h
.text ends
end
