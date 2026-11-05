.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern __RwD3DDevice:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateFlushCache:near
public __rxD3D9VertexShaderDefaultMeshRenderCallBack
public loc_761053
public loc_7610b4
public loc_7610ea
public loc_76110e
public loc_761145
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderDefaultMeshRenderCallBack:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_761053
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_761053:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
push 0
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax]
test eax, eax
je short loc_7610b4
push eax
call near ptr _RwD3D9SetTexture
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 0
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp short loc_7610ea
loc_7610b4:
push 0
call near ptr _RwD3D9SetTexture
push 3
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
loc_7610ea:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_76110e
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_76110e:
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_761145
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [esi + 01Ch]
push ecx
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esi + 014h]
push 0
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
pop edi
pop esi
ret
loc_761145:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
