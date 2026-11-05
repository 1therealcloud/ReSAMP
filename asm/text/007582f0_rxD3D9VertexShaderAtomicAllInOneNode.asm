.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __RwD3DDevice:byte
extern __rpD3D9GetNumConstantsUsed:near
extern __rpD3D9VertexShaderUpdateFogData:near
extern __rpD3D9VertexShaderUpdateLightsColors:near
extern __rpD3D9VertexShaderUpdateMaterialColor:near
extern __rpD3D9VertexShaderUpdateMorphingCoef:near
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
public __rxD3D9VertexShaderAtomicAllInOneNode
public loc_758352
public loc_758355
public loc_75836f
public loc_75838e
public loc_758391
public loc_7583ab
public loc_7583c4
public loc_7583d2
public loc_7583e6
public loc_75840d
public loc_75841b
public loc_758482
public loc_7584b0
public loc_7584b5
public loc_7584e3
public loc_7584eb
public loc_7584ee
public loc_758560
public loc_758579
public loc_758594
public loc_7585a9
public loc_7585b7
public loc_7585d1
public loc_758619
public loc_758657
public loc_758673
public loc_75868b
public loc_75868d
public loc_7586c3
public loc_7586fb
public loc_758712
public loc_75872b
public loc_75874d
public loc_758778
public loc_7587a7
public loc_7587bd
.text segment byte public use32 'CODE'
__rxD3D9VertexShaderAtomicAllInOneNode:
sub esp, 020h
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
mov ecx, dword ptr [eax + 014h]
push esi
push edi
mov edi, dword ptr [edx]
mov dword ptr [esp + 018h], 03F800000h
mov dword ptr [esp + 01Ch], 03F800000h
mov esi, dword ptr [edi + 018h]
mov byte ptr [esp + 011h], 0FFh
mov byte ptr [esp + 013h], 0FFh
mov byte ptr [esp + 012h], 0FFh
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 014h], ecx
test eax, eax
mov dword ptr [esp + 038h], edi
jle near ptr loc_7587bd
mov ebx, dword ptr [esi + 054h]
cmp word ptr [ebx + 4], 0
jbe near ptr loc_7587bd
cmp dword ptr [esi + 018h], 1
je short loc_758352
mov eax, dword ptr [edi + 014h]
jmp short loc_758355
loc_758352:
mov eax, dword ptr [esi + 058h]
loc_758355:
test eax, eax
je short loc_75836f
mov edx, dword ptr [eax + 018h]
xor ecx, ecx
mov cx, word ptr [ebx + 6]
cmp edx, ecx
je short loc_75836f
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_75836f:
mov eax, dword ptr [esi + 8]
test eax, 01000000h
mov dword ptr [esp + 020h], eax
jne near ptr loc_7584eb
mov edx, dword ptr [esi + 018h]
cmp edx, 1
je short loc_75838e
mov ebp, dword ptr [edi + 014h]
jmp short loc_758391
loc_75838e:
mov ebp, dword ptr [esi + 058h]
loc_758391:
test ebp, ebp
je short loc_7583ab
lea ecx, [ebp + 018h]
xor eax, eax
mov ax, word ptr [ebx + 6]
cmp dword ptr [ecx], eax
je short loc_7583c4
push ebp
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_7583ab:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 054h]
cmp eax, 1
je near ptr loc_7584b0
mov eax, edi
lea ecx, [edi + 014h]
jmp near ptr loc_7584b5
loc_7583c4:
mov ax, word ptr [esi + 0Ch]
test ax, ax
jne short loc_7583d2
cmp edx, 1
je short loc_75841b
loc_7583d2:
cmp edx, 1
je near ptr loc_758482
test byte ptr [edi + 04Ch], 1
jne short loc_7583e6
test ax, ax
je short loc_75840d
loc_7583e6:
mov edx, dword ptr [esp + 014h]
push 1
push ecx
mov ecx, dword ptr [esp + 040h]
mov edi, eax
or al, 6
push ecx
and edi, 0FFFFh
mov word ptr [esi + 0Ch], ax
call dword ptr [edx]
mov word ptr [esi + 0Ch], di
mov edi, dword ptr [esp + 044h]
add esp, 0Ch
loc_75840d:
mov eax, dword ptr [edi + 04Ch]
and al, 0FEh
mov dword ptr [edi + 04Ch], eax
mov word ptr [esi + 0Ch], 0
loc_75841b:
mov eax, dword ptr [ebp]
test eax, eax
je near ptr loc_7584ee
mov ecx, dword ptr [ebp + 4]
mov dword ptr [ecx], eax
mov edx, dword ptr [ebp]
mov eax, dword ptr [ebp + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 024h]
mov ecx, dword ptr [eax]
mov dword ptr [ebp], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov dword ptr [ebp + 4], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov edx, dword ptr [ecx]
mov dword ptr [edx + 4], ebp
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr [ecx + eax*1 + 024h]
mov dword ptr [edx], ebp
jmp short loc_7584ee
loc_758482:
mov eax, dword ptr [esp + 014h]
mov eax, dword ptr [eax]
test eax, eax
je short loc_75840d
push 1
push ecx
push edi
call eax
add esp, 0Ch
test eax, eax
jne near ptr loc_75840d
push ebp
call near ptr _RwResourcesFreeResEntry
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7584b0:
mov eax, esi
lea ecx, [esi + 058h]
loc_7584b5:
mov ebx, dword ptr [esp + 020h]
shr ebx, 019h
and ebx, 1
push ebx
mov ebx, dword ptr [esp + 018h]
mov ebx, dword ptr [ebx]
push ebx
push edx
push ecx
push 1
push eax
push edi
call near ptr __rxD3D9Instance
mov ebp, eax
add esp, 01Ch
test ebp, ebp
jne short loc_7584e3
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7584e3:
mov word ptr [esi + 0Ch], 0
jmp short loc_7584ee
loc_7584eb:
mov ebp, dword ptr [esi + 058h]
loc_7584ee:
test dword ptr [esp + 020h], 02000000h
jne near ptr loc_7587bd
mov ecx, dword ptr [esp + 014h]
lea eax, [esp + 034h]
push eax
push 1
push edi
call dword ptr [ecx + 4]
push 1
push 088h
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr [edi + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
call near ptr __rwD3D9VSSetActiveWorldMatrix
push offset unk_c9b0c0
call near ptr __rwD3D9VSGetComposedTransformMatrix
mov ecx, dword ptr [esp + 034h]
lea eax, [esp + 054h]
push eax
push offset unk_c9b100
push 1
push edi
call dword ptr [ecx + 8]
lea edx, [esp + 064h]
mov esi, eax
push edx
call near ptr __rpD3D9GetNumConstantsUsed
mov ecx, dword ptr ds:[unk_c94c04]
add esp, 034h
add ecx, -0Ah
cmp eax, ecx
jbe short loc_7585d1
loc_758560:
mov al, byte ptr [esp + 035h]
test al, 0Fh
je short loc_758579
mov dl, al
dec dl
xor dl, al
and dl, 0Fh
xor al, dl
mov byte ptr [esp + 035h], al
jmp short loc_7585b7
loc_758579:
mov al, byte ptr [esp + 034h]
test al, 0F0h
je short loc_758594
mov cl, al
and cl, 0F0h
not al
dec cl
and al, 0Fh
xor cl, al
mov byte ptr [esp + 034h], cl
jmp short loc_7585b7
loc_758594:
test al, 0Fh
je short loc_7585a9
mov dl, al
dec dl
xor dl, al
and dl, 0Fh
xor al, dl
mov byte ptr [esp + 034h], al
jmp short loc_7585b7
loc_7585a9:
mov al, byte ptr [esp + 037h]
test al, 3
je short loc_7585d1
and al, 0FCh
mov byte ptr [esp + 037h], al
loc_7585b7:
lea eax, [esp + 034h]
push eax
call near ptr __rpD3D9GetNumConstantsUsed
mov ecx, dword ptr ds:[unk_c94c04]
add esp, 4
add ecx, -0Ah
cmp eax, ecx
ja short loc_758560
loc_7585d1:
mov eax, dword ptr ds:[__RwD3DDevice]
sub esi, offset unk_c9b0c0
sar esi, 4
mov edx, dword ptr [eax]
push esi
push offset unk_c9b0c0
push 0
push eax
call dword ptr [edx + 0178h]
mov eax, dword ptr [ebp + 020h]
lea ebx, [ebp + 018h]
test eax, eax
je short loc_758619
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
je short loc_758619
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A0h]
loc_758619:
mov eax, dword ptr [ebx + 030h]
lea ecx, [ebx + 010h]
push eax
push ecx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [ebx + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_758657
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov ecx, dword ptr [ebx + 034h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 015Ch]
loc_758657:
mov edx, dword ptr [ebx + 048h]
lea edi, [ebx + 040h]
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebx + 4]
test eax, eax
je near ptr loc_7587a7
mov dword ptr [esp + 024h], eax
loc_758673:
mov esi, dword ptr [edi + 8]
mov al, byte ptr [esi + 7]
lea ebp, [esi + 4]
cmp al, 0FFh
jne short loc_75868b
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_75868b
push 0
jmp short loc_75868d
loc_75868b:
push 1
loc_75868d:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov eax, dword ptr [esp + 018h]
add esp, 4
lea ecx, [esp + 028h]
lea edx, [esp + 034h]
push ecx
push edx
push esi
call dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [edi + 010h], eax
mov eax, dword ptr [esi + 0Ch]
add esp, 0Ch
cmp ecx, eax
jne short loc_7586c3
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 014h]
cmp edx, eax
je short loc_7586fb
loc_7586c3:
fld dword ptr [esi + 014h]
fdiv dword ptr [esp + 01Ch]
sub esp, 8
lea eax, [esp + 03Ch]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 0Ch]
fdiv dword ptr [esp + 020h]
fstp dword ptr [esp]
push eax
push offset unk_c9b100
call near ptr __rpD3D9VertexShaderUpdateLightsColors
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
add esp, 010h
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
loc_7586fb:
mov al, byte ptr [esp + 028h]
mov cl, byte ptr [esp + 011h]
db 03Ah,0C8h ; cmp cl, al
jne short loc_758712
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [ebp]
cmp ecx, edx
je short loc_75872b
loc_758712:
mov edx, dword ptr [ebp]
mov byte ptr [esp + 011h], al
lea eax, [esp + 028h]
mov dword ptr [esp + 020h], edx
push eax
push ebp
call near ptr __rpD3D9VertexShaderUpdateMaterialColor
add esp, 8
loc_75872b:
mov al, byte ptr [esp + 029h]
mov cl, byte ptr [esp + 012h]
db 03Ah,0C8h ; cmp cl, al
je short loc_75874d
lea ecx, [esp + 028h]
lea edx, [esp + 034h]
push ecx
push edx
mov byte ptr [esp + 01Ah], al
call near ptr __rpD3D9VertexShaderUpdateFogData
add esp, 8
loc_75874d:
mov al, byte ptr [esp + 02Bh]
mov cl, byte ptr [esp + 013h]
db 03Ah,0C8h ; cmp cl, al
je short loc_758778
mov byte ptr [esp + 013h], al
lea eax, [esp + 028h]
push eax
mov eax, dword ptr [esp + 03Ch]
push ecx
fld dword ptr [eax + 05Ch]
fmul dword ptr [eax + 058h]
fstp dword ptr [esp]
call near ptr __rpD3D9VertexShaderUpdateMorphingCoef
add esp, 8
loc_758778:
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 028h]
lea edx, [esp + 034h]
push ecx
push edx
push edi
push ebx
call dword ptr [eax + 010h]
mov eax, dword ptr [esp + 034h]
mov dword ptr [edi + 010h], 0
add esp, 010h
add edi, 024h
dec eax
mov dword ptr [esp + 024h], eax
jne near ptr loc_758673
loc_7587a7:
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 034h]
push ecx
push 1
push edx
call dword ptr [eax + 014h]
add esp, 0Ch
loc_7587bd:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
