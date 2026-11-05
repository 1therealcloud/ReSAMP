.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetTexture:near
extern __RwD3DDevice:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9TextureHasAlpha:near
extern sniperZoomValue:byte
extern unk_c9ab74:byte
extern unk_c9ab94:byte
extern unk_c9aba0:byte
extern unk_c9aba4:byte
extern unk_c9aba8:byte
public __rpMatFXD3D9VertexShaderAtomicBumpMapRender
public loc_817334
public loc_8173f0
public loc_8173f7
public loc_817402
public loc_81741b
public loc_817434
public loc_817458
public loc_81748f
public loc_8174ae
.text segment byte public use32 'CODE'
__rpMatFXD3D9VertexShaderAtomicBumpMapRender:
sub esp, 014h
push esi
mov esi, dword ptr [esp + 028h]
push edi
push 0
push esi
call near ptr _RwD3D9SetTexture
push 1
push esi
call near ptr _RwD3D9SetTexture
mov edi, dword ptr [esp + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
add esp, 010h
mov eax, dword ptr [edi + 010h]
cmp ecx, eax
je short loc_817334
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [edi + 010h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0170h]
loc_817334:
push ebx
push 0
call near ptr __rwD3D9RenderStateVertexAlphaEnable
lea eax, [esp + 034h]
push eax
push 01Bh
call near ptr _RwD3D9GetRenderState
lea ecx, [esp + 018h]
push ecx
push 0Fh
call near ptr _RwD3D9GetRenderState
push 0
push 01Bh
call near ptr _RwD3D9SetRenderState
push 0
push 0Fh
call near ptr _RwD3D9SetRenderState
mov ebx, dword ptr [esp + 058h]
add esp, 024h
test ebx, ebx
je near ptr loc_817434
mov eax, dword ptr ds:[unk_c9aba0]
test eax, eax
je near ptr loc_817434
mov edx, dword ptr [edi + 8]
mov eax, dword ptr ds:[unk_c9ab74]
mov esi, dword ptr [edx + eax*1]
add esi, 018h
fld dword ptr [esi + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 034h]
mov al, byte ptr [esp + 034h]
test al, al
je near ptr loc_817434
fld dword ptr [esi + 8]
push 2
push ebx
fst dword ptr [esp + 018h]
fst dword ptr [esp + 01Ch]
fst dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [esi + 0Ch]
add esp, 8
test eax, eax
je short loc_8173f7
push ebx
call near ptr __rwD3D9TextureHasAlpha
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
add esp, 4
test eax, eax
je short loc_8173f0
mov eax, dword ptr ds:[unk_c9aba4]
jmp short loc_817402
loc_8173f0:
mov eax, dword ptr ds:[unk_c9aba8]
jmp short loc_817402
loc_8173f7:
mov eax, dword ptr ds:[unk_c9aba0]
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
loc_817402:
cmp ecx, eax
je short loc_81741b
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_81741b:
mov eax, dword ptr ds:[__RwD3DDevice]
lea edx, [esp + 010h]
push 1
push edx
mov ecx, dword ptr [eax]
push 0
push eax
call dword ptr [ecx + 01B4h]
jmp short loc_817458
loc_817434:
mov ecx, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
mov eax, dword ptr ds:[unk_c9ab94]
cmp ecx, eax
je short loc_817458
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01ACh]
loc_817458:
mov esi, dword ptr [esp + 024h]
pop ebx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_81748f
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
jmp short loc_8174ae
loc_81748f:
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
loc_8174ae:
mov eax, dword ptr [esp + 02Ch]
push eax
push 01Bh
call near ptr _RwD3D9SetRenderState
mov ecx, dword ptr [esp + 010h]
push ecx
push 0Fh
call near ptr _RwD3D9SetRenderState
push 1
push 0
call near ptr _RwD3D9SetTexture
push 2
push 0
call near ptr _RwD3D9SetTexture
add esp, 020h
pop edi
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
