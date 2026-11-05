.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ApplyEnvMapTextureMatrix:near
extern _CalculatePerturbedUVs:near
extern _RwD3D9DynamicVertexBufferLock:near
extern _RwD3D9DynamicVertexBufferUnlock:near
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetStreamSource:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern __rpMatFXD3D9AtomicMatFXDefaultRender:near
extern __rpMatFXD3D9AtomicMatFXEnvRender:near
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateDestBlend:near
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateIsVertexAlphaEnable:near
extern __rwD3D9RenderStateSrcBlend:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetStreams:near
extern __rwD3D9TextureHasAlpha:near
extern sniperZoomValue:byte
extern unk_c9ab74:byte
extern unk_c9ab94:byte
extern unk_c9aba0:byte
extern unk_c9aba4:byte
extern unk_c9aba8:byte
public __rpMatFXD3D9AtomicMatFXBumpMapRender
public loc_81448c
public loc_814507
public loc_81453e
public loc_81454f
public loc_81455c
public loc_81461e
public loc_814625
public loc_814630
public loc_814649
public loc_814693
public loc_8146b3
public loc_8146d7
public loc_8146fb
public loc_81472e
public loc_81474e
public loc_814777
public loc_8147df
public loc_8147f2
public loc_81485e
public loc_81487e
public loc_8148eb
public loc_81490b
public loc_81494c
public loc_81498a
public loc_8149b6
public loc_8149ce
.text segment byte public use32 'CODE'
__rpMatFXD3D9AtomicMatFXBumpMapRender:
sub esp, 020h
push ebx
mov ebx, dword ptr [esp + 038h]
push ebp
push esi
test ebx, ebx
push edi
jne short loc_81448c
mov ebx, dword ptr [esp + 040h]
test ebx, ebx
je near ptr loc_8149b6
push ebx
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
je near ptr loc_8149b6
loc_81448c:
mov esi, dword ptr [esp + 038h]
lea eax, [esp + 038h]
lea ecx, [esp + 010h]
push eax
mov eax, dword ptr [esi + 018h]
lea edx, [esp + 048h]
push ecx
push edx
push eax
push 02Ch
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
test eax, eax
je near ptr loc_8149ce
mov ecx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 034h]
push ecx
push esi
push edi
call near ptr _CalculatePerturbedUVs
mov edx, dword ptr [esp + 050h]
push edx
call near ptr _RwD3D9DynamicVertexBufferUnlock
push 0
push ebx
call near ptr _RwD3D9SetTexture
mov eax, dword ptr ds:[__rwD3D9LastFVFUsed]
mov ecx, 0252h
add esp, 018h
cmp eax, ecx
je short loc_814507
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], 0FFFFFFFFh
push ecx
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 0164h]
loc_814507:
mov eax, dword ptr [esp + 044h]
push 02Ch
push 0
push eax
push 0
call near ptr _RwD3D9SetStreamSource
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
add esp, 010h
cmp ecx, eax
je short loc_81453e
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0170h]
loc_81453e:
mov ebp, dword ptr [esp + 048h]
test ebp, ebp
je short loc_81454f
mov eax, dword ptr ds:[unk_c9aba0]
test eax, eax
jne short loc_81455c
loc_81454f:
mov eax, dword ptr ds:[unk_c9ab94]
test eax, eax
je near ptr loc_814777
loc_81455c:
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
push 1
push ebx
call near ptr _RwD3D9SetTexture
lea eax, [esp + 040h]
push eax
push 01Bh
call near ptr _RwD3D9GetRenderState
lea ecx, [esp + 05Ch]
push ecx
push 0Fh
call near ptr _RwD3D9GetRenderState
push 0
push 01Bh
call near ptr _RwD3D9SetRenderState
push 0
push 0Fh
call near ptr _RwD3D9SetRenderState
add esp, 02Ch
test ebp, ebp
je near ptr loc_8146d7
mov eax, dword ptr ds:[unk_c9aba0]
test eax, eax
je near ptr loc_8146d7
mov edx, dword ptr [esi + 8]
mov eax, dword ptr ds:[unk_c9ab74]
mov ebx, dword ptr [edx + eax*1]
add ebx, 018h
fld dword ptr [ebx + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov al, byte ptr [esp + 01Ch]
test al, al
je near ptr loc_8146d7
mov ecx, dword ptr [ebx]
fld dword ptr [ebx + 8]
push ecx
push 2
fst dword ptr [esp + 028h]
fst dword ptr [esp + 02Ch]
fst dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
push ebp
call near ptr _ApplyEnvMapTextureMatrix
mov eax, dword ptr [ebx + 0Ch]
add esp, 0Ch
test eax, eax
je short loc_814625
push ebp
call near ptr __rwD3D9TextureHasAlpha
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 4
test eax, eax
je short loc_81461e
mov eax, dword ptr ds:[unk_c9aba4]
jmp short loc_814630
loc_81461e:
mov eax, dword ptr ds:[unk_c9aba8]
jmp short loc_814630
loc_814625:
mov eax, dword ptr ds:[unk_c9aba0]
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
loc_814630:
cmp ecx, eax
je short loc_814649
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_814649:
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 020h]
push 1
push edx
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 01B4h]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_814693
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 044h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_8146b3
loc_814693:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_8146b3:
push 2
push 0
call near ptr _RwD3D9SetTexture
push 0
push 018h
push 2
call near ptr _RwD3D9SetTextureStageState
push 2
push 0Bh
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
jmp short loc_81474e
loc_8146d7:
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
mov eax, dword ptr ds:[unk_c9ab94]
cmp ecx, eax
je short loc_8146fb
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_8146fb:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_81472e
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 044h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_81474e
loc_81472e:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_81474e:
mov eax, dword ptr [esp + 034h]
push eax
push 01Bh
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr [esp + 050h]
push ecx
push 0Fh
call near ptr _RwD3D9SetRenderState
push 1
push 0
call near ptr _RwD3D9SetTexture
add esp, 018h
jmp near ptr loc_81494c
loc_814777:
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
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 048h
test eax, eax
je short loc_8147df
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01ACh]
loc_8147df:
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
test eax, eax
jne short loc_8147f2
push 1
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_8147f2:
push 0
push 0Fh
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 03Ch]
push eax
push 0Ah
call dword ptr [ecx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 058h]
push edx
push 0Bh
call dword ptr [eax + 024h]
push 6
call near ptr __rwD3D9RenderStateSrcBlend
push 1
call near ptr __rwD3D9RenderStateDestBlend
mov eax, dword ptr [edi + 8]
add esp, 020h
test eax, eax
je short loc_81485e
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 044h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_81487e
loc_81485e:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_81487e:
push 1
push 0Fh
call near ptr _RwD3D9SetRenderState
push 5
call near ptr __rwD3D9RenderStateSrcBlend
push 2
call near ptr __rwD3D9RenderStateDestBlend
lea eax, [esp + 024h]
push eax
push 0Eh
call near ptr _RwD3D9GetRenderState
push 0
push 0Eh
call near ptr _RwD3D9SetRenderState
push 1
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
mov eax, dword ptr [edi + 8]
add esp, 02Ch
test eax, eax
je short loc_8148eb
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 044h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_81490b
loc_8148eb:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_81490b:
push 0
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
mov eax, dword ptr [esp + 020h]
push eax
push 0Eh
call near ptr _RwD3D9SetRenderState
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 068h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Bh
call dword ptr [ecx + 020h]
add esp, 028h
loc_81494c:
mov edx, dword ptr [edi + 030h]
lea eax, [edi + 010h]
push edx
push eax
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [edi + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_81498a
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov edx, dword ptr [edi + 034h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 015Ch]
loc_81498a:
test ebp, ebp
je short loc_8149ce
mov eax, dword ptr ds:[unk_c9aba0]
test eax, eax
jne short loc_8149ce
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
push ebp
push eax
push 1
push ecx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXEnvRender
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_8149b6:
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
push ebx
push edx
push eax
push ecx
call near ptr __rpMatFXD3D9AtomicMatFXDefaultRender
add esp, 010h
loc_8149ce:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
