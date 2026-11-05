.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern __RwD3DDevice:byte
extern __rpD3D9GetNumConstantsUsed:near
extern __rpD3D9VertexShaderUpdateFogData:near
extern __rpD3D9VertexShaderUpdateLightsColors:near
extern __rpD3D9VertexShaderUpdateMaterialColor:near
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9RenderStateVertexAlphaEnable:near
extern __rwD3D9SetStreams:near
extern __rwD3D9VSGetComposedTransformMatrix:near
extern __rwD3D9VSSetActiveWorldMatrix:near
extern __rxD3D9Instance:near
extern unk_c94c04:byte
extern unk_c9b0c0:byte
extern unk_c9b100:byte
extern unk_c9bc58:byte
public __rxD3D9VertexShaderWorldSectorAllInOneNode
public loc_75ea9a
public loc_75eac3
public loc_75eb22
public loc_75eb26
public loc_75eb8c
public loc_75eba5
public loc_75ebc0
public loc_75ebd5
public loc_75ebe3
public loc_75ebfd
public loc_75ec45
public loc_75ec83
public loc_75ec9f
public loc_75ecb7
public loc_75ecb9
public loc_75ecef
public loc_75ed27
public loc_75ed3e
public loc_75ed57
public loc_75ed79
public loc_75edac
public loc_75edc1
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderWorldSectorAllInOneNode:
sub esp, 020h
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
mov ebp, dword ptr [ecx]
mov ebx, dword ptr [eax + 014h]
push esi
push edi
cmp word ptr [ebp + 082h], 0
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 03F800000h
mov byte ptr [esp + 012h], 0FFh
mov byte ptr [esp + 013h], 0FFh
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 024h], ebp
jbe near ptr loc_75edc1
mov eax, dword ptr [ebp + 078h]
mov dword ptr [esp + 020h], eax
cmp word ptr [eax + 4], 0
jbe near ptr loc_75edc1
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ebp + 034h]
lea edi, [ebp + 034h]
mov ecx, dword ptr [edx + 4]
mov ecx, dword ptr [ecx + 8]
test ecx, 01000000h
mov dword ptr [esp + 038h], ecx
jne near ptr loc_75eb26
test esi, esi
je short loc_75ea9a
xor edx, edx
mov dx, word ptr [eax + 6]
mov eax, dword ptr [esi + 018h]
cmp eax, edx
je short loc_75eac3
push esi
call near ptr _RwResourcesFreeResEntry
mov ecx, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 024h]
add esp, 4
loc_75ea9a:
shr ecx, 019h
and ecx, 1
push ecx
mov ecx, dword ptr [ebx]
push ecx
push eax
push edi
push 0FFh
push ebp
push ebp
call near ptr __rxD3D9Instance
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_75eb22
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_75eac3:
mov eax, dword ptr [esi]
test eax, eax
je short loc_75eb26
mov edx, dword ptr [esi + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov dword ptr [eax + 4], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + edx*1 + 024h]
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov eax, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [eax + edx*1 + 024h]
mov dword ptr [esi + 4], eax
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [edx + eax*1 + 024h]
mov eax, dword ptr [edx]
mov dword ptr [eax + 4], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr [eax + edx*1 + 024h]
mov dword ptr [edx], esi
jmp short loc_75eb26
loc_75eb22:
mov ecx, dword ptr [esp + 038h]
loc_75eb26:
test ecx, 02000000h
jne near ptr loc_75edc1
lea edx, [esp + 034h]
push edx
push 0FFh
push ebp
call dword ptr [ebx + 4]
push 1
push 088h
call near ptr _RwD3D9SetRenderState
push 0
call near ptr __rwD3D9VSSetActiveWorldMatrix
push offset unk_c9b0c0
call near ptr __rwD3D9VSGetComposedTransformMatrix
lea eax, [esp + 050h]
push eax
push offset unk_c9b100
push 0FFh
push ebp
call dword ptr [ebx + 8]
lea ecx, [esp + 060h]
mov edi, eax
push ecx
call near ptr __rpD3D9GetNumConstantsUsed
mov edx, dword ptr ds:[unk_c94c04]
add esp, 030h
add edx, -0Ah
cmp eax, edx
jbe short loc_75ebfd
loc_75eb8c:
mov al, byte ptr [esp + 035h]
test al, 0Fh
je short loc_75eba5
mov cl, al
dec cl
xor cl, al
and cl, 0Fh
xor al, cl
mov byte ptr [esp + 035h], al
jmp short loc_75ebe3
loc_75eba5:
mov al, byte ptr [esp + 034h]
test al, 0F0h
je short loc_75ebc0
mov dl, al
and dl, 0F0h
not al
dec dl
and al, 0Fh
xor dl, al
mov byte ptr [esp + 034h], dl
jmp short loc_75ebe3
loc_75ebc0:
test al, 0Fh
je short loc_75ebd5
mov cl, al
dec cl
xor cl, al
and cl, 0Fh
xor al, cl
mov byte ptr [esp + 034h], al
jmp short loc_75ebe3
loc_75ebd5:
mov al, byte ptr [esp + 037h]
test al, 3
je short loc_75ebfd
and al, 0FCh
mov byte ptr [esp + 037h], al
loc_75ebe3:
lea edx, [esp + 034h]
push edx
call near ptr __rpD3D9GetNumConstantsUsed
mov ecx, dword ptr ds:[unk_c94c04]
add esp, 4
add ecx, -0Ah
cmp eax, ecx
ja short loc_75eb8c
loc_75ebfd:
mov eax, dword ptr ds:[__RwD3DDevice]
sub edi, offset unk_c9b0c0
sar edi, 4
mov edx, dword ptr [eax]
push edi
push offset unk_c9b0c0
push 0
push eax
call dword ptr [edx + 0178h]
mov eax, dword ptr [esi + 020h]
lea ebx, [esi + 018h]
test eax, eax
je short loc_75ec45
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
je short loc_75ec45
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A0h]
loc_75ec45:
mov eax, dword ptr [ebx + 030h]
lea ecx, [ebx + 010h]
push eax
push ecx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [ebx + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_75ec83
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov ecx, dword ptr [ebx + 034h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 015Ch]
loc_75ec83:
mov edx, dword ptr [ebx + 048h]
lea edi, [ebx + 040h]
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [ebx + 4]
test eax, eax
je near ptr loc_75edac
mov dword ptr [esp + 020h], eax
loc_75ec9f:
mov esi, dword ptr [edi + 8]
mov al, byte ptr [esi + 7]
lea ebp, [esi + 4]
cmp al, 0FFh
jne short loc_75ecb7
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_75ecb7
push 0
jmp short loc_75ecb9
loc_75ecb7:
push 1
loc_75ecb9:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 020h]
add esp, 4
lea ecx, [esp + 028h]
lea edx, [esp + 034h]
push ecx
push edx
push esi
call dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [edi + 010h], eax
mov eax, dword ptr [esi + 0Ch]
add esp, 0Ch
cmp ecx, eax
jne short loc_75ecef
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 014h]
cmp edx, eax
je short loc_75ed27
loc_75ecef:
fld dword ptr [esi + 014h]
fdiv dword ptr [esp + 018h]
sub esp, 8
lea eax, [esp + 03Ch]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 0Ch]
fdiv dword ptr [esp + 01Ch]
fstp dword ptr [esp]
push eax
push offset unk_c9b100
call near ptr __rpD3D9VertexShaderUpdateLightsColors
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
add esp, 010h
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
loc_75ed27:
mov al, byte ptr [esp + 028h]
mov cl, byte ptr [esp + 012h]
db 03Ah,0C8h ; cmp cl, al
jne short loc_75ed3e
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [ebp]
cmp ecx, edx
je short loc_75ed57
loc_75ed3e:
mov edx, dword ptr [ebp]
mov byte ptr [esp + 012h], al
lea eax, [esp + 028h]
mov dword ptr [esp + 038h], edx
push eax
push ebp
call near ptr __rpD3D9VertexShaderUpdateMaterialColor
add esp, 8
loc_75ed57:
mov al, byte ptr [esp + 029h]
mov cl, byte ptr [esp + 013h]
db 03Ah,0C8h ; cmp cl, al
je short loc_75ed79
lea ecx, [esp + 028h]
lea edx, [esp + 034h]
push ecx
push edx
mov byte ptr [esp + 01Bh], al
call near ptr __rpD3D9VertexShaderUpdateFogData
add esp, 8
loc_75ed79:
mov edx, dword ptr [esp + 01Ch]
lea eax, [esp + 028h]
lea ecx, [esp + 034h]
push eax
push ecx
push edi
push ebx
call dword ptr [edx + 010h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edi + 010h], 0
add esp, 010h
add edi, 024h
dec eax
mov dword ptr [esp + 020h], eax
jne near ptr loc_75ec9f
mov ebp, dword ptr [esp + 024h]
loc_75edac:
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esp + 034h]
push eax
push 0FFh
push ebp
call dword ptr [ecx + 014h]
add esp, 0Ch
loc_75edc1:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 020h
ret
db 090h,090h
.text ends
end
