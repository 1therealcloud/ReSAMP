.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern __rwD3D9DrawIndexedPrimitive:near
extern __rwD3D9DrawPrimitive:near
extern __rwD3D9SetPixelShader:near
extern __rwD3D9SetVertexShader:near
public D3D9RenderPreLit
public loc_5da6fd
public loc_5da733
public loc_5da776
.text segment byte public use32 'CODE'
D3D9RenderPreLit:
test byte ptr [esp + 0Ch], 084h
push 0
je short loc_5da6fd
mov eax, dword ptr [esp + 014h]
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
jmp short loc_5da733
loc_5da6fd:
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
loc_5da733:
push esi
push 0
call near ptr __rwD3D9SetPixelShader
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 010h]
push ecx
call near ptr __rwD3D9SetVertexShader
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 8]
add esp, 8
test ecx, ecx
je short loc_5da776
mov edx, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [eax + 0Ch]
push 0
push ecx
push edx
call near ptr __rwD3D9DrawIndexedPrimitive
add esp, 018h
pop esi
ret
loc_5da776:
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 0Ch]
push ecx
push edx
push eax
call near ptr __rwD3D9DrawPrimitive
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
