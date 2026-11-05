.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetRenderState:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern __RwD3DDevice:byte
extern __rpD3D9GetNumConstantsUsed:near
extern __rpD3D9SkinVertexShaderMatrixUpdate:near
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
extern fOne:byte
extern unk_c970a0:byte
extern unk_c970e0:byte
extern unk_c978ac:byte
extern unk_c978e8:byte
extern unk_c978ec:byte
public __rpD3D9SkinVertexShaderAtomicRender
public loc_7c8126
public loc_7c8129
public loc_7c8156
public loc_7c8194
public loc_7c81c2
public loc_7c81df
public loc_7c81e1
public loc_7c8221
public loc_7c823a
public loc_7c8255
public loc_7c826a
public loc_7c8278
public loc_7c8297
public loc_7c82bc
public loc_7c82d8
public loc_7c8310
public loc_7c832a
public loc_7c8342
public loc_7c8364
public loc_7c83b3
public loc_7c83cc
public loc_7c8418
public loc_7c8464
public loc_7c846d
public loc_7c8482
public loc_7c84c4
public loc_7c84e0
public loc_7c84f2
public loc_7c84fb
public loc_7c8510
public loc_7c854c
public loc_7c8550
public loc_7c8554
public loc_7c8558
public loc_7c858f
.text segment byte public use32 'CODE'
__rpD3D9SkinVertexShaderAtomicRender:
sub esp, 03Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 050h]
lea eax, [esp + 010h]
push edi
mov edi, dword ptr [esp + 050h]
push eax
push 1
push esi
mov dword ptr [esp + 024h], 03F800000h
mov dword ptr [esp + 030h], 03F800000h
mov byte ptr [esp + 01Eh], 0FFh
mov byte ptr [esp + 01Dh], 0FFh
mov byte ptr [esp + 01Fh], 0FFh
call dword ptr [edi]
mov ebx, dword ptr [esp + 068h]
mov al, byte ptr [esp + 022h]
push 1
push 088h
mov cl, byte ptr [ebx + 010h]
add cl, cl
xor cl, al
and cl, 0Eh
xor al, cl
mov byte ptr [esp + 02Ah], al
call near ptr _RwD3D9SetRenderState
mov edx, dword ptr [esi + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
push eax
call near ptr __rwD3D9VSSetActiveWorldMatrix
push offset unk_c970a0
call near ptr __rwD3D9VSGetComposedTransformMatrix
lea eax, [esp + 034h]
push eax
push offset unk_c970e0
push 1
push esi
call dword ptr [edi + 4]
mov ecx, dword ptr ds:[__RwD3DDevice]
sub eax, offset unk_c970a0
add esp, 030h
mov edx, dword ptr [ecx]
shr eax, 4
push eax
push offset unk_c970a0
push 0
push ecx
call dword ptr [edx + 0178h]
mov eax, dword ptr ds:[unk_c978ac]
push ebx
push esi
push eax
call near ptr __rpD3D9SkinVertexShaderMatrixUpdate
mov eax, dword ptr [esp + 064h]
add esp, 0Ch
cmp dword ptr [eax + 018h], 1
je short loc_7c8126
mov eax, dword ptr [esi + 014h]
jmp short loc_7c8129
loc_7c8126:
mov eax, dword ptr [eax + 058h]
loc_7c8129:
lea ebp, [eax + 018h]
mov dword ptr [esp + 01Ch], ebp
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_7c8156
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
je short loc_7c8156
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 01A0h]
loc_7c8156:
mov eax, dword ptr [ebp + 030h]
lea ecx, [ebp + 010h]
push eax
push ecx
call near ptr __rwD3D9SetStreams
mov eax, dword ptr [ebp + 034h]
mov ecx, dword ptr ds:[__rwD3D9LastVertexDeclarationUsed]
add esp, 8
cmp ecx, eax
je short loc_7c8194
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], eax
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastFVFUsed], 0FFFFFFFFh
mov ecx, dword ptr [ebp + 034h]
mov edx, dword ptr [eax]
push ecx
push eax
call dword ptr [edx + 015Ch]
loc_7c8194:
mov eax, dword ptr [ebx + 038h]
mov edx, dword ptr [ebx + 034h]
mov ecx, dword ptr [ebp + 048h]
lea edi, [ebp + 040h]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [ebp + 4]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [ecx + 4]
test eax, eax
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 028h], edx
je near ptr loc_7c858f
mov dword ptr [esp + 038h], eax
loc_7c81c2:
mov esi, dword ptr [edi + 8]
mov cl, byte ptr [esi + 7]
lea eax, [esi + 4]
cmp cl, 0FFh
mov dword ptr [esp + 058h], eax
jne short loc_7c81df
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jne short loc_7c81df
push 0
jmp short loc_7c81e1
loc_7c81df:
push 1
loc_7c81e1:
call near ptr __rwD3D9RenderStateVertexAlphaEnable
mov edx, dword ptr [esp + 054h]
add esp, 4
lea eax, [esp + 044h]
lea ecx, [esp + 014h]
push eax
push ecx
push esi
call dword ptr [edx + 8]
mov dword ptr [edi + 010h], eax
lea eax, [esp + 020h]
push eax
call near ptr __rpD3D9GetNumConstantsUsed
mov ecx, dword ptr [ebx + 01Ch]
add esp, 010h
lea ecx, [ecx + ecx*2]
add eax, ecx
mov ecx, dword ptr ds:[unk_c978ec]
cmp eax, ecx
jbe near ptr loc_7c82bc
loc_7c8221:
mov al, byte ptr [esp + 015h]
test al, 0Fh
je short loc_7c823a
mov dl, al
dec dl
xor dl, al
and dl, 0Fh
xor al, dl
mov byte ptr [esp + 015h], al
jmp short loc_7c8278
loc_7c823a:
mov al, byte ptr [esp + 014h]
test al, 0F0h
je short loc_7c8255
mov cl, al
and cl, 0F0h
not al
dec cl
and al, 0Fh
xor cl, al
mov byte ptr [esp + 014h], cl
jmp short loc_7c8278
loc_7c8255:
test al, 0Fh
je short loc_7c826a
mov dl, al
dec dl
xor dl, al
and dl, 0Fh
xor al, dl
mov byte ptr [esp + 014h], al
jmp short loc_7c8278
loc_7c826a:
mov al, byte ptr [esp + 017h]
test al, 3
je short loc_7c8297
and al, 0FCh
mov byte ptr [esp + 017h], al
loc_7c8278:
lea eax, [esp + 014h]
push eax
call near ptr __rpD3D9GetNumConstantsUsed
mov ecx, dword ptr [ebx + 01Ch]
add esp, 4
lea ecx, [ecx + ecx*2]
add eax, ecx
mov ecx, dword ptr ds:[unk_c978ec]
cmp eax, ecx
ja short loc_7c8221
loc_7c8297:
mov ecx, dword ptr [esp + 050h]
lea edx, [esp + 044h]
lea eax, [esp + 014h]
push edx
push eax
push esi
call dword ptr [ecx + 8]
fld dword ptr ds:[fOne]
mov dword ptr [edi + 010h], eax
add esp, 0Ch
fsub dword ptr [esi + 0Ch]
fstp dword ptr [esp + 018h]
loc_7c82bc:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 044h
jp short loc_7c82d8
fld dword ptr [esp + 024h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 044h
jnp short loc_7c8310
loc_7c82d8:
fld dword ptr [esi + 014h]
fdiv dword ptr [esp + 024h]
sub esp, 8
lea edx, [esp + 01Ch]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 0Ch]
fdiv dword ptr [esp + 020h]
fstp dword ptr [esp]
push edx
push offset unk_c970e0
call near ptr __rpD3D9VertexShaderUpdateLightsColors
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 014h]
add esp, 010h
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 024h], ecx
loc_7c8310:
mov al, byte ptr [esp + 044h]
mov cl, byte ptr [esp + 012h]
db 03Ah,0C8h ; cmp cl, al
mov ecx, dword ptr [esp + 058h]
jne short loc_7c832a
mov edx, dword ptr [esp + 028h]
mov esi, dword ptr [ecx]
cmp edx, esi
je short loc_7c8342
loc_7c832a:
lea edx, [esp + 044h]
mov byte ptr [esp + 012h], al
mov eax, dword ptr [ecx]
push edx
push ecx
mov dword ptr [esp + 030h], eax
call near ptr __rpD3D9VertexShaderUpdateMaterialColor
add esp, 8
loc_7c8342:
mov al, byte ptr [esp + 045h]
mov cl, byte ptr [esp + 013h]
db 03Ah,0C8h ; cmp cl, al
je short loc_7c8364
mov byte ptr [esp + 013h], al
lea eax, [esp + 044h]
lea ecx, [esp + 014h]
push eax
push ecx
call near ptr __rpD3D9VertexShaderUpdateFogData
add esp, 8
loc_7c8364:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
je near ptr loc_7c8418
mov eax, dword ptr ds:[unk_c978ac]
xor ecx, ecx
mov cl, byte ptr [edx]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 048h]
mov esi, ecx
xor ecx, ecx
mov byte ptr [esp + 011h], al
mov cl, byte ptr [edx + 1]
add edx, 2
test ecx, ecx
mov dword ptr [esp + 02Ch], edx
jbe near ptr loc_7c8558
mov edx, dword ptr [esp + 03Ch]
and eax, 0FFh
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 034h], ecx
lea eax, [edx + esi*2]
mov dword ptr [esp + 030h], eax
loc_7c83b3:
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax]
mov dl, byte ptr [eax + 1]
mov eax, dword ptr [esp + 040h]
mov edi, ecx
mov ebp, edx
lea esi, [edi + edi*2]
shl esi, 4
add esi, eax
loc_7c83cc:
mov eax, dword ptr [ebx + 030h]
xor ebx, ebx
mov ecx, dword ptr ds:[__RwD3DDevice]
push 3
mov bl, byte ptr [eax + edi*1]
push esi
mov edx, dword ptr [ecx]
mov eax, ebx
mov ebx, dword ptr [esp + 060h]
lea ebx, [ebx + eax*2]
add eax, ebx
push eax
push ecx
call dword ptr [edx + 0178h]
mov ebx, dword ptr [esp + 05Ch]
inc edi
add esi, 030h
dec ebp
jne short loc_7c83cc
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
add eax, 2
dec ecx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 034h], ecx
jne short loc_7c83b3
jmp near ptr loc_7c8550
loc_7c8418:
mov eax, dword ptr [esp + 048h]
mov cl, byte ptr [esp + 011h]
db 03Ah,0C8h ; cmp cl, al
je near ptr loc_7c8558
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr ds:[unk_c978e8]
mov esi, dword ptr ds:[unk_c978ac]
mov byte ptr [esp + 011h], al
mov ecx, dword ptr [ecx + 4]
mov dword ptr [esp + 034h], esi
cmp ecx, edx
mov edx, dword ptr [ebx + 4]
ja near ptr loc_7c84e0
cmp edx, ecx
mov dword ptr [esp + 040h], edx
jae short loc_7c84c4
mov edi, dword ptr [ebx + 8]
xor esi, esi
and eax, 0FFh
mov dword ptr [esp + 058h], eax
loc_7c8464:
lea eax, [edx - 1]
mov ecx, esi
cmp esi, eax
jae short loc_7c8482
loc_7c846d:
xor edx, edx
xor ebx, ebx
mov dl, byte ptr [edi + esi*1]
mov bl, byte ptr [edi + esi*1 + 1]
inc edx
cmp edx, ebx
jne short loc_7c8482
inc esi
cmp esi, eax
jb short loc_7c846d
loc_7c8482:
inc esi
xor eax, eax
mov al, byte ptr [ecx + edi*1]
lea ecx, [ecx + ecx*2]
lea ebp, [esi + esi*2]
mov edx, dword ptr ds:[__RwD3DDevice]
sub ebp, ecx
lea ecx, [eax + eax*2]
push ebp
mov ebp, dword ptr [esp + 038h]
shl ecx, 4
add ecx, ebp
mov ebx, dword ptr [edx]
push ecx
mov ecx, dword ptr [esp + 060h]
lea ecx, [ecx + eax*2]
add eax, ecx
push eax
push edx
call dword ptr [ebx + 0178h]
mov edx, dword ptr [esp + 040h]
cmp esi, edx
jb short loc_7c8464
jmp near ptr loc_7c854c
loc_7c84c4:
mov edx, dword ptr ds:[__RwD3DDevice]
lea ecx, [ecx + ecx*2]
push ecx
and eax, 0FFh
mov ebp, dword ptr [edx]
push esi
push eax
push edx
call dword ptr [ebp + 0178h]
jmp short loc_7c8554
loc_7c84e0:
mov ebp, dword ptr [ebx + 8]
xor esi, esi
and eax, 0FFh
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 058h], eax
loc_7c84f2:
lea eax, [edx - 1]
mov ecx, esi
cmp esi, eax
jae short loc_7c8510
loc_7c84fb:
xor edx, edx
xor ebx, ebx
mov dl, byte ptr [esi + ebp*1]
mov bl, byte ptr [esi + ebp*1 + 1]
inc edx
cmp edx, ebx
jne short loc_7c8510
inc esi
cmp esi, eax
jb short loc_7c84fb
loc_7c8510:
inc esi
lea eax, [ecx + ecx*2]
mov edi, dword ptr ds:[__RwD3DDevice]
lea ebx, [esi + esi*2]
sub ebx, eax
mov edx, dword ptr [edi]
push ebx
xor ebx, ebx
mov bl, byte ptr [ecx + ebp*1]
mov ecx, ebx
mov ebx, dword ptr [esp + 038h]
lea ecx, [ecx + ecx*2]
shl ecx, 4
add ecx, ebx
push ecx
mov ecx, dword ptr [esp + 060h]
add eax, ecx
push eax
push edi
call dword ptr [edx + 0178h]
mov edx, dword ptr [esp + 040h]
cmp esi, edx
jb short loc_7c84f2
loc_7c854c:
mov ebx, dword ptr [esp + 05Ch]
loc_7c8550:
mov edi, dword ptr [esp + 020h]
loc_7c8554:
mov ebp, dword ptr [esp + 01Ch]
loc_7c8558:
mov ecx, dword ptr [esp + 050h]
lea edx, [esp + 044h]
lea eax, [esp + 014h]
push edx
push eax
push edi
push ebp
call dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edi + 010h], 0
add esp, 010h
add edi, 024h
dec eax
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 038h], eax
jne near ptr loc_7c81c2
mov esi, dword ptr [esp + 054h]
loc_7c858f:
mov eax, dword ptr [esp + 050h]
lea edx, [esp + 014h]
push edx
push 1
push esi
call dword ptr [eax + 010h]
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
