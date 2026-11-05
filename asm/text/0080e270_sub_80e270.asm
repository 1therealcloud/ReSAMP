.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferLock:near
extern _RwD3D9DynamicVertexBufferUnlock:near
extern _RwD3D9SetRenderState:near
extern _RwD3D9SetStreamSource:near
extern _RwD3D9SetTextureStageState:near
extern _RwD3D9SetTransformWorld:near
extern __RwD3DDevice:byte
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwD3D9RWGetRasterStage:near
extern __rwD3D9RenderStateFlushCache:near
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern unk_88513c:byte
extern unk_c9ab30:byte
extern unk_c9ab34:byte
extern unk_c9ab38:byte
extern unk_c9ab3c:byte
extern unk_c9ab40:byte
extern unk_c9ab44:byte
extern unk_c9ab48:byte
extern unk_c9ab4c:byte
public sub_80e270
public loc_80e2a6
public loc_80e2b8
public loc_80e2bf
public loc_80e2c1
public loc_80e2f4
public loc_80e2f6
public loc_80e33b
public loc_80e378
public loc_80e39f
public loc_80e3bc
public loc_80e3d9
public loc_80e425
public loc_80e42f
public loc_80e438
public loc_80e449
public loc_80e452
public loc_80e456
public loc_80e4a9
public loc_80e4e7
public loc_80e4f2
public loc_80e522
public loc_80e56b
public loc_80e5c1
public loc_80e5ef
public loc_80e5fd
public loc_80e61d
public loc_80e663
public loc_80e677
public loc_80e6db
public loc_80e71f
public loc_80e729
public loc_80e72d
public loc_80e731
public loc_80e75f
public loc_80e792
public loc_80e7c5
public loc_80e7d8
public loc_80e7e2
public loc_80e7eb
public loc_80e7fc
public loc_80e805
public loc_80e80d
public loc_80e84a
public loc_80e878
public loc_80e87e
public loc_80e89e
public loc_80e8dd
public loc_80e90b
public loc_80e937
public loc_80e944
public loc_80e958
.text segment byte public use32 'CODE'
sub_80e270:
sub esp, 01Ch
mov eax, dword ptr ds:[unk_c9ab30]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 0Ch]
mov eax, dword ptr [eax + 4]
xor ebx, ebx
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edi]
test al, 1
je short loc_80e2a6
mov esi, dword ptr ds:[unk_c9ab48]
mov dword ptr [esp + 028h], 1
mov dword ptr [esp + 01Ch], 018h
jmp short loc_80e2b8
loc_80e2a6:
mov esi, dword ptr ds:[unk_c9ab4c]
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 01Ch], 010h
loc_80e2b8:
test al, 2
je short loc_80e2bf
push ebx
jmp short loc_80e2c1
loc_80e2bf:
push 1
loc_80e2c1:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov ecx, dword ptr [edi + 4]
add esp, 4
push ecx
call near ptr _RwD3D9SetTransformWorld
push ebx
push 089h
call near ptr _RwD3D9SetRenderState
push ebx
push 08Fh
call near ptr _RwD3D9SetRenderState
mov al, byte ptr [edi]
add esp, 014h
test al, 4
je short loc_80e2f4
push ebx
jmp short loc_80e2f6
loc_80e2f4:
push 1
loc_80e2f6:
push 088h
call near ptr _RwD3D9SetRenderState
add esp, 8
push ebx
call near ptr __rwD3D9RWGetRasterStage
add esp, 4
test eax, eax
jne short loc_80e33b
push 3
push 1
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 3
push ebx
call near ptr _RwD3D9SetTextureStageState
push 3
push 4
push ebx
call near ptr _RwD3D9SetTextureStageState
push ebx
push 6
push ebx
call near ptr _RwD3D9SetTextureStageState
add esp, 030h
jmp short loc_80e378
loc_80e33b:
push 4
push 1
push ebx
call near ptr _RwD3D9SetTextureStageState
push 2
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
loc_80e378:
cmp dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], esi
je short loc_80e39f
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], esi
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
push esi
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 015Ch]
loc_80e39f:
cmp dword ptr ds:[__rwD3D9LastVertexShaderUsed], ebx
je short loc_80e3bc
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], ebx
push ebx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0170h]
loc_80e3bc:
cmp dword ptr ds:[__rwD3D9LastPixelShaderUsed], ebx
je short loc_80e3d9
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], ebx
push ebx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01ACh]
loc_80e3d9:
mov eax, dword ptr [edi + 024h]
mov edx, dword ptr ds:[unk_c9ab30]
mov ecx, dword ptr [eax*4 + unk_88513c]
xor eax, eax
mov ax, word ptr [edx]
mov dword ptr [esp + 024h], ecx
cmp eax, ebx
mov dword ptr [esp + 014h], eax
db 0Fh,086h,039h,05h,00h,00h ; jbe 0x80e937
mov ebp, dword ptr [edi + 028h]
cmp ebp, ebx
db 0Fh,084h,0BCh,03h,00h,00h ; je 0x80e7c5
mov ebx, dword ptr [edi + 02Ch]
test ebx, ebx
db 0Fh,086h,0B1h,03h,00h,00h ; jbe 0x80e7c5
mov eax, ecx
add eax, -2
cmp eax, 4
db 077h,034h ; ja 0x80e452
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x80e944]
dd offset loc_80e944
loc_80e425:
mov esi, ebx
shr esi, 1
mov dword ptr [esp + 010h], esi
jmp short loc_80e456
loc_80e42f:
lea esi, [ebx - 1]
mov dword ptr [esp + 010h], esi
jmp short loc_80e456
loc_80e438:
mov eax, 0AAAAAAABh
mul ebx
mov esi, edx
shr esi, 1
mov dword ptr [esp + 010h], esi
jmp short loc_80e456
loc_80e449:
lea esi, [ebx - 2]
mov dword ptr [esp + 010h], esi
jmp short loc_80e456
loc_80e452:
mov esi, dword ptr [esp + 010h]
loc_80e456:
mov edi, dword ptr [esp + 014h]
cmp ebx, edi
ja near ptr loc_80e56b
cmp ebx, 8
ja near ptr loc_80e56b
mov edx, dword ptr [esp + 01Ch]
lea ecx, [esp + 020h]
push offset unk_c9ab34
push ecx
push offset unk_c9ab38
push ebx
push edx
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
test eax, eax
je near ptr loc_80e72d
mov eax, dword ptr [esp + 028h]
xor edx, edx
test eax, eax
je short loc_80e4e7
test ebx, ebx
jbe near ptr loc_80e522
mov eax, dword ptr [esp + 020h]
add eax, 8
loc_80e4a9:
mov edi, dword ptr [esp + 018h]
xor ecx, ecx
mov cx, word ptr [ebp + edx*2]
add eax, 018h
inc edx
lea ecx, [ecx + ecx*8]
cmp edx, ebx
lea ecx, [edi + ecx*4]
mov edi, dword ptr [ecx]
mov dword ptr [eax - 020h], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [eax - 01Ch], edi
mov edi, dword ptr [ecx + 8]
mov dword ptr [eax - 018h], edi
mov edi, dword ptr [ecx + 018h]
mov dword ptr [eax - 014h], edi
mov edi, dword ptr [ecx + 01Ch]
mov dword ptr [eax - 010h], edi
mov ecx, dword ptr [ecx + 020h]
mov dword ptr [eax - 0Ch], ecx
jb short loc_80e4a9
jmp short loc_80e522
loc_80e4e7:
test ebx, ebx
jbe short loc_80e522
mov eax, dword ptr [esp + 020h]
add eax, 8
loc_80e4f2:
mov edi, dword ptr [esp + 018h]
xor ecx, ecx
mov cx, word ptr [ebp + edx*2]
add eax, 010h
inc edx
lea ecx, [ecx + ecx*8]
cmp edx, ebx
lea ecx, [edi + ecx*4]
mov edi, dword ptr [ecx]
mov dword ptr [eax - 018h], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [eax - 014h], edi
mov edi, dword ptr [ecx + 8]
mov dword ptr [eax - 010h], edi
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [eax - 0Ch], ecx
jb short loc_80e4f2
loc_80e522:
mov edx, dword ptr ds:[unk_c9ab38]
push edx
call near ptr _RwD3D9DynamicVertexBufferUnlock
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr ds:[unk_c9ab38]
push eax
push 0
push ecx
push 0
call near ptr _RwD3D9SetStreamSource
add esp, 014h
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr ds:[unk_c9ab34]
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push ecx
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 0144h]
jmp near ptr loc_80e71f
loc_80e56b:
mov eax, dword ptr ds:[unk_c9ab40]
test eax, eax
je near ptr loc_80e731
cmp ebx, 0FFFFh
ja near ptr loc_80e731
mov eax, dword ptr [esp + 01Ch]
lea edx, [esp + 020h]
push offset unk_c9ab34
push edx
push offset unk_c9ab38
push edi
push eax
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
test eax, eax
je near ptr loc_80e72d
mov eax, dword ptr [esp + 028h]
mov edx, edi
test eax, eax
je short loc_80e5ef
mov ecx, dword ptr [esp + 020h]
lea eax, [ecx + 8]
mov ecx, dword ptr [esp + 018h]
add ecx, 8
loc_80e5c1:
mov esi, dword ptr [ecx - 8]
add ecx, 024h
mov dword ptr [eax - 8], esi
mov esi, dword ptr [ecx - 028h]
mov dword ptr [eax - 4], esi
mov esi, dword ptr [ecx - 024h]
mov dword ptr [eax], esi
mov esi, dword ptr [ecx - 014h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [ecx - 010h]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [ecx - 0Ch]
mov dword ptr [eax + 0Ch], esi
add eax, 018h
dec edx
jne short loc_80e5c1
jmp short loc_80e61d
loc_80e5ef:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
add eax, 8
add ecx, 8
loc_80e5fd:
mov esi, dword ptr [ecx - 8]
add ecx, 024h
mov dword ptr [eax - 8], esi
mov esi, dword ptr [ecx - 028h]
mov dword ptr [eax - 4], esi
mov esi, dword ptr [ecx - 024h]
mov dword ptr [eax], esi
mov esi, dword ptr [ecx - 014h]
mov dword ptr [eax + 4], esi
add eax, 010h
dec edx
jne short loc_80e5fd
loc_80e61d:
mov edx, dword ptr ds:[unk_c9ab38]
push edx
call near ptr _RwD3D9DynamicVertexBufferUnlock
mov ecx, dword ptr ds:[unk_c9ab3c]
add esp, 4
lea esi, [ebx + ebx*1]
lea eax, [ecx + ebx*1]
cmp eax, 0FFFFh
mov eax, dword ptr ds:[unk_c9ab40]
jbe short loc_80e663
lea edx, [esp + 020h]
push 02800h
push edx
mov dword ptr ds:[unk_c9ab3c], 0
mov ecx, dword ptr [eax]
push esi
push 0
push eax
call dword ptr [ecx + 02Ch]
jmp short loc_80e677
loc_80e663:
mov edx, dword ptr [eax]
lea edi, [esp + 020h]
push 01800h
push edi
add ecx, ecx
push esi
push ecx
push eax
call dword ptr [edx + 02Ch]
loc_80e677:
test eax, eax
jl near ptr loc_80e729
mov edi, dword ptr [esp + 020h]
mov ecx, esi
mov edx, ecx
mov esi, ebp
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr ds:[unk_c9ab40]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[unk_c9ab38]
push edx
push 0
push eax
push 0
call near ptr _RwD3D9SetStreamSource
mov eax, dword ptr ds:[unk_c9ab40]
mov ecx, dword ptr ds:[__rwD3D9LastIndexBufferUsed]
add esp, 010h
cmp ecx, eax
je short loc_80e6db
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 01A0h]
loc_80e6db:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr ds:[unk_c9ab3c]
push edx
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr ds:[unk_c9ab34]
push 0
push edx
mov edx, dword ptr [esp + 038h]
push edx
push eax
call dword ptr [ecx + 0148h]
mov ecx, dword ptr ds:[unk_c9ab3c]
mov esi, dword ptr [esp + 010h]
add ecx, ebx
mov dword ptr ds:[unk_c9ab3c], ecx
loc_80e71f:
test eax, eax
db 0Fh,08Dh,010h,02h,00h,00h ; jge 0x80e937
jmp short loc_80e72d
loc_80e729:
mov esi, dword ptr [esp + 010h]
loc_80e72d:
mov edi, dword ptr [esp + 014h]
loc_80e731:
mov eax, dword ptr ds:[unk_c9ab44]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
cmp ecx, eax
je short loc_80e75f
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
push eax
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 015Ch]
loc_80e75f:
push 0
push 0
push 0
push 0
call near ptr _RwD3D9SetStreamSource
mov eax, dword ptr ds:[__rwD3D9LastIndexBufferUsed]
add esp, 010h
test eax, eax
je short loc_80e792
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], 0
push 0
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 01A0h]
loc_80e792:
call near ptr __rwD3D9RenderStateFlushCache
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr ds:[__RwD3DDevice]
push 024h
push ecx
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [eax]
push 065h
push ebp
push esi
push edi
push 0
push ecx
push eax
call dword ptr [edx + 0150h]
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 01Ch
ret
loc_80e7c5:
mov ebp, dword ptr [esp + 024h]
lea eax, [ebp - 2]
cmp eax, 4
db 077h,034h ; ja 0x80e805
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x80e958]
dd offset loc_80e958
loc_80e7d8:
mov edi, dword ptr [esp + 014h]
mov esi, edi
shr esi, 1
jmp short loc_80e80d
loc_80e7e2:
mov edi, dword ptr [esp + 014h]
lea esi, [edi - 1]
jmp short loc_80e80d
loc_80e7eb:
mov edi, dword ptr [esp + 014h]
mov eax, 0AAAAAAABh
mul edi
mov esi, edx
shr esi, 1
jmp short loc_80e80d
loc_80e7fc:
mov edi, dword ptr [esp + 014h]
lea esi, [edi - 2]
jmp short loc_80e80d
loc_80e805:
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
loc_80e80d:
mov ebx, dword ptr [esp + 01Ch]
lea edx, [esp + 024h]
push offset unk_c9ab34
push edx
push offset unk_c9ab38
push edi
push ebx
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
test eax, eax
je near ptr loc_80e8dd
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 018h]
test eax, eax
mov eax, dword ptr [esp + 024h]
mov edx, edi
je short loc_80e878
add eax, 8
add ecx, 8
loc_80e84a:
mov edi, dword ptr [ecx - 8]
add ecx, 024h
mov dword ptr [eax - 8], edi
mov edi, dword ptr [ecx - 028h]
mov dword ptr [eax - 4], edi
mov edi, dword ptr [ecx - 024h]
mov dword ptr [eax], edi
mov edi, dword ptr [ecx - 014h]
mov dword ptr [eax + 4], edi
mov edi, dword ptr [ecx - 010h]
mov dword ptr [eax + 8], edi
mov edi, dword ptr [ecx - 0Ch]
mov dword ptr [eax + 0Ch], edi
add eax, 018h
dec edx
jne short loc_80e84a
jmp short loc_80e89e
loc_80e878:
add eax, 8
add ecx, 8
loc_80e87e:
mov edi, dword ptr [ecx - 8]
add ecx, 024h
mov dword ptr [eax - 8], edi
mov edi, dword ptr [ecx - 028h]
mov dword ptr [eax - 4], edi
mov edi, dword ptr [ecx - 024h]
mov dword ptr [eax], edi
mov edi, dword ptr [ecx - 014h]
mov dword ptr [eax + 4], edi
add eax, 010h
dec edx
jne short loc_80e87e
loc_80e89e:
mov edx, dword ptr ds:[unk_c9ab38]
push edx
call near ptr _RwD3D9DynamicVertexBufferUnlock
mov eax, dword ptr ds:[unk_c9ab38]
push ebx
push 0
push eax
push 0
call near ptr _RwD3D9SetStreamSource
add esp, 014h
call near ptr __rwD3D9RenderStateFlushCache
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr ds:[unk_c9ab34]
push esi
push edx
mov ecx, dword ptr [eax]
push ebp
push eax
call dword ptr [ecx + 0144h]
test eax, eax
jge short loc_80e937
loc_80e8dd:
mov eax, dword ptr ds:[unk_c9ab44]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
cmp ecx, eax
je short loc_80e90b
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
push eax
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 015Ch]
loc_80e90b:
push 0
push 0
push 0
push 0
call near ptr _RwD3D9SetStreamSource
add esp, 010h
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr ds:[__RwD3DDevice]
push 024h
push edx
mov ecx, dword ptr [eax]
push esi
push ebp
push eax
call dword ptr [ecx + 014Ch]
loc_80e937:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 01Ch
ret
loc_80e944:
dd offset loc_80e425
dd offset loc_80e42f
dd offset loc_80e438
dd offset loc_80e449
dd offset loc_80e449
loc_80e958:
dd offset loc_80e7d8
dd offset loc_80e7e2
dd offset loc_80e7eb
dd offset loc_80e7fc
dd offset loc_80e7fc
nop
nop
nop
nop
.text ends
end
