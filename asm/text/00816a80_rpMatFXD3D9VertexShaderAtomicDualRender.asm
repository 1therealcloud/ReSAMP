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
extern __rpD3DVertexShaderSetUVAnimMatrix:near
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RasterConvertToNonPalettized:near
extern __rwD3D9RenderStateDestBlend:near
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateIsVertexAlphaEnable:near
extern __rwD3D9RenderStateSrcBlend:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern unk_c9ab74:byte
public __rpMatFXD3D9VertexShaderAtomicDualRender
public loc_816ab4
public loc_816ad3
public loc_816b32
public loc_816b67
public loc_816b89
public loc_816b9c
public loc_816bde
public loc_816c32
public loc_816d10
public loc_816db2
public loc_816dff
public loc_816e2f
public loc_816e99
public loc_816ef7
public loc_816f49
public loc_816f82
public loc_816f8a
public loc_816fad
public loc_816fe9
public loc_816fed
public loc_817010
public loc_817034
public loc_81706a
public loc_817089
public loc_8170c8
public loc_8170d8
public loc_8170ec
public loc_8170f1
public loc_817127
public loc_81713c
public loc_81714f
public loc_817161
public loc_81716c
public loc_817177
public loc_817183
public loc_8171ee
public loc_8171f9
public loc_8171fb
public loc_817205
public loc_817237
public loc_817256
public loc_81727b
public loc_8172ac
.text segment byte public use32 'CODE'
__rpMatFXD3D9VertexShaderAtomicDualRender:
sub esp, 020h
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr ds:[unk_c9ab74]
push ebx
push ebp
mov ecx, dword ptr [eax + 8]
push esi
push edi
mov edi, 6
mov eax, dword ptr [edx + ecx*1]
mov dword ptr [esp + 010h], 0
mov ebp, 1
cmp dword ptr [eax + 030h], edi
je short loc_816ab4
mov dword ptr [esp + 014h], eax
jmp short loc_816ad3
loc_816ab4:
lea ecx, [eax + 018h]
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 014h], ecx
je short loc_816ad3
mov edx, dword ptr [esp + 048h]
mov ecx, dword ptr [eax]
push edx
push ecx
call near ptr __rpD3DVertexShaderSetUVAnimMatrix
add esp, 8
loc_816ad3:
mov edx, dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 03Ch]
push 0
test byte ptr [edx + 1], 0F0h
je short loc_816b32
push ebx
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
push edi
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp short loc_816b67
loc_816b32:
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
push edi
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
loc_816b67:
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 040h]
test eax, eax
jne near ptr loc_816fe9
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 4]
cmp eax, 9
jne short loc_816b89
cmp dword ptr [ecx + 8], 1
je short loc_816b9c
loc_816b89:
cmp eax, 1
jne near ptr loc_816c32
cmp dword ptr [ecx + 8], 3
jne near ptr loc_816c32
loc_816b9c:
test ebx, ebx
je short loc_816bde
push 1
push esi
call near ptr _RwD3D9SetTexture
push 4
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
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
jmp near ptr loc_816f82
loc_816bde:
push 0
push esi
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
push edi
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp near ptr loc_816f8a
loc_816c32:
cmp eax, 5
jne near ptr loc_816db2
cmp dword ptr [ecx + 8], edi
jne near ptr loc_816db2
test ebx, ebx
je near ptr loc_816d10
push 1
push esi
call near ptr _RwD3D9SetTexture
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
push 0Dh
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 2
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 0Dh
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
call near ptr _RwD3D9SetTextureStageState
push 4
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 0
push 2
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 2
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push 2
call near ptr _RwD3D9SetTextureStageState
push 0
push 5
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
jmp near ptr loc_816f8a
loc_816d10:
push -1
push 03Ch
call near ptr _RwD3D9SetRenderState
push 0
push esi
call near ptr _RwD3D9SetTexture
push 0Dh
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
push 0Dh
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 040h
push 2
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 4
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 0
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 0
push 5
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
jmp near ptr loc_816f8a
loc_816db2:
cmp eax, 9
jne short loc_816e2f
cmp dword ptr [ecx + 8], 3
jne short loc_816e2f
test ebx, ebx
je short loc_816dff
push 1
push esi
call near ptr _RwD3D9SetTexture
push 5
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
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
jmp near ptr loc_816f82
loc_816dff:
push 0
push esi
call near ptr _RwD3D9SetTexture
push 5
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push edi
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 02Ch
jmp near ptr loc_816f8a
loc_816e2f:
cmp eax, 2
jne near ptr loc_816ef7
cmp dword ptr [ecx + 8], eax
jne near ptr loc_816ef7
test ebx, ebx
je short loc_816e99
push 1
push esi
call near ptr _RwD3D9SetTexture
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
push 0
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 1
push edi
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp near ptr loc_816f8a
loc_816e99:
push 0
push esi
call near ptr _RwD3D9SetTexture
push 3
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push edi
push 0
call near ptr _RwD3D9SetTextureStageState
push 7
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 0
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
jmp near ptr loc_816f8a
loc_816ef7:
cmp eax, 1
jne near ptr loc_816fe9
cmp dword ptr [ecx + 8], 5
jne near ptr loc_816fe9
test ebx, ebx
je short loc_816f49
push 1
push esi
call near ptr _RwD3D9SetTexture
push 4
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 022h
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push edi
push 1
jmp short loc_816f82
loc_816f49:
push 0
push esi
call near ptr _RwD3D9SetTexture
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 022h
push 2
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
push edi
push 0
loc_816f82:
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
loc_816f8a:
xor ebp, ebp
test ebx, ebx
je short loc_816fad
mov eax, dword ptr [ebx]
mov cl, 020h
test byte ptr [eax + 023h], cl
je short loc_816fad
mov eax, dword ptr [esi]
test byte ptr [eax + 023h], cl
je short loc_816fad
cmp ebx, esi
je short loc_816fad
push eax
call near ptr __rwD3D9RasterConvertToNonPalettized
add esp, 4
loc_816fad:
mov eax, dword ptr [esp + 044h]
mov cl, byte ptr [eax + 1]
and cl, 0F0h
cmp cl, 010h
jne short loc_816fe9
mov edx, dword ptr [eax]
lea ecx, [esp + 028h]
mov dword ptr [esp + 048h], edx
mov al, byte ptr [esp + 04Bh]
and al, 3
lea edx, [esp + 048h]
or al, 014h
push ecx
push edx
mov byte ptr [esp + 053h], al
call near ptr __rpD3D9GetVertexShader
mov ebx, dword ptr [esp + 040h]
add esp, 8
mov dword ptr [ebx + 010h], eax
jmp short loc_816fed
loc_816fe9:
mov ebx, dword ptr [esp + 038h]
loc_816fed:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_817010
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_817010:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_817034
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [ebx + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_817034:
mov edi, dword ptr [esp + 034h]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_81706a
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [ebx + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [ebx + 01Ch]
push ecx
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [ebx + 014h]
push 0
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_817089
loc_81706a:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [ebx + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
loc_817089:
test ebp, ebp
je near ptr loc_8172ac
push 0
push esi
call near ptr _RwD3D9SetTexture
mov ebp, dword ptr [esp + 04Ch]
mov esi, dword ptr [esp + 018h]
add esp, 8
mov al, byte ptr [ebp + 1]
mov edx, dword ptr [ebp]
and al, 0F0h
mov dword ptr [esp + 048h], edx
test esi, esi
je short loc_8170d8
cmp al, 010h
jbe short loc_8170c8
mov cl, byte ptr [esp + 04Bh]
and cl, 3
or cl, 01Ch
mov byte ptr [esp + 04Bh], cl
jmp short loc_8170f1
loc_8170c8:
mov dl, byte ptr [esp + 04Bh]
and dl, 3
or dl, 018h
mov byte ptr [esp + 04Bh], dl
jmp short loc_8170f1
loc_8170d8:
cmp al, 010h
jbe short loc_8170ec
mov cl, byte ptr [esp + 04Bh]
and cl, 3
or cl, 010h
mov byte ptr [esp + 04Bh], cl
jmp short loc_8170f1
loc_8170ec:
and byte ptr [esp + 04Bh], 3
loc_8170f1:
lea edx, [esp + 028h]
lea eax, [esp + 048h]
push edx
push eax
call near ptr __rpD3D9GetVertexShader
mov dword ptr [ebx + 010h], eax
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
add esp, 8
cmp ecx, eax
je short loc_817127
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0170h]
loc_817127:
test esi, esi
je short loc_81713c
mov ecx, dword ptr [esi + 4]
lea eax, [esp + 028h]
push eax
push ecx
call near ptr __rpD3DVertexShaderSetUVAnimMatrix
add esp, 8
loc_81713c:
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
test eax, eax
jne short loc_81714f
push 1
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_81714f:
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 4]
cmp eax, 9
jne short loc_817161
cmp dword ptr [esi + 8], 1
je short loc_817177
loc_817161:
cmp eax, 1
jne short loc_81716c
cmp dword ptr [esi + 8], 3
je short loc_817177
loc_81716c:
cmp eax, 9
jne short loc_817183
cmp dword ptr [esi + 8], 3
jne short loc_817183
loc_817177:
push 0
push 0Fh
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_817183:
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 020h]
push edx
push 0Ah
call dword ptr [eax + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [esp + 02Ch]
push ecx
push 0Bh
call dword ptr [edx + 024h]
mov eax, dword ptr [esi + 4]
push eax
call near ptr __rwD3D9RenderStateSrcBlend
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr __rwD3D9RenderStateDestBlend
lea edx, [esp + 030h]
push edx
push 0Eh
call near ptr _RwD3D9GetRenderState
push 0
push 0Eh
call near ptr _RwD3D9SetRenderState
mov al, byte ptr [ebp + 3]
add esp, 028h
test al, 3
je short loc_817205
lea eax, [esp + 01Ch]
push eax
push 022h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esi + 8]
add esp, 8
cmp eax, 2
jne short loc_8171ee
push 0
jmp short loc_8171fb
loc_8171ee:
cmp dword ptr [esi + 4], 9
je short loc_8171f9
cmp eax, 3
jne short loc_817205
loc_8171f9:
push -1
loc_8171fb:
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_817205:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_817237
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [ebx + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [ebx + 01Ch]
push edx
mov edx, dword ptr [ebx + 018h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [ebx + 014h]
push 0
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_817256
loc_817237:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [ebx + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [edi + 0Ch]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_817256:
mov eax, dword ptr [esp + 018h]
push eax
push 0Eh
call near ptr _RwD3D9SetRenderState
mov al, byte ptr [ebp + 3]
add esp, 8
test al, 3
je short loc_81727b
mov ecx, dword ptr [esp + 01Ch]
push ecx
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_81727b:
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Bh
call dword ptr [edx + 020h]
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_8172ac:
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
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 038h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h
.text ends
end
