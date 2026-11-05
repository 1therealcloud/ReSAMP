.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetStreamSource:near
extern _RwD3D9SetTextureStageState:near
extern __rwD3D9RWGetRasterStage:near
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9SetPixelShader:near
extern __rwD3D9SetVertexDeclaration:near
extern __rwD3D9SetVertexShader:near
extern unk_c980e8:byte
extern unk_c980f4:byte
public _rxD3D9Im2DRenderFlush
public loc_7fb87f
public loc_7fb8c4
.text segment byte public use32 'CODE'
_rxD3D9Im2DRenderFlush:
mov eax, dword ptr ds:[unk_c980f4]
push eax
call near ptr __rwD3D9SetVertexDeclaration
push 0
call near ptr __rwD3D9SetVertexShader
push 0
call near ptr __rwD3D9SetPixelShader
push 0
push 088h
call near ptr _RwD3D9SetRenderState
push 0
push 089h
call near ptr _RwD3D9SetRenderState
push 0
call near ptr __rwD3D9RWGetRasterStage
add esp, 020h
test eax, eax
jne short loc_7fb87f
push 3
push 1
push eax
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
add esp, 030h
jmp short loc_7fb8c4
loc_7fb87f:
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
push 0
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
loc_7fb8c4:
mov ecx, dword ptr ds:[unk_c980e8]
push 01Ch
push 0
push ecx
push 0
call near ptr _RwD3D9SetStreamSource
add esp, 010h
jmp near ptr __rwD3D9RenderStateFlushCache
db 090h,090h
.text ends
end
