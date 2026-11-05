.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern D3D9RenderNotLit:near
extern D3D9RenderPreLit:near
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetSurfaceProperties:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwEngineInstance:byte
extern _ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE:byte
extern __ftol2:near
extern __rwD3D9EnableClippingIfNeeded:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetIndices:near
extern __rwD3D9SetStreams:near
extern __rwD3D9SetVertexDeclaration:near
extern unk_858c48:byte
extern unk_859a3c:byte
extern unk_86be90:byte
extern unk_c02c70:byte
extern unk_c02c84:byte
extern unk_c02c98:byte
extern unk_c02cac:byte
public _ZN23CCustomBuildingPipeline18CustomPipeRenderCBEP10RwResEntryPvhj
public loc_5d7853
public loc_5d7857
public loc_5d7871
public loc_5d78a0
public loc_5d795a
public loc_5d79ee
public loc_5d7a02
public loc_5d7a04
public loc_5d7a34
public loc_5d7a4b
public loc_5d7a55
public loc_5d7a68
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingPipeline18CustomPipeRenderCBEP10RwResEntryPvhj:
push ecx
movzx eax, byte ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push ebp
push esi
push edi
push eax
xor esi, esi
push ecx
mov dword ptr [esp + 014h], esi
call near ptr __rwD3D9EnableClippingIfNeeded
lea edx, [esp + 014h]
push edx
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 01Ch]
add esp, 010h
cmp eax, esi
jne short loc_5d7853
test byte ptr [esp + 020h], 8
jne short loc_5d7853
push esi
push esi
mov dword ptr [esp + 024h], 1
call near ptr _RwD3D9SetTexture
push 0FF000000h
push 03Ch
call near ptr _RwD3D9SetRenderState
push 3
push 1
push esi
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push esi
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push esi
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push esi
call near ptr _RwD3D9SetTextureStageState
add esp, 040h
jmp short loc_5d7857
loc_5d7853:
mov dword ptr [esp + 01Ch], esi
loc_5d7857:
mov ebp, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 020h]
add ebp, 018h
cmp eax, esi
lea edi, [ebp + 040h]
je short loc_5d7871
push eax
call near ptr __rwD3D9SetIndices
add esp, 4
loc_5d7871:
mov eax, dword ptr [ebp + 030h]
push eax
lea ecx, [ebp + 010h]
push ecx
call near ptr __rwD3D9SetStreams
mov edx, dword ptr [ebp + 034h]
push edx
call near ptr __rwD3D9SetVertexDeclaration
mov eax, dword ptr [ebp + 4]
add esp, 0Ch
cmp eax, esi
jle near ptr loc_5d7a68
mov dword ptr [esp + 018h], eax
push ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d78a0:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr ds:[_ZN24CCustomCarEnvMapPipeline21ms_envMapPluginOffsetE]
mov bl, byte ptr [eax + 010h]
mov esi, dword ptr [ecx + eax*1]
push 1
push 1
push 1
and bl, 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
test bl, bl
je near ptr loc_5d79ee
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [edx + 020h]
movsx eax, byte ptr [esi]
mov dword ptr [esp + 020h], eax
push 1
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr ds:[unk_c02c70]
movsx ecx, byte ptr [esi + 1]
mov dword ptr [esp + 024h], ecx
mov dword ptr ds:[unk_c02cac], 03F800000h
mov dword ptr ds:[unk_c02c98], 03F800000h
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr ds:[unk_c02c84]
mov edx, dword ptr [esi + 8]
push edx
call near ptr _RwD3D9SetTexture
movzx eax, byte ptr [esi + 4]
mov dword ptr [esp + 028h], eax
add esp, 010h
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr ds:[unk_86be90]
call near ptr __ftol2
cmp eax, 0FFh
jle short loc_5d795a
mov eax, 0FFh
loc_5d795a:
movzx eax, al
mov ecx, eax
or ecx, 0FFFFFF00h
shl ecx, 8
or ecx, eax
shl ecx, 8
or ecx, eax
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
push 0
push 018h
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 1
push 2
call near ptr _RwD3D9SetTextureStageState
add esp, 03Ch
loc_5d79ee:
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_5d7a02
mov edx, dword ptr [edi + 8]
cmp byte ptr [edx + 7], 0FFh
jne short loc_5d7a02
push 0
jmp short loc_5d7a04
loc_5d7a02:
push 1
loc_5d7a04:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 024h]
add esp, 4
test eax, eax
jne short loc_5d7a4b
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_5d7a34
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [esp + 024h]
push ecx
lea edx, [eax + 4]
push edx
add eax, 0Ch
push eax
call near ptr _RwD3D9SetSurfaceProperties
add esp, 0Ch
loc_5d7a34:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 024h]
push ecx
push edx
push edi
push ebp
call near ptr D3D9RenderPreLit
add esp, 010h
jmp short loc_5d7a55
loc_5d7a4b:
push edi
push ebp
call near ptr D3D9RenderNotLit
add esp, 8
loc_5d7a55:
mov eax, dword ptr [esp + 01Ch]
add edi, 024h
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_5d78a0
pop ebx
loc_5d7a68:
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
pop ebp
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
