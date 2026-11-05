.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?texMat@?1??ApplyAnimTextureMatrix@@9@9:byte
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwD3D9SetTransform:near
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
extern unk_8e29c0:byte
extern unk_8e29cc:byte
extern unk_8e29d8:byte
extern unk_8e29dc:byte
extern unk_8e29e8:byte
extern unk_8e29ec:byte
extern unk_c9ab74:byte
extern unk_c9abac:byte
extern unk_c9abb0:byte
extern unk_c9abb4:byte
extern unk_c9abbc:byte
public __rpMatFXD3D9AtomicMatFXDualPassRender
public loc_812d84
public loc_812d91
public loc_812def
public loc_812e25
public loc_812e89
public loc_812eab
public loc_812eca
public loc_812ee1
public loc_812fb7
public loc_812ff8
public loc_81304f
public loc_81313e
public loc_8131cc
public loc_8132b9
public loc_8132d4
public loc_813300
public loc_81333d
public loc_8133be
public loc_8133c8
public loc_8133de
public loc_813443
public loc_813466
public loc_81348e
public loc_8134cf
public loc_813549
public loc_81358f
public loc_8135ab
public loc_813698
public loc_8136d9
public loc_81371b
public loc_813722
public loc_813745
public loc_8137bf
public loc_8137d2
public loc_8137e4
public loc_8137ef
public loc_8137fa
public loc_813806
public loc_81387e
public loc_813889
public loc_81388b
public loc_813895
public loc_8138af
public loc_8138e5
public loc_813908
public loc_81392e
public loc_813940
public loc_81396c
public loc_8139c5
public loc_8139ee
public loc_813a0a
.text segment byte public use32 'CODE'
__rpMatFXD3D9AtomicMatFXDualPassRender:
sub esp, 010h
push ebp
mov ebp, dword ptr [esp + 028h]
test ebp, ebp
je near ptr loc_8139ee
cmp dword ptr [ebp], 0
je near ptr loc_8139ee
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[unk_c9ab74]
push ebx
push esi
mov ecx, dword ptr [eax + 8]
xor esi, esi
push edi
mov dword ptr [esp + 034h], esi
mov eax, dword ptr [edx + ecx*1]
mov ebx, 1
cmp dword ptr [eax + 030h], 6
je short loc_812d84
mov dword ptr [esp + 010h], eax
jmp short loc_812d91
loc_812d84:
lea ecx, [eax + 018h]
mov esi, eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 034h], esi
loc_812d91:
mov al, byte ptr [esp + 02Ch]
mov edi, dword ptr [esp + 030h]
test al, 084h
push 0
je short loc_812def
push edi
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
jmp short loc_812e25
loc_812def:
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
loc_812e25:
test esi, esi
je short loc_812e89
mov edx, dword ptr [esp + 034h]
mov esi, dword ptr [edx]
test esi, esi
je short loc_812e89
test dword ptr [esi + 0Ch], 020000h
jne short loc_812e89
push 2
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
mov eax, dword ptr [esi]
push offset ?texMat@?1??ApplyAnimTextureMatrix@@9@9
mov dword ptr ds:[?texMat@?1??ApplyAnimTextureMatrix@@9@9], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr ds:[unk_8e29cc], ecx
mov edx, dword ptr [esi + 010h]
mov dword ptr ds:[unk_8e29d8], edx
mov eax, dword ptr [esi + 014h]
mov dword ptr ds:[unk_8e29dc], eax
mov ecx, dword ptr [esi + 030h]
mov dword ptr ds:[unk_8e29e8], ecx
mov edx, dword ptr [esi + 034h]
push 010h
mov dword ptr ds:[unk_8e29ec], edx
call near ptr _RwD3D9SetTransform
add esp, 014h
loc_812e89:
test edi, edi
je short loc_812eab
mov eax, dword ptr [edi]
mov cl, 020h
test byte ptr [eax + 023h], cl
je short loc_812eab
mov eax, dword ptr [ebp]
test byte ptr [eax + 023h], cl
je short loc_812eab
cmp edi, ebp
je short loc_812eab
push eax
call near ptr __rwD3D9RasterConvertToNonPalettized
add esp, 4
loc_812eab:
mov eax, dword ptr ds:[unk_c9abac]
test eax, eax
je near ptr loc_813443
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 4]
cmp eax, 9
jne short loc_812eca
cmp dword ptr [ecx + 8], 1
je short loc_812ee1
loc_812eca:
cmp eax, 1
mov edx, 3
jne near ptr loc_81304f
cmp dword ptr [ecx + 8], edx
jne near ptr loc_81304f
loc_812ee1:
test edi, edi
je near ptr loc_812ff8
push 1
push ebp
call near ptr _RwD3D9SetTexture
mov eax, dword ptr ds:[unk_c9abbc]
add esp, 8
cmp eax, 3
jne near ptr loc_812fb7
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
push 4
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
push 4
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
push 0
push 2
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 4
push 4
push 2
call near ptr _RwD3D9SetTextureStageState
push 0
push 5
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 024h
xor ebx, ebx
jmp near ptr loc_8133c8
loc_812fb7:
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
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
xor ebx, ebx
jmp near ptr loc_8133c8
loc_812ff8:
push 0
push ebp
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
xor ebx, ebx
jmp near ptr loc_8133c8
loc_81304f:
cmp eax, 5
jne near ptr loc_8131cc
cmp dword ptr [ecx + 8], 6
jne near ptr loc_8131cc
test edi, edi
je near ptr loc_81313e
cmp dword ptr ds:[unk_c9abbc], edx
jb near ptr loc_813443
push 1
push ebp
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
push 6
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
push 6
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
xor ebx, ebx
jmp near ptr loc_8133c8
loc_81313e:
push -1
push 03Ch
call near ptr _RwD3D9SetRenderState
push 0
push ebp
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
jmp near ptr loc_81358f
loc_8131cc:
cmp eax, 9
jne near ptr loc_8134cf
cmp dword ptr [ecx + 8], edx
jne near ptr loc_8134cf
mov eax, dword ptr ds:[unk_c9abb4]
test eax, eax
je near ptr loc_813443
test edi, edi
je near ptr loc_8132d4
push 1
push ebp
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
mov eax, dword ptr ds:[unk_c9abbc]
add esp, 02Ch
cmp eax, 3
jne near ptr loc_8132b9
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
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 4
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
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
push 6
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
jmp short loc_813300
loc_8132b9:
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
jmp short loc_813300
loc_8132d4:
push 0
push ebp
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
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 02Ch
loc_813300:
mov eax, dword ptr ds:[unk_8e29c0]
xor esi, esi
cmp eax, esi
je near ptr loc_81371b
mov dword ptr [esp + 030h], esi
call near ptr __rwD3D9RenderStateFlushCache
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 030h]
push edx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0118h]
test eax, eax
jl short loc_81333d
cmp dword ptr [esp + 030h], 1
jne short loc_81333d
xor ebx, ebx
jmp near ptr loc_8133be
loc_81333d:
push esi
push edi
mov dword ptr ds:[unk_c9abb4], esi
call near ptr _RwD3D9SetTexture
push 4
push 1
push esi
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push esi
call near ptr _RwD3D9SetTextureStageState
push esi
push 3
push esi
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push esi
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push esi
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push esi
push 6
push esi
call near ptr _RwD3D9SetTextureStageState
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
push 1
push esi
call near ptr _RwD3D9SetTexture
add esp, 044h
loc_8133be:
cmp ebx, esi
mov dword ptr ds:[unk_8e29c0], esi
jne short loc_813443
loc_8133c8:
mov al, byte ptr [esp + 02Ch]
test al, al
js short loc_8133de
push 0
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
loc_8133de:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_813443
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_813443
test dword ptr [esi + 0Ch], 020000h
jne short loc_813443
push 2
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
mov ecx, dword ptr [esi]
push offset ?texMat@?1??ApplyAnimTextureMatrix@@9@9
mov dword ptr ds:[?texMat@?1??ApplyAnimTextureMatrix@@9@9], ecx
mov edx, dword ptr [esi + 4]
mov dword ptr ds:[unk_8e29cc], edx
mov eax, dword ptr [esi + 010h]
mov dword ptr ds:[unk_8e29d8], eax
mov ecx, dword ptr [esi + 014h]
mov dword ptr ds:[unk_8e29dc], ecx
mov edx, dword ptr [esi + 030h]
mov dword ptr ds:[unk_8e29e8], edx
mov eax, dword ptr [esi + 034h]
push 011h
mov dword ptr ds:[unk_8e29ec], eax
call near ptr _RwD3D9SetTransform
add esp, 014h
loc_813443:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_813466
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_813466:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
mov eax, dword ptr [ecx + 010h]
cmp edx, eax
je short loc_81348e
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_81348e:
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 8]
test eax, eax
je near ptr loc_813722
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov esi, dword ptr [ecx + 020h]
mov edx, dword ptr [eax]
push esi
mov esi, dword ptr [ecx + 01Ch]
push esi
mov esi, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 014h]
push esi
push 0
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp near ptr loc_813745
loc_8134cf:
cmp eax, 2
jne near ptr loc_8135ab
cmp dword ptr [ecx + 8], eax
jne near ptr loc_8135ab
test edi, edi
je short loc_813549
mov eax, dword ptr ds:[unk_c9abb0]
test eax, eax
je near ptr loc_813443
push 1
push ebp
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
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
xor ebx, ebx
jmp near ptr loc_8133c8
loc_813549:
push 0
push ebp
call near ptr _RwD3D9SetTexture
push 3
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 6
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
loc_81358f:
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
xor ebx, ebx
jmp near ptr loc_8133c8
loc_8135ab:
cmp eax, 1
jne near ptr loc_813443
mov eax, dword ptr [esp + 010h]
cmp dword ptr [eax + 8], 5
jne near ptr loc_813443
test edi, edi
je near ptr loc_8136d9
push 1
push ebp
call near ptr _RwD3D9SetTexture
mov eax, dword ptr ds:[unk_c9abbc]
add esp, 8
cmp eax, 3
jne near ptr loc_813698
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
push 4
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 022h
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 1
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
push 4
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
push 0
push 2
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 3
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
push 4
push 4
push 2
call near ptr _RwD3D9SetTextureStageState
push 0
push 5
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 024h
xor ebx, ebx
jmp near ptr loc_8133c8
loc_813698:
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
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
xor ebx, ebx
jmp near ptr loc_8133c8
loc_8136d9:
push 0
push ebp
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
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
loc_81371b:
xor ebx, ebx
jmp near ptr loc_8133c8
loc_813722:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov esi, dword ptr [ecx + 020h]
mov ecx, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
push esi
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
loc_813745:
test ebx, ebx
je near ptr loc_81396c
push 0
push ebp
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [esp + 03Ch]
add esp, 8
test eax, eax
je short loc_8137bf
mov edx, eax
mov esi, dword ptr [edx + 4]
test esi, esi
je short loc_8137bf
test dword ptr [esi + 0Ch], 020000h
jne short loc_8137bf
push 2
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
mov eax, dword ptr [esi]
push offset ?texMat@?1??ApplyAnimTextureMatrix@@9@9
mov dword ptr ds:[?texMat@?1??ApplyAnimTextureMatrix@@9@9], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr ds:[unk_8e29cc], ecx
mov edx, dword ptr [esi + 010h]
mov dword ptr ds:[unk_8e29d8], edx
mov eax, dword ptr [esi + 014h]
mov dword ptr ds:[unk_8e29dc], eax
mov ecx, dword ptr [esi + 030h]
mov dword ptr ds:[unk_8e29e8], ecx
mov edx, dword ptr [esi + 034h]
push 010h
mov dword ptr ds:[unk_8e29ec], edx
call near ptr _RwD3D9SetTransform
add esp, 014h
loc_8137bf:
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
test eax, eax
jne short loc_8137d2
push 1
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_8137d2:
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 4]
cmp eax, 9
jne short loc_8137e4
cmp dword ptr [esi + 8], 1
je short loc_8137fa
loc_8137e4:
cmp eax, 1
jne short loc_8137ef
cmp dword ptr [esi + 8], 3
je short loc_8137fa
loc_8137ef:
cmp eax, 9
jne short loc_813806
cmp dword ptr [esi + 8], 3
jne short loc_813806
loc_8137fa:
push 0
push 0Fh
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_813806:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 018h]
push eax
push 0Ah
call dword ptr [ecx + 024h]
mov eax, dword ptr ds:[_RwEngineInstance]
lea edx, [esp + 024h]
push edx
push 0Bh
call dword ptr [eax + 024h]
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr __rwD3D9RenderStateSrcBlend
mov edx, dword ptr [esi + 8]
push edx
call near ptr __rwD3D9RenderStateDestBlend
lea eax, [esp + 03Ch]
push eax
push 0Eh
call near ptr _RwD3D9GetRenderState
push 0
push 0Eh
call near ptr _RwD3D9SetRenderState
lea ecx, [esp + 058h]
push ecx
push 01Ch
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 060h]
add esp, 030h
test eax, eax
je short loc_813895
lea edx, [esp + 014h]
push edx
push 022h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esi + 8]
add esp, 8
cmp eax, 2
jne short loc_81387e
push 0
jmp short loc_81388b
loc_81387e:
cmp dword ptr [esi + 4], 9
je short loc_813889
cmp eax, 3
jne short loc_813895
loc_813889:
push -1
loc_81388b:
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_813895:
mov esi, dword ptr [esp + 02Ch]
and esi, 080h
je short loc_8138af
push 1
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
loc_8138af:
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_8138e5
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov ebx, dword ptr [ecx + 020h]
mov edx, dword ptr [eax]
push ebx
mov ebx, dword ptr [ecx + 01Ch]
push ebx
mov ebx, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 014h]
push ebx
push 0
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_813908
loc_8138e5:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov ebx, dword ptr [ecx + 020h]
mov ecx, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
push ebx
push ecx
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
loc_813908:
mov edx, dword ptr [esp + 024h]
push edx
push 0Eh
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [esp + 038h]
add esp, 8
test eax, eax
je short loc_81392e
mov eax, dword ptr [esp + 014h]
push eax
push 022h
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_81392e:
test esi, esi
je short loc_813940
push 0
push 0Bh
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
loc_813940:
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 0Bh
call dword ptr [ecx + 020h]
add esp, 014h
jmp short loc_8139c5
loc_81396c:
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
push 1
push 0
call near ptr _RwD3D9SetTexture
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 2
call near ptr _RwD3D9SetTextureStageState
mov al, byte ptr [esp + 070h]
add esp, 044h
test al, al
js short loc_8139c5
push 1
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
loc_8139c5:
mov eax, dword ptr [esp + 034h]
pop edi
pop esi
pop ebx
test eax, eax
je short loc_813a0a
push 0
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
pop ebp
add esp, 010h
ret
loc_8139ee:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push eax
push ecx
push edx
call near ptr __rpMatFXD3D9AtomicMatFXDefaultRender
add esp, 010h
loc_813a0a:
pop ebp
add esp, 010h
ret
db 090h
.text ends
end
