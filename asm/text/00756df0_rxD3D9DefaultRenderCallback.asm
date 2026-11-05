.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RwD3D9CameraIsBBoxFullyInsideFrustum:near
extern _RwD3D9CameraIsSphereFullyInsideFrustum:near
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetSurfaceProperties:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateIsVertexAlphaEnable:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetStreams:near
extern __rwD3D9TextureHasAlpha:near
public __rxD3D9DefaultRenderCallback
public loc_756e17
public loc_756e3d
public loc_756e4e
public loc_756e8d
public loc_756ecb
public loc_756f92
public loc_756fd5
public loc_756fef
public loc_757011
public loc_757043
public loc_757062
public loc_757074
public loc_757097
public loc_7570be
public loc_7570c2
public loc_7570e3
public loc_7570f1
public loc_7570f9
public loc_757115
public loc_75714c
public loc_757161
public loc_757165
public loc_7571cf
public loc_757222
public loc_75726e
public loc_75729d
public loc_7572a1
public loc_7572bf
public loc_7572c3
public loc_7572e7
public loc_75731d
public loc_75733c
public loc_75736e
.text segment byte public use32 'CODE'
__rxD3D9DefaultRenderCallback:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
sub esp, 8
push ebx
push ebp
push esi
push edi
xor edi, edi
cmp eax, edi
je short loc_756e17
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], edi
push edi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_756e17:
mov edx, dword ptr ds:[_RwEngineInstance]
mov al, byte ptr [esp + 024h]
cmp al, 1
mov esi, dword ptr [edx]
jne short loc_756e3d
mov eax, dword ptr [esp + 020h]
push eax
call near ptr _RpAtomicGetWorldBoundingSphere
push eax
push esi
call near ptr _RwD3D9CameraIsSphereFullyInsideFrustum
add esp, 0Ch
jmp short loc_756e4e
loc_756e3d:
mov ecx, dword ptr [esp + 020h]
add ecx, 060h
push ecx
push esi
call near ptr _RwD3D9CameraIsBBoxFullyInsideFrustum
add esp, 8
loc_756e4e:
xor edx, edx
cmp eax, edi
sete dl
push edx
push 088h
call near ptr _RwD3D9SetRenderState
mov ebp, dword ptr [esp + 024h]
add esp, 8
mov eax, dword ptr [ebp + 020h]
cmp eax, edi
je short loc_756e8d
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
je short loc_756e8d
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebp + 020h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A0h]
loc_756e8d:
mov eax, dword ptr [ebp + 048h]
lea ecx, [ebp + 028h]
push eax
push ecx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [ebp + 04Ch]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_756ecb
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov ecx, dword ptr [ebp + 04Ch]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 015Ch]
loc_756ecb:
lea edx, [esp + 010h]
push edx
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 018h]
add esp, 8
cmp eax, edi
jne near ptr loc_757097
mov ebx, dword ptr [esp + 028h]
test bl, 8
jne near ptr loc_757097
lea eax, [esp + 028h]
push eax
push 01Ah
call near ptr _RwD3D9GetRenderState
lea ecx, [esp + 028h]
push ecx
push 9
call near ptr _RwD3D9GetRenderState
push edi
call near ptr __rwD3D9RenderStateVertexAlphaEnable
push 0FF000000h
push 03Ch
call near ptr _RwD3D9SetRenderState
push edi
push 01Ah
call near ptr _RwD3D9SetRenderState
push 1
push 9
call near ptr _RwD3D9SetRenderState
push 3
push 1
push edi
call near ptr _RwD3D9SetTextureStageState
push 2
push 2
push edi
call near ptr _RwD3D9SetTextureStageState
add esp, 044h
push 3
push 3
push edi
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push edi
call near ptr _RwD3D9SetTextureStageState
push 2
push 5
push edi
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push edi
call near ptr _RwD3D9SetTextureStageState
push edi
push edi
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [ebp + 01Ch]
add esp, 038h
test eax, eax
je near ptr loc_757074
and ebx, 084h
lea esi, [ebp + 068h]
mov dword ptr [esp + 024h], eax
loc_756f92:
test ebx, ebx
je short loc_756fd5
mov edx, dword ptr [esi - 8]
mov eax, dword ptr [edx]
test eax, eax
je short loc_756fd5
push eax
call near ptr __rwD3D9TextureHasAlpha
add esp, 4
test eax, eax
je short loc_756fd5
mov eax, dword ptr [esi - 8]
push 0
mov ecx, dword ptr [eax]
push ecx
call near ptr _RwD3D9SetTexture
add esp, 8
test edi, edi
jne short loc_756fef
push 4
push 4
push 0
mov edi, 1
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
jmp short loc_756fef
loc_756fd5:
test edi, edi
je short loc_756fef
xor edi, edi
push 3
push 4
push edi
call near ptr _RwD3D9SetTextureStageState
push edi
push edi
call near ptr _RwD3D9SetTexture
add esp, 014h
loc_756fef:
mov eax, dword ptr [esi]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_757011
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_757011:
mov eax, dword ptr [ebp + 020h]
test eax, eax
je short loc_757043
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esi + 4]
push 0
push ecx
mov ecx, dword ptr [ebp + 024h]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_757062
loc_757043:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [ebp + 024h]
push ecx
push eax
call dword ptr [edx + 0144h]
loc_757062:
mov eax, dword ptr [esp + 024h]
add esi, 024h
dec eax
mov dword ptr [esp + 024h], eax
jne near ptr loc_756f92
loc_757074:
mov edx, dword ptr [esp + 028h]
push edx
push 01Ah
call near ptr _RwD3D9SetRenderState
mov eax, dword ptr [esp + 028h]
push eax
push 9
call near ptr _RwD3D9SetRenderState
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_757097:
call near ptr __rwD3D9RenderStateIsVertexAlphaEnable
mov ecx, eax
mov eax, dword ptr [ebp + 01Ch]
cmp eax, edi
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], 080000000h
je near ptr loc_75736e
add ebp, 068h
mov dword ptr [esp + 014h], eax
jmp short loc_7570c2
loc_7570be:
mov ecx, dword ptr [esp + 020h]
loc_7570c2:
mov edi, dword ptr [ebp - 8]
xor ebx, ebx
mov al, byte ptr [edi + 7]
lea esi, [edi + 4]
cmp al, 0FFh
jne short loc_7570e3
mov eax, dword ptr [ebp - 4]
test eax, eax
jne short loc_7570e3
test ecx, ecx
je short loc_7570f9
mov dword ptr [esp + 020h], ebx
push ebx
jmp short loc_7570f1
loc_7570e3:
test ecx, ecx
jne short loc_7570f9
mov dword ptr [esp + 020h], 1
push 1
loc_7570f1:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
add esp, 4
loc_7570f9:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_757115
mov ecx, dword ptr [esp + 028h]
lea edx, [edi + 0Ch]
push ecx
push esi
push edx
call near ptr _RwD3D9SetSurfaceProperties
add esp, 0Ch
jmp short loc_75714c
loc_757115:
test byte ptr [esp + 028h], 040h
je short loc_75714c
cmp dword ptr [esi], -1
je short loc_75714c
xor eax, eax
xor ecx, ecx
mov ah, byte ptr [esi + 3]
mov cl, byte ptr [esi + 1]
mov al, byte ptr [esi]
xor edx, edx
mov dl, byte ptr [esi + 2]
mov ebx, 2
shl eax, 8
or eax, ecx
shl eax, 8
or eax, edx
push eax
push 03Ch
call near ptr _RwD3D9SetRenderState
add esp, 8
loc_75714c:
mov eax, dword ptr [edi]
test eax, eax
je short loc_757161
test byte ptr [esp + 028h], 084h
je short loc_757161
push 0
or ebx, 1
push eax
jmp short loc_757165
loc_757161:
push 0
push 0
loc_757165:
call near ptr _RwD3D9SetTexture
mov eax, dword ptr [esp + 02Ch]
add esp, 8
cmp ebx, eax
je near ptr loc_7572c3
test bl, 1
je near ptr loc_757222
test al, 1
jne short loc_7571cf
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
mov eax, dword ptr [esp + 06Ch]
add esp, 048h
loc_7571cf:
test bl, 2
je near ptr loc_7572a1
push 4
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 2
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 1
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 5
push 1
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
jmp near ptr loc_7572bf
loc_757222:
test bl, 2
je short loc_75726e
push 4
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 2
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 4
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 0
push 5
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 048h
jmp short loc_75729d
loc_75726e:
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
loc_75729d:
mov eax, dword ptr [esp + 024h]
loc_7572a1:
cmp eax, 3
jne short loc_7572bf
push 1
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
loc_7572bf:
mov dword ptr [esp + 024h], ebx
loc_7572c3:
mov eax, dword ptr [ebp]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_7572e7
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebp]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 0170h]
loc_7572e7:
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_75731d
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [ebp + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [ebp + 0Ch]
push edx
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [ebp + 4]
push 0
push edx
mov edx, dword ptr [esi + 024h]
push edx
push eax
call dword ptr [ecx + 0148h]
jmp short loc_75733c
loc_75731d:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [ebp + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [ebp + 4]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esi + 024h]
push edx
push eax
call dword ptr [ecx + 0144h]
loc_75733c:
mov eax, dword ptr [esp + 014h]
add ebp, 024h
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_7570be
cmp dword ptr [esp + 024h], 3
jne short loc_75736e
push 1
push 1
push 1
call near ptr _RwD3D9SetTextureStageState
push 1
push 4
push 1
call near ptr _RwD3D9SetTextureStageState
add esp, 018h
loc_75736e:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
