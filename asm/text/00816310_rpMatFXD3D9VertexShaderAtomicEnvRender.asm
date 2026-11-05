.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern __rpD3D9GetVertexShader:near
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RasterConvertToNonPalettized:near
extern __rwD3D9RenderStateDestBlend:near
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateIsVertexAlphaEnable:near
extern __rwD3D9RenderStateSrcBlend:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9TextureHasAlpha:near
extern sniperZoomValue:byte
extern unk_c9ab74:byte
extern unk_c9ab98:byte
public __rpMatFXD3D9VertexShaderAtomicEnvRender
public loc_8163a0
public loc_8163cc
public loc_8163f3
public loc_8163ff
public loc_816407
public loc_81642a
public loc_816475
public loc_8164a4
public loc_8164c8
public loc_816518
public loc_816571
public loc_816584
public loc_81662f
public loc_816653
public loc_816699
public loc_8166f8
public loc_81672b
public loc_81679a
public loc_8167be
public loc_8167dc
public loc_81683d
public loc_816861
public loc_816897
public loc_8168b6
public loc_8168ea
public loc_816919
public loc_816978
public loc_8169aa
public loc_8169c9
public loc_8169e0
public loc_816a14
public loc_816a23
public loc_816a6c
.text segment byte public use32 'CODE'
__rpMatFXD3D9VertexShaderAtomicEnvRender:
sub esp, 01Ch
mov ecx, dword ptr ds:[unk_c9ab74]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 034h]
xor ebx, ebx
mov eax, dword ptr [edi + 8]
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov ebp, dword ptr [ecx + eax*1]
fld dword ptr [ebp + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 034h]
fistp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 040h]
mov esi, dword ptr [esp + 018h]
and esi, 0FFh
test byte ptr [edx + 1], 0F0h
je near ptr loc_8163f3
mov eax, dword ptr [esp + 038h]
cmp eax, ebx
je near ptr loc_8163f3
push ebx
push eax
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [esp + 040h]
mov cl, 020h
add esp, 8
mov ebx, 1
mov edx, dword ptr [eax]
test byte ptr [edx + 023h], cl
je short loc_8163a0
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [edx]
test byte ptr [eax + 023h], cl
je short loc_8163a0
cmp dword ptr [esp + 038h], edx
je short loc_8163a0
push eax
call near ptr __rwD3D9RasterConvertToNonPalettized
add esp, 4
loc_8163a0:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
jne short loc_8163cc
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_816407
mov eax, dword ptr [edi + 8]
cmp byte ptr [eax + 7], 0FFh
jne short loc_816407
test ebx, ebx
je short loc_8163cc
mov ecx, dword ptr [esp + 038h]
push ecx
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
jne short loc_816407
loc_8163cc:
mov edx, dword ptr [esp + 03Ch]
push edx
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
je short loc_8163ff
mov eax, dword ptr ds:[unk_c9ab98]
test eax, eax
je short loc_816407
mov dword ptr [esp + 010h], 1
jmp near ptr loc_8164a4
loc_8163f3:
push ebx
push ebx
call near ptr _RwD3D9SetTexture
add esp, 8
jmp short loc_8163a0
loc_8163ff:
mov dword ptr [esp + 014h], 1
loc_816407:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_81642a
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_81642a:
test ebx, ebx
je short loc_816475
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
jmp short loc_8164a4
loc_816475:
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
add esp, 030h
loc_8164a4:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_8164c8
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_8164c8:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne near ptr loc_816653
mov eax, dword ptr [esp + 014h]
test eax, eax
jne near ptr loc_81672b
mov ebx, dword ptr [esp + 030h]
mov eax, dword ptr [ebx + 8]
test eax, eax
je near ptr loc_81662f
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [edi + 01Ch]
push ecx
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [edi + 014h]
push 0
push ecx
mov ecx, dword ptr [ebx + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
loc_816518:
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [eax]
lea eax, [esp + 01Ch]
mov dword ptr [esp + 038h], ecx
mov cl, byte ptr [esp + 039h]
mov dl, byte ptr [esp + 03Bh]
and cl, 0Fh
mov byte ptr [esp + 039h], cl
and dl, 3
lea ecx, [esp + 038h]
or dl, 8
push eax
push ecx
mov byte ptr [esp + 043h], dl
call near ptr __rpD3D9GetVertexShader
mov dword ptr [edi + 010h], eax
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
add esp, 8
cmp ecx, eax
je short loc_816571
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_816571:
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
test eax, eax
jne short loc_816584
push 1
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_816584:
mov edx, dword ptr [esp + 03Ch]
push 0
push edx
call near ptr _RwD3D9SetTexture
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 01Ch]
push eax
push 0Ah
call dword ptr [ecx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 020h]
push edx
push 0Bh
call dword ptr [eax + 024h]
push 5
call near ptr __rwD3D9RenderStateSrcBlend
push 2
call near ptr __rwD3D9RenderStateDestBlend
mov ecx, esi
add esp, 020h
shl ecx, 8
or ecx, esi
shl ecx, 8
or ecx, esi
shl ecx, 8
or esi, ecx
cmp esi, -1
jae near ptr loc_8168ea
push esi
push 03Ch
call near ptr _RwD3D9SetRenderState
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 3
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp near ptr loc_816919
loc_81662f:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [ebx + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
jmp near ptr loc_816518
loc_816653:
fld dword ptr [ebp + 8]
mov edx, dword ptr [esp + 03Ch]
push 1
fst dword ptr [esp + 020h]
fst dword ptr [esp + 024h]
fst dword ptr [esp + 028h]
fstp dword ptr [esp + 02Ch]
push edx
call near ptr _RwD3D9SetTexture
mov eax, dword ptr ds:[unk_c9ab98]
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 8
cmp ecx, eax
je short loc_816699
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_816699:
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 01Ch]
push 1
push edx
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 01B4h]
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_8166f8
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 01Ch]
push edx
mov edx, dword ptr [edi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 014h]
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
push 1
push 0
call near ptr _RwD3D9SetTexture
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_8166f8:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
push 1
push 0
call near ptr _RwD3D9SetTexture
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_81672b:
mov ebx, dword ptr [esp + 040h]
test byte ptr [ebx + 1], 0F0h
je near ptr loc_8167dc
mov eax, dword ptr [esp + 03Ch]
push 1
push eax
call near ptr _RwD3D9SetTexture
add esp, 8
cmp esi, 0FFh
je short loc_81679a
mov ecx, esi
shl ecx, 8
or ecx, esi
shl ecx, 8
or ecx, esi
shl ecx, 8
or ecx, esi
push ecx
push 03Ch
call near ptr _RwD3D9SetRenderState
push 019h
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 01Ah
push 1
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
jmp short loc_8167be
loc_81679a:
push 7
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 024h
loc_8167be:
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
jmp near ptr loc_816861
loc_8167dc:
mov edx, dword ptr [esp + 03Ch]
push 0
push edx
call near ptr _RwD3D9SetTexture
add esp, 8
cmp esi, 0FFh
je short loc_81683d
mov eax, esi
shl eax, 8
or eax, esi
shl eax, 8
or eax, esi
shl eax, 8
or eax, esi
push eax
push 03Ch
call near ptr _RwD3D9SetRenderState
push 019h
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 01Ah
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
jmp short loc_816861
loc_81683d:
push 7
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
add esp, 024h
loc_816861:
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_816897
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 01Ch]
push edx
mov edx, dword ptr [edi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 014h]
push 0
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_8168b6
loc_816897:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_8168b6:
test byte ptr [ebx + 1], 0F0h
je near ptr loc_816a6c
push 1
push 0
call near ptr _RwD3D9SetTexture
push 1
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_8168ea:
push 2
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 030h
loc_816919:
lea edx, [esp + 018h]
push edx
push 089h
call near ptr _RwD3D9GetRenderState
lea eax, [esp + 03Ch]
push eax
push 0Eh
call near ptr _RwD3D9GetRenderState
lea ecx, [esp + 040h]
push ecx
push 01Ch
call near ptr _RwD3D9GetRenderState
push 0
push 089h
call near ptr _RwD3D9SetRenderState
push 0
push 0Eh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [esp + 058h]
add esp, 028h
test eax, eax
je short loc_816978
lea edx, [esp + 040h]
push edx
push 022h
call near ptr _RwD3D9GetRenderState
push 0
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 010h
loc_816978:
mov eax, dword ptr [ebx + 8]
test eax, eax
je short loc_8169aa
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 01Ch]
push edx
mov edx, dword ptr [edi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 014h]
push 0
push edx
mov edx, dword ptr [ebx + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_8169c9
loc_8169aa:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [ebx + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_8169c9:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_8169e0
mov eax, dword ptr [esp + 040h]
push eax
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_8169e0:
mov ecx, dword ptr [esp + 034h]
push ecx
push 0Eh
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr [esp + 020h]
push edx
push 089h
call near ptr _RwD3D9SetRenderState
add esp, 010h
cmp esi, -1
jae short loc_816a14
push 0
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 6
jmp short loc_816a23
loc_816a14:
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
loc_816a23:
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 0Bh
call dword ptr [eax + 020h]
push 0
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 02Ch
loc_816a6c:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
