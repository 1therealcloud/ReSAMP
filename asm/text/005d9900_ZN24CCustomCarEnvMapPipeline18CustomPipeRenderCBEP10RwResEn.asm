.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CustomEnvMapPipeAtmData__allocate:near
extern D3D9GetTransScaleVector:near
extern D3D9RenderNotLit:near
extern D3D9RenderPreLit:near
extern _RwD3D9EnableLight:near
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetLight:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwD3D9SetTransform:near
extern _RwEngineInstance:byte
extern _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic:near
extern _ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_:byte
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern _ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE:byte
extern _ZN24CCustomCarEnvMapPipeline24ms_envMapAtmPluginOffsetE:byte
extern _ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE:byte
extern _ZN4Fx_c12GetFxQualityEv:near
extern __ftol2:near
extern __rwD3D9EnableClippingIfNeeded:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetIndices:near
extern __rwD3D9SetStreams:near
extern __rwD3D9SetVertexDeclaration:near
extern fOne:byte
extern g_fx:byte
extern matrix:byte
extern matrix2:byte
extern sub_5d8590:near
extern sub_5da790:near
extern sub_5daac0:near
extern unk_858628:byte
extern unk_858c48:byte
extern unk_859a3c:byte
extern unk_85f114:byte
extern unk_86be90:byte
extern unk_86bea4:byte
extern unk_af00ff:byte
extern unk_c02cb0:byte
extern unk_c02d4c:byte
extern unk_c02d58:byte
extern unk_c02d5c:byte
extern unk_c02d60:byte
extern unk_c02d74:byte
extern unk_c02d8c:byte
extern unk_c02d98:byte
extern unk_c02d9c:byte
extern unk_c02da0:byte
extern unk_c02db4:byte
public _ZN24CCustomCarEnvMapPipeline18CustomPipeRenderCBEP10RwResEntryPvhj
public loc_5d99ad
public loc_5d99b1
public loc_5d99d3
public loc_5d9a00
public loc_5d9a21
public loc_5d9a26
public loc_5d9a44
public loc_5d9a49
public loc_5d9a6e
public loc_5d9abb
public loc_5d9aed
public loc_5d9b04
public loc_5d9b09
public loc_5d9b25
public loc_5d9c15
public loc_5d9cac
public loc_5d9d08
public loc_5d9d1b
public loc_5d9d8c
public loc_5d9e0d
public loc_5d9e21
public loc_5d9e23
public loc_5d9e8d
public loc_5d9e96
public loc_5d9eab
public loc_5d9eba
public loc_5d9eda
public loc_5d9ef5
public loc_5d9f03
public loc_5d9f28
public loc_5d9f3f
.text segment byte public use32 'CODE'
_ZN24CCustomCarEnvMapPipeline18CustomPipeRenderCBEP10RwResEntryPvhj:
sub esp, 03Ch
fld dword ptr ds:[_ZN24CCustomCarEnvMapPipeline20m_EnvMapLightingMultE_]
push ebx
fmul dword ptr ds:[unk_86bea4]
push esi
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 018h]
xor ebx, ebx
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ebx
mov ecx, dword ptr [eax + 8]
push edi
push esi
mov dword ptr [esp + 038h], ecx
call near ptr _ZN18CVisibilityPlugins11GetAtomicIdEP8RpAtomic
movzx edx, byte ptr [esp + 058h]
push edx
test ah, 060h
push esi
setne byte ptr [esp + 01Ah]
call near ptr __rwD3D9EnableClippingIfNeeded
lea eax, [esp + 020h]
push eax
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 028h]
add esp, 014h
cmp eax, ebx
jne short loc_5d99ad
test byte ptr [esp + 058h], 8
jne short loc_5d99ad
push ebx
push ebx
mov dword ptr [esp + 028h], 1
call near ptr _RwD3D9SetTexture
push 0FF000000h
push 03Ch
call near ptr _RwD3D9SetRenderState
push 3
push 1
push ebx
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push ebx
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push ebx
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push ebx
call near ptr _RwD3D9SetTextureStageState
add esp, 040h
jmp short loc_5d99b1
loc_5d99ad:
mov dword ptr [esp + 020h], ebx
loc_5d99b1:
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 020h]
add esi, 018h
cmp eax, ebx
lea edi, [esi + 040h]
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 02Ch], edi
je short loc_5d99d3
push eax
call near ptr __rwD3D9SetIndices
add esp, 4
loc_5d99d3:
mov ecx, dword ptr [esi + 030h]
push ecx
lea edx, [esi + 010h]
push edx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [esi + 034h]
push eax
call near ptr __rwD3D9SetVertexDeclaration
mov eax, dword ptr [esi + 4]
add esp, 0Ch
cmp eax, ebx
jle near ptr loc_5d9f3f
mov dword ptr [esp + 030h], eax
push ebp
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d9a00:
mov esi, dword ptr [edi + 8]
mov ebx, dword ptr [esi + 010h]
test bl, 1
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov ebp, dword ptr [ecx + esi*1]
je short loc_5d9a21
mov al, byte ptr [esp + 012h]
test al, al
mov byte ptr [esp + 050h], 1
je short loc_5d9a26
loc_5d9a21:
mov byte ptr [esp + 050h], 0
loc_5d9a26:
test bl, 2
je short loc_5d9a44
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_5d9a44
mov edx, dword ptr [esp + 038h]
shr edx, 7
test dl, 1
mov byte ptr [esp + 013h], 1
jne short loc_5d9a49
loc_5d9a44:
mov byte ptr [esp + 013h], 0
loc_5d9a49:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 2
jl near ptr loc_5d9aed
shr ebx, 2
and bl, 1
test bl, bl
mov byte ptr [esp + 058h], bl
je near ptr loc_5d9b09
loc_5d9a6e:
mov eax, dword ptr [esp + 018h]
test eax, eax
je near ptr loc_5d9b09
mov eax, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline26ms_specularMapPluginOffsetE]
mov esi, dword ptr [eax + esi*1]
push offset unk_c02cb0
push 1
call near ptr _RwD3D9SetLight
push 1
push 1
call near ptr _RwD3D9EnableLight
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi]
add esp, 010h
db 0DCh,0C0h ; fadd st(0), st(0)
fst dword ptr [esp + 020h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5d9abb
mov dword ptr [esp + 020h], 03F800000h
loc_5d9abb:
fld dword ptr [esi]
push 1
fmul dword ptr ds:[unk_858628]
push 01Dh
fstp dword ptr [esp + 030h]
call near ptr _RwD3D9SetRenderState
push 0
push 08Eh
call near ptr _RwD3D9SetRenderState
push 0
push 092h
call near ptr _RwD3D9SetRenderState
add esp, 018h
jmp short loc_5d9b25
loc_5d9aed:
test bl, 4
je short loc_5d9b04
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_5d9b04
mov byte ptr [esp + 058h], 1
jmp near ptr loc_5d9a6e
loc_5d9b04:
mov byte ptr [esp + 058h], 0
loc_5d9b09:
push 0
push 01Dh
call near ptr _RwD3D9SetRenderState
add esp, 8
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 028h], 0
loc_5d9b25:
push 1
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
mov al, byte ptr [esp + 068h]
add esp, 018h
test al, al
je near ptr loc_5d9cac
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [ecx + 020h]
movsx edx, byte ptr [ebp]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 058h], edx
lea esi, [esp + 044h]
mov dword ptr [esp + 044h], 0
fild dword ptr [esp + 058h]
mov dword ptr [esp + 048h], 0
fmul dword ptr ds:[unk_858c48]
fstp dword ptr ds:[matrix]
movsx eax, byte ptr [ebp + 1]
mov dword ptr [esp + 058h], eax
mov eax, ebp
mov dword ptr ds:[unk_c02db4], 03F800000h
fild dword ptr [esp + 058h]
mov dword ptr ds:[unk_c02da0], 03F800000h
fmul dword ptr ds:[unk_858c48]
fstp dword ptr ds:[unk_c02d8c]
call near ptr D3D9GetTransScaleVector
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 048h]
push offset matrix
push 011h
mov dword ptr ds:[unk_c02d98], ecx
mov dword ptr ds:[unk_c02d9c], edx
call near ptr _RwD3D9SetTransform
mov eax, dword ptr [ebp + 8]
push 1
push eax
call near ptr _RwD3D9SetTexture
movzx ecx, byte ptr [ebp + 4]
mov dword ptr [esp + 068h], ecx
add esp, 018h
fild dword ptr [esp + 050h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_86be90]
call near ptr __ftol2
cmp eax, 0FFh
jle short loc_5d9c15
mov eax, 0FFh
loc_5d9c15:
movzx eax, al
mov edx, eax
or edx, 0FFFFFF00h
shl edx, 8
or edx, eax
shl edx, 8
or edx, eax
push edx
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
push 3
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 2
push 5
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
push 010001h
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
push 0103h
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
loc_5d9cac:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_5d9e0d
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24ms_envMapAtmPluginOffsetE]
mov edx, dword ptr [esp + 05Ch]
mov edi, dword ptr [ecx + edx*1]
lea esi, [ecx + edx*1]
xor ebx, ebx
add esp, 8
cmp edi, ebx
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
jne short loc_5d9d08
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline24m_gEnvMapPipeAtmDataPoolE]
call near ptr CPool_CustomEnvMapPipeAtmData__allocate
cmp eax, ebx
mov dword ptr [esi], eax
je short loc_5d9d1b
mov edi, eax
mov dword ptr [edi], ebx
mov dword ptr [edi + 8], ebx
mov dword ptr [edi + 4], ebx
loc_5d9d08:
mov ecx, dword ptr [esp + 054h]
lea eax, [esp + 044h]
push eax
mov esi, ebp
call near ptr sub_5d8590
add esp, 4
loc_5d9d1b:
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 048h]
push offset matrix2
push 011h
mov dword ptr ds:[unk_c02d74], 03F800000h
mov dword ptr ds:[unk_c02d60], 03F800000h
mov dword ptr ds:[unk_c02d4c], 03F800000h
mov dword ptr ds:[matrix2], 03F800000h
mov dword ptr ds:[unk_c02d58], ecx
mov dword ptr ds:[unk_c02d5c], edx
call near ptr _RwD3D9SetTransform
mov eax, dword ptr [ebp + 8]
push 1
push eax
call near ptr _RwD3D9SetTexture
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_85f114]
add esp, 010h
call near ptr __ftol2
cmp eax, 0FFh
jle short loc_5d9d8c
mov eax, 0FFh
loc_5d9d8c:
movzx ecx, al
shl ecx, 018h
or ecx, 0FFFFFFh
push ecx
push 03Ch
call near ptr _RwD3D9SetRenderState
push 0Eh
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
push 2
push 5
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 1
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
push 2
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
mov edi, dword ptr [esp + 060h]
add esp, 030h
loc_5d9e0d:
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_5d9e21
mov edx, dword ptr [edi + 8]
cmp byte ptr [edx + 7], 0FFh
jne short loc_5d9e21
push 0
jmp short loc_5d9e23
loc_5d9e21:
push 1
loc_5d9e23:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 028h]
add esp, 4
test eax, eax
jne near ptr loc_5d9ef5
mov eax, dword ptr [esp + 018h]
test eax, eax
je near ptr loc_5d9eda
mov ecx, dword ptr [edi + 8]
mov al, byte ptr [ecx + 4]
mov byte ptr [esp + 014h], al
mov dl, byte ptr [ecx + 5]
mov byte ptr [esp + 015h], dl
mov al, byte ptr [ecx + 6]
mov byte ptr [esp + 016h], al
mov dl, byte ptr [ecx + 7]
mov byte ptr [esp + 017h], dl
mov eax, dword ptr [esp + 014h]
and eax, 0FFFFFFh
cmp eax, offset unk_af00ff
ja short loc_5d9e96
je short loc_5d9eab
cmp eax, 0FF3Ch
ja short loc_5d9e8d
je short loc_5d9eab
cmp eax, 03CFFh
je short loc_5d9eab
cmp eax, 0AFFFh
je short loc_5d9eab
jmp short loc_5d9eba
loc_5d9e8d:
cmp eax, 0FFB9h
je short loc_5d9eab
jmp short loc_5d9eba
loc_5d9e96:
cmp eax, 0C8FF00h
je short loc_5d9eab
cmp eax, 0FF00FFh
je short loc_5d9eab
cmp eax, 0FFFF00h
jne short loc_5d9eba
loc_5d9eab:
mov byte ptr [esp + 016h], 0
mov byte ptr [esp + 015h], 0
mov byte ptr [esp + 014h], 0
loc_5d9eba:
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 020h]
push eax
mov eax, dword ptr [esp + 060h]
push edx
push eax
lea edx, [esp + 020h]
push edx
add ecx, 0Ch
push ecx
call near ptr sub_5da790
add esp, 014h
loc_5d9eda:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 02Ch]
push ecx
push edx
push edi
push eax
call near ptr D3D9RenderPreLit
add esp, 010h
jmp short loc_5d9f03
loc_5d9ef5:
mov ecx, dword ptr [esp + 02Ch]
push edi
push ecx
call near ptr D3D9RenderNotLit
add esp, 8
loc_5d9f03:
mov al, byte ptr [esp + 058h]
test al, al
je short loc_5d9f28
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_5d9f28
push 0
push 01Dh
call near ptr _RwD3D9SetRenderState
push 0
push 1
call near ptr _RwD3D9EnableLight
add esp, 010h
loc_5d9f28:
mov eax, dword ptr [esp + 034h]
add edi, 024h
dec eax
mov dword ptr [esp + 030h], edi
mov dword ptr [esp + 034h], eax
jne near ptr loc_5d9a00
pop ebp
loc_5d9f3f:
call near ptr sub_5daac0
push 1
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 0Bh
push 1
call near ptr _RwD3D9SetTextureStageState
push 0
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 030h
pop edi
pop esi
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
