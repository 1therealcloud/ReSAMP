.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RenderStateFlushCache:near
public __rpMatFXD3D9AtomicMatFXRenderBlack
public loc_812cb3
public loc_812cdd
public loc_812d14
.text segment byte public use32 'CODE'
__rpMatFXD3D9AtomicMatFXRenderBlack:
mov eax, dword ptr ds:[__rwD3D9LastPixelShaderUsed]
test eax, eax
je short loc_812cb3
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01ACh]
loc_812cb3:
mov ecx, dword ptr ds:[__rwD3D9LastVertexShaderUsed]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov eax, dword ptr [esi + 010h]
cmp ecx, eax
je short loc_812cdd
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0170h]
loc_812cdd:
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_812d14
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
mov ecx, dword ptr [edi + 0Ch]
push ecx
push eax
call dword ptr [edx + 0148h]
pop edi
pop esi
ret
loc_812d14:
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
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
