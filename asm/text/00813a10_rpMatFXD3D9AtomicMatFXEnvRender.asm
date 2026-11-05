.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ApplyEnvMapTextureMatrix:near
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern __rpMatFXD3D9AtomicMatFXDefaultRender:near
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
extern unk_8e29c4:byte
extern unk_c9ab74:byte
extern unk_c9ab98:byte
extern unk_c9ab9c:byte
extern unk_c9abb0:byte
extern unk_c9abb8:byte
public __rpMatFXD3D9AtomicMatFXEnvRender
public loc_813a99
public loc_813ae9
public loc_813b15
public loc_813b34
public loc_813b42
public loc_813b6d
public loc_813b75
public loc_813b98
public loc_813be2
public loc_813c13
public loc_813c56
public loc_813c7a
public loc_813ce7
public loc_813d1d
public loc_813d3c
public loc_813d66
public loc_813d9d
public loc_813dd3
public loc_813df2
public loc_813e1c
public loc_813e81
public loc_813ea0
public loc_813ec4
public loc_813f27
public loc_813f7d
public loc_813f83
public loc_813f89
public loc_813fbc
public loc_813fdb
public loc_813fff
public loc_814003
public loc_814029
public loc_8140c2
public loc_8140f1
public loc_814150
public loc_814182
public loc_8141a1
public loc_8141b8
public loc_8141ec
public loc_8141fb
public loc_81424c
public loc_814268
.text segment byte public use32 'CODE'
__rpMatFXD3D9AtomicMatFXEnvRender:
sub esp, 010h
mov edx, dword ptr ds:[unk_c9ab74]
push ebx
mov ebx, dword ptr [esp + 024h]
push ebp
push esi
mov esi, dword ptr [esp + 024h]
lea ecx, [ebx + ebx*2]
push edi
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [edx + eax*1]
fld dword ptr [eax + ecx*8 + 8]
fmul dword ptr ds:[sniperZoomValue]
lea ebp, [eax + ecx*8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov edi, dword ptr [esp + 030h]
and edi, 0FFh
je near ptr loc_81424c
mov eax, dword ptr [esp + 038h]
xor ecx, ecx
cmp eax, ecx
je near ptr loc_81424c
cmp dword ptr [eax], ecx
je near ptr loc_81424c
mov eax, dword ptr [esi + 010h]
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_813a99
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0170h]
loc_813a99:
test ebx, ebx
jne near ptr loc_813fff
mov al, byte ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 034h]
test al, 084h
je near ptr loc_813b34
test ebx, ebx
je short loc_813b34
push 0
push ebx
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [ebx]
mov cl, 020h
add esp, 8
mov dword ptr [esp + 028h], 1
test byte ptr [eax + 023h], cl
je short loc_813ae9
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [edx]
test byte ptr [eax + 023h], cl
je short loc_813ae9
cmp ebx, edx
je short loc_813ae9
push eax
call near ptr __rwD3D9RasterConvertToNonPalettized
add esp, 4
loc_813ae9:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
jne short loc_813b15
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_813b75
mov ecx, dword ptr [esi + 8]
cmp byte ptr [ecx + 7], 0FFh
jne short loc_813b75
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_813b15
push ebx
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
jne short loc_813b75
loc_813b15:
mov edx, dword ptr [esp + 038h]
push edx
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
je short loc_813b42
mov eax, dword ptr ds:[unk_c9ab98]
test eax, eax
je short loc_813b75
jmp near ptr loc_813c7a
loc_813b34:
push 0
push 0
call near ptr _RwD3D9SetTexture
add esp, 8
jmp short loc_813ae9
loc_813b42:
mov eax, dword ptr ds:[unk_c9abb0]
test eax, eax
jne short loc_813b6d
cmp edi, 0FFh
jne short loc_813b75
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_813b6d
mov eax, dword ptr ds:[unk_c9abb8]
test eax, eax
jne short loc_813b6d
mov eax, dword ptr ds:[unk_8e29c4]
test eax, eax
je short loc_813b75
loc_813b6d:
mov dword ptr [esp + 030h], 1
loc_813b75:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_813b98
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_813b98:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_813be2
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 2
xor ebx, ebx
push 2
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 3
push ebx
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push ebx
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 6
push ebx
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
jmp short loc_813c13
loc_813be2:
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
xor ebx, ebx
loc_813c13:
cmp dword ptr [esp + 030h], ebx
jne near ptr loc_813e1c
mov ebx, dword ptr [esp + 024h]
mov eax, dword ptr [ebx + 8]
test eax, eax
je short loc_813c56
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
mov ecx, dword ptr [ebx + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp near ptr loc_814003
loc_813c56:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [ebx + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
jmp near ptr loc_814003
loc_813c7a:
fld dword ptr [ebp + 8]
mov eax, dword ptr ds:[__RwD3DDevice]
lea ecx, [esp + 010h]
fst dword ptr [esp + 010h]
fst dword ptr [esp + 014h]
fst dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [eax]
push 1
push ecx
push 0
push eax
call dword ptr [edx + 01B4h]
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_813d66
mov edx, dword ptr [ebp]
mov eax, dword ptr [esp + 038h]
push edx
push 1
push eax
call near ptr _ApplyEnvMapTextureMatrix
mov eax, dword ptr ds:[unk_c9ab98]
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 0Ch
cmp ecx, eax
je short loc_813ce7
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_813ce7:
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_813d1d
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 014h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_813d3c
loc_813d1d:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_813d3c:
push 1
push 0
call near ptr _RwD3D9SetTexture
push 0
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_813d66:
mov eax, dword ptr [ebp]
mov ecx, dword ptr [esp + 038h]
push eax
push 0
push ecx
call near ptr _ApplyEnvMapTextureMatrix
mov eax, dword ptr ds:[unk_c9ab9c]
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 0Ch
cmp ecx, eax
je short loc_813d9d
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_813d9d:
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_813dd3
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 014h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_813df2
loc_813dd3:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_813df2:
push 0
push 0
call near ptr _RwD3D9SetTexture
push 0
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_813e1c:
cmp edi, 0FFh
jne near ptr loc_813ec4
cmp dword ptr [esp + 028h], ebx
jne near ptr loc_813ec4
mov eax, dword ptr [ebp]
mov ecx, dword ptr [esp + 038h]
push eax
push ebx
push ecx
call near ptr _ApplyEnvMapTextureMatrix
push 7
push 1
push ebx
call near ptr _RwD3D9SetTextureStageState
mov edi, dword ptr [esp + 03Ch]
add esp, 018h
cmp dword ptr [edi + 8], ebx
je short loc_813e81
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
push ebx
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_813ea0
loc_813e81:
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
loc_813ea0:
push ebx
push ebx
call near ptr _RwD3D9SetTexture
push ebx
push 018h
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 0Bh
push ebx
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_813ec4:
mov edx, dword ptr [ebp]
mov eax, dword ptr [esp + 038h]
mov ebp, 1
push edx
push ebp
push eax
call near ptr _ApplyEnvMapTextureMatrix
add esp, 0Ch
cmp edi, 0FFh
je short loc_813f27
mov ecx, edi
shl ecx, 8
or ecx, edi
shl ecx, 8
or ecx, edi
shl ecx, 8
or ecx, edi
push ecx
push 03Ch
call near ptr _RwD3D9SetRenderState
push 019h
push ebp
push ebp
call near ptr _RwD3D9SetTextureStageState
push ebp
push 01Ah
push ebp
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push ebp
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push ebp
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
jmp short loc_813f89
loc_813f27:
push 7
push ebp
push ebp
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push ebp
call near ptr _RwD3D9SetTextureStageState
push ebp
push 3
push ebp
call near ptr _RwD3D9SetTextureStageState
mov eax, dword ptr ds:[unk_8e29c4]
add esp, 024h
cmp eax, ebx
je short loc_813f89
mov dword ptr [esp + 038h], ebx
call near ptr __rwD3D9RenderStateFlushCache
mov eax, dword ptr ds:[__RwD3DDevice]
lea ecx, [esp + 038h]
push ecx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 0118h]
test eax, eax
jl short loc_813f7d
mov eax, dword ptr [esp + 038h]
mov dword ptr ds:[unk_c9abb8], ebp
cmp eax, ebp
je short loc_813f83
loc_813f7d:
mov dword ptr ds:[unk_c9abb8], ebx
loc_813f83:
mov dword ptr ds:[unk_8e29c4], ebx
loc_813f89:
mov edi, dword ptr [esp + 024h]
cmp dword ptr [edi + 8], ebx
je short loc_813fbc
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
push ebx
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_813fdb
loc_813fbc:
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
loc_813fdb:
push ebp
push ebx
call near ptr _RwD3D9SetTexture
push ebx
push 018h
push ebp
call near ptr _RwD3D9SetTextureStageState
push ebp
push 0Bh
push ebp
call near ptr _RwD3D9SetTextureStageState
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_813fff:
mov ebx, dword ptr [esp + 024h]
loc_814003:
mov edx, dword ptr [ebp]
mov eax, dword ptr [esp + 038h]
push edx
push 0
push eax
call near ptr _ApplyEnvMapTextureMatrix
add esp, 0Ch
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
test eax, eax
jne short loc_814029
push 1
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_814029:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 028h]
push ecx
push 0Ah
call dword ptr [edx + 024h]
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 038h]
push eax
push 0Bh
call dword ptr [ecx + 024h]
push 5
call near ptr __rwD3D9RenderStateSrcBlend
push 2
call near ptr __rwD3D9RenderStateDestBlend
mov edx, edi
add esp, 018h
shl edx, 8
or edx, edi
shl edx, 8
or edx, edi
shl edx, 8
or edi, edx
cmp edi, -1
jae short loc_8140c2
push edi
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
jmp short loc_8140f1
loc_8140c2:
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
loc_8140f1:
lea eax, [esp + 02Ch]
push eax
push 089h
call near ptr _RwD3D9GetRenderState
lea ecx, [esp + 03Ch]
push ecx
push 0Eh
call near ptr _RwD3D9GetRenderState
lea edx, [esp + 048h]
push edx
push 01Ch
call near ptr _RwD3D9GetRenderState
push 0
push 089h
call near ptr _RwD3D9SetRenderState
push 0
push 0Eh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [esp + 060h]
add esp, 028h
test eax, eax
je short loc_814150
lea eax, [esp + 024h]
push eax
push 022h
call near ptr _RwD3D9GetRenderState
push 0
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 010h
loc_814150:
mov eax, dword ptr [ebx + 8]
test eax, eax
je short loc_814182
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 014h]
push 0
push edx
mov edx, dword ptr [ebx + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_8141a1
loc_814182:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [ebx + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_8141a1:
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_8141b8
mov eax, dword ptr [esp + 024h]
push eax
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_8141b8:
mov ecx, dword ptr [esp + 034h]
push ecx
push 0Eh
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr [esp + 034h]
push edx
push 089h
call near ptr _RwD3D9SetRenderState
add esp, 010h
cmp edi, -1
jae short loc_8141ec
push 0
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 6
jmp short loc_8141fb
loc_8141ec:
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
loc_8141fb:
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr [esp + 03Ch]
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
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_81424c:
test ebx, ebx
jne short loc_814268
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 024h]
push ecx
push edx
push esi
push eax
call near ptr __rpMatFXD3D9AtomicMatFXDefaultRender
add esp, 010h
loc_814268:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
.text ends
end
