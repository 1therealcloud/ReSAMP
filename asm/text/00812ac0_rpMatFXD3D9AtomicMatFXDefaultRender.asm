.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?texMat@?1??ApplyAnimTextureMatrix@@9@9:byte
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern _RwD3D9SetTransform:near
extern __RwD3DDevice:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateFlushCache:near
extern unk_8e29cc:byte
extern unk_8e29d8:byte
extern unk_8e29dc:byte
extern unk_8e29e8:byte
extern unk_8e29ec:byte
extern unk_c9ab74:byte
public __rpMatFXD3D9AtomicMatFXDefaultRender
public loc_812b57
public loc_812b9e
public loc_812bd4
public loc_812bf7
public loc_812c1b
public loc_812c51
public loc_812c70
public loc_812c85
.text segment byte public use32 'CODE'
__rpMatFXD3D9AtomicMatFXDefaultRender:
mov al, byte ptr [esp + 0Ch]
push ebx
push esi
xor ebx, ebx
push edi
mov edi, dword ptr [esp + 014h]
test al, 084h
push ebx
je near ptr loc_812b9e
mov eax, dword ptr [esp + 020h]
push eax
call near ptr _RwD3D9SetTexture
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr ds:[unk_c9ab74]
add esp, 8
mov eax, dword ptr [edx + ecx*1]
test eax, eax
je short loc_812b57
cmp dword ptr [eax + 030h], 5
jne short loc_812b57
mov ebx, eax
mov esi, dword ptr [ebx]
test esi, esi
je short loc_812b57
test dword ptr [esi + 0Ch], 020000h
jne short loc_812b57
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
loc_812b57:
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
jmp short loc_812bd4
loc_812b9e:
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
loc_812bd4:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_812bf7
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_812bf7:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
cmp ecx, eax
je short loc_812c1b
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_812c1b:
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_812c51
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
mov ecx, dword ptr [esi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
jmp short loc_812c70
loc_812c51:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [edi + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0144h]
loc_812c70:
pop edi
pop esi
test ebx, ebx
pop ebx
je short loc_812c85
push 0
push 018h
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 0Ch
loc_812c85:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
