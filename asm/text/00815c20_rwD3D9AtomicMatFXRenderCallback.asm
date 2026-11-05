.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetRenderState:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetSurfaceProperties:near
extern _RwD3D9SetTexture:near
extern _RwD3D9SetTextureStageState:near
extern __RwD3DDevice:byte
extern __rpMatFXD3D9AtomicMatFXBumpMapRender:near
extern __rpMatFXD3D9AtomicMatFXDefaultRender:near
extern __rpMatFXD3D9AtomicMatFXDualPassRender:near
extern __rpMatFXD3D9AtomicMatFXEnvRender:near
extern __rpMatFXD3D9AtomicMatFXRenderBlack:near
extern __rwD3D9EnableClippingIfNeeded:near
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetStreams:near
extern unk_c9ab74:byte
public __rwD3D9AtomicMatFXRenderCallback
public loc_815ca8
public loc_815cb0
public loc_815ce0
public loc_815d1e
public loc_815d2c
public loc_815d40
public loc_815d42
public loc_815d72
public loc_815d86
public loc_815d89
public loc_815d96
public loc_815d98
public loc_815dac
public loc_815dc2
public loc_815dc8
public loc_815ddb
public loc_815def
public loc_815dff
public loc_815e09
public loc_815e14
public loc_815e18
.text segment byte public use32 'CODE'
__rwD3D9AtomicMatFXRenderCallback:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push ebx
push esi
and eax, 0FFh
push edi
push eax
push ecx
call near ptr __rwD3D9EnableClippingIfNeeded
lea edx, [esp + 01Ch]
push edx
push 089h
call near ptr _RwD3D9GetRenderState
mov eax, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 02Ch]
add esp, 010h
test eax, eax
jne short loc_815ca8
test bl, 8
jne short loc_815ca8
push 0
push 0
mov dword ptr [esp + 020h], 1
call near ptr _RwD3D9SetTexture
push 0FF000000h
push 03Ch
call near ptr _RwD3D9SetRenderState
push 3
push 1
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 3
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push 0
call near ptr _RwD3D9SetTextureStageState
push 3
push 6
push 0
call near ptr _RwD3D9SetTextureStageState
add esp, 040h
jmp short loc_815cb0
loc_815ca8:
mov dword ptr [esp + 018h], 0
loc_815cb0:
mov eax, dword ptr [esp + 010h]
lea edi, [eax + 018h]
mov eax, dword ptr [eax + 020h]
lea esi, [edi + 040h]
test eax, eax
je short loc_815ce0
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
je short loc_815ce0
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A0h]
loc_815ce0:
mov eax, dword ptr [edi + 030h]
lea ecx, [edi + 010h]
push eax
push ecx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [edi + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_815d1e
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov ecx, dword ptr [edi + 034h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 015Ch]
loc_815d1e:
mov eax, dword ptr [edi + 4]
test eax, eax
db 0Fh,084h,0EBh,00h,00h,00h ; je 0x815e14
push ebp
mov ebp, eax
loc_815d2c:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_815d40
mov edx, dword ptr [esi + 8]
cmp byte ptr [edx + 7], 0FFh
jne short loc_815d40
push 0
jmp short loc_815d42
loc_815d40:
push 1
loc_815d42:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 020h]
add esp, 4
test eax, eax
db 0Fh,085h,0A9h,00h,00h,00h ; jne 0x815dff
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_815d72
mov eax, dword ptr [esi + 8]
push ebx
lea ecx, [eax + 4]
add eax, 0Ch
push ecx
push eax
call near ptr _RwD3D9SetSurfaceProperties
add esp, 0Ch
loc_815d72:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [ecx + edx*1]
test eax, eax
jne short loc_815d86
xor edx, edx
jmp short loc_815d89
loc_815d86:
mov edx, dword ptr [eax + 030h]
loc_815d89:
dec edx
cmp edx, 5
db 077h,060h ; ja 0x815def
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x815e18]
dd offset loc_815e18
loc_815d96:
push 0
loc_815d98:
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [ecx]
push eax
push ecx
push ebx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXBumpMapRender
add esp, 018h
jmp short loc_815e09
loc_815dac:
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [ecx]
push edx
push eax
push 0
push ebx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXEnvRender
add esp, 018h
jmp short loc_815e09
loc_815dc2:
mov edx, dword ptr [eax + 01Ch]
push edx
jmp short loc_815d98
loc_815dc8:
mov edx, dword ptr [eax]
mov eax, dword ptr [ecx]
push edx
push eax
push ebx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXDualPassRender
add esp, 014h
jmp short loc_815e09
loc_815ddb:
mov edx, dword ptr [eax + 018h]
mov eax, dword ptr [ecx]
push edx
push eax
push ebx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXDualPassRender
add esp, 014h
jmp short loc_815e09
loc_815def:
mov ecx, dword ptr [ecx]
push ecx
push ebx
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXDefaultRender
add esp, 010h
jmp short loc_815e09
loc_815dff:
push esi
push edi
call near ptr __rpMatFXD3D9AtomicMatFXRenderBlack
add esp, 8
loc_815e09:
add esi, 024h
dec ebp
db 0Fh,085h,019h,0FFh,0FFh,0FFh ; jne 0x815d2c
pop ebp
loc_815e14:
pop edi
pop esi
pop ebx
ret
loc_815e18:
dd offset loc_815d96
dd offset loc_815dac
dd offset loc_815dc2
dd offset loc_815dc8
dd offset loc_815def
dd offset loc_815ddb
.text ends
end
