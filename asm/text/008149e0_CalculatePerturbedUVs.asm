.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9GetTransform:near
extern _RwEngineInstance:byte
extern _RwV3dTransformPoint:near
extern _Z10_rwInvSqrtf:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixInvertP11RwMatrixTagPKS_:near
extern _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag:near
extern __rpD3D9VertexDeclarationUnInstV2d:near
extern __rpD3D9VertexDeclarationUnInstV3d:near
extern unk_c9ab74:byte
public _CalculatePerturbedUVs
public loc_814a14
public loc_814a51
public loc_814a66
public loc_814a85
public loc_814ab0
public loc_814b03
public loc_814b0f
public loc_814b25
public loc_814b28
public loc_814b46
public loc_814b95
public loc_814bd0
public loc_814be5
public loc_814bf1
public loc_814c36
public loc_814c3e
public loc_814c42
public loc_814c56
public loc_814c62
public loc_814c9f
public loc_814caa
public loc_814cac
public loc_814cc1
public loc_814cc4
public loc_814d02
public loc_814d16
public loc_814d22
public loc_814d91
public loc_814dbb
public loc_814ddf
public loc_814dfe
public loc_814e1e
public loc_814e48
public loc_814e6a
public loc_814e82
public loc_814ea6
public loc_814ec0
public loc_814fdb
public loc_814fe3
public loc_815005
public loc_81500c
public loc_815055
public loc_8150ea
public loc_815146
public loc_81515f
public loc_815169
public loc_815171
public loc_81517f
public loc_815189
public loc_81518f
public loc_81519b
public loc_8151a1
public loc_815215
public loc_81526d
public loc_8152c9
public loc_815324
public loc_815352
public loc_815374
public loc_81538c
public loc_8155d8
public loc_8155e1
public loc_8155fe
public loc_815605
public loc_81563e
public loc_81565a
public loc_815679
public loc_8156a8
public loc_8156f1
public loc_81570c
public loc_815716
public loc_81571e
public loc_81572c
public loc_815736
public loc_81573c
public loc_8157b2
public loc_815812
public loc_815869
public loc_8158bb
public loc_8158e9
public loc_81590b
public loc_815923
public loc_815b6d
public loc_815b78
public loc_815b95
public loc_815b9c
public loc_815bd7
public loc_815be7
public loc_815c03
.text segment byte public use32 'CODE'
_CalculatePerturbedUVs:
sub esp, 01F0h
mov eax, dword ptr [esp + 01F8h]
mov edx, dword ptr ds:[unk_c9ab74]
push esi
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [edx + ecx*1]
fld dword ptr [eax + 010h]
fmul dword ptr [eax + 0Ch]
mov esi, dword ptr [eax]
test esi, esi
fstp dword ptr [esp + 064h]
jne short loc_814a14
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [eax]
mov esi, dword ptr [ecx + 4]
loc_814a14:
push ebx
push ebp
lea edx, [esp + 01BCh]
push edi
push edx
push 0100h
call near ptr _RwD3D9GetTransform
lea eax, [esp + 01C8h]
lea ecx, [esp + 0188h]
push eax
push ecx
call near ptr _Z14RwMatrixInvertP11RwMatrixTagPKS_
mov eax, dword ptr [esi + 090h]
lea edx, [esi + 090h]
add esp, 010h
cmp eax, edx
je short loc_814a66
loc_814a51:
mov bl, byte ptr [eax - 8]
lea ecx, [eax - 8]
cmp bl, 3
je near ptr loc_814b28
mov eax, dword ptr [eax]
cmp eax, edx
jne short loc_814a51
loc_814a66:
push esi
call near ptr _Z13RwFrameGetLTMP7RwFrame
lea edx, [esp + 0184h]
add eax, 030h
push edx
push eax
lea eax, [esp + 0DCh]
push eax
call near ptr _RwV3dTransformPoint
loc_814a85:
mov ebp, dword ptr [esp + 0214h]
add esp, 010h
lea edx, [esp + 010h]
mov eax, dword ptr [ebp + 034h]
push edx
lea edx, [esp + 0F4h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 010h]
xor edx, edx
mov edi, 0FF6h
mov dword ptr [esp + 010h], edx
loc_814ab0:
lea eax, [edx + 1]
lea esi, [esp + edx*4 + 0DCh]
shl eax, 4
add eax, ebp
mov dword ptr [esi], 0
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_814b03
test word ptr [eax + 0Ch], di
je short loc_814b03
mov edx, dword ptr [eax + 8]
push 0800h
push esi
mov esi, dword ptr [esp + 0210h]
mov ebx, dword ptr [ecx]
mov esi, dword ptr [esi + 018h]
imul esi, edx
push esi
mov esi, dword ptr [esp + 0214h]
mov esi, dword ptr [esi + 4]
imul esi, edx
add esi, dword ptr [eax + 4]
push esi
push ecx
call dword ptr [ebx + 02Ch]
mov edx, dword ptr [esp + 010h]
loc_814b03:
inc edx
cmp edx, 2
mov dword ptr [esp + 010h], edx
jl short loc_814ab0
xor ecx, ecx
loc_814b0f:
mov al, byte ptr [esp + ecx*8 + 0F6h]
test al, al
jne short loc_814b25
mov al, byte ptr [esp + ecx*8 + 0F7h]
test al, al
je short loc_814b95
loc_814b25:
inc ecx
jmp short loc_814b0f
loc_814b28:
test ecx, ecx
je near ptr loc_814a66
mov cl, byte ptr [ecx + 1]
cmp cl, 1
je short loc_814b46
cmp cl, 081h
je short loc_814b46
cmp cl, 082h
jne near ptr loc_814a66
loc_814b46:
push esi
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 020h]
add eax, 020h
lea edx, [esp + 0184h]
fchs
fstp dword ptr [esp + 094h]
fld dword ptr [eax + 4]
fchs
fstp dword ptr [esp + 098h]
fld dword ptr [eax + 8]
lea eax, [esp + 094h]
push edx
lea ecx, [esp + 0D8h]
push eax
fchs
fstp dword ptr [esp + 0A4h]
push ecx
call near ptr _Z20RwV3dTransformVectorP5RwV3dPKS_PK11RwMatrixTag
jmp near ptr loc_814a85
loc_814b95:
xor eax, eax
xor edx, edx
mov ax, word ptr [esp + ecx*8 + 0F0h]
mov dx, word ptr [esp + ecx*8 + 0F2h]
mov bl, 011h
add edx, dword ptr [esp + eax*4 + 0DCh]
mov dword ptr [esp + 060h], edx
xor edx, edx
mov dl, byte ptr [esp + ecx*8 + 0F4h]
shl eax, 4
mov dword ptr [esp + 054h], edx
xor ecx, ecx
mov eax, dword ptr [eax + ebp*1 + 018h]
mov dword ptr [esp + 038h], eax
loc_814bd0:
cmp byte ptr [esp + ecx*8 + 0F6h], 3
jne short loc_814be5
mov al, byte ptr [esp + ecx*8 + 0F7h]
test al, al
je short loc_814bf1
loc_814be5:
cmp byte ptr [esp + ecx*8 + 0F4h], bl
je short loc_814bf1
inc ecx
jmp short loc_814bd0
loc_814bf1:
mov dl, byte ptr [esp + ecx*8 + 0F4h]
db 03Ah,0D3h ; cmp dl, bl
je short loc_814c36
xor eax, eax
xor esi, esi
mov ax, word ptr [esp + ecx*8 + 0F0h]
mov si, word ptr [esp + ecx*8 + 0F2h]
mov ecx, esi
and edx, 0FFh
mov edi, dword ptr [esp + eax*4 + 0DCh]
mov dword ptr [esp + 07Ch], edx
add ecx, edi
shl eax, 4
mov dword ptr [esp + 05Ch], ecx
mov ecx, dword ptr [eax + ebp*1 + 018h]
mov dword ptr [esp + 074h], ecx
jmp short loc_814c3e
loc_814c36:
mov dword ptr [esp + 05Ch], 0
loc_814c3e:
xor ecx, ecx
mov al, 0Ah
loc_814c42:
cmp byte ptr [esp + ecx*8 + 0F6h], al
jne short loc_814c56
mov dl, byte ptr [esp + ecx*8 + 0F7h]
test dl, dl
je short loc_814c62
loc_814c56:
cmp byte ptr [esp + ecx*8 + 0F4h], bl
je short loc_814c62
inc ecx
jmp short loc_814c42
loc_814c62:
cmp byte ptr [esp + ecx*8 + 0F4h], bl
je short loc_814c9f
xor eax, eax
xor edx, edx
mov ax, word ptr [esp + ecx*8 + 0F0h]
mov dx, word ptr [esp + ecx*8 + 0F2h]
mov ecx, edx
add ecx, dword ptr [esp + eax*4 + 0DCh]
shl eax, 4
mov dword ptr [esp + 09Ch], ecx
mov eax, dword ptr [eax + ebp*1 + 018h]
mov dword ptr [esp + 0C4h], eax
jmp short loc_814caa
loc_814c9f:
mov dword ptr [esp + 09Ch], 0
loc_814caa:
xor ecx, ecx
loc_814cac:
cmp byte ptr [esp + ecx*8 + 0F6h], 5
jne short loc_814cc1
mov al, byte ptr [esp + ecx*8 + 0F7h]
test al, al
je short loc_814cc4
loc_814cc1:
inc ecx
jmp short loc_814cac
loc_814cc4:
xor eax, eax
xor edx, edx
mov ax, word ptr [esp + ecx*8 + 0F0h]
mov dx, word ptr [esp + ecx*8 + 0F2h]
add edx, dword ptr [esp + eax*4 + 0DCh]
shl eax, 4
mov dword ptr [esp + 08Ch], edx
xor edx, edx
mov eax, dword ptr [eax + ebp*1 + 018h]
mov dl, byte ptr [esp + ecx*8 + 0F4h]
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 050h], edx
xor ecx, ecx
mov al, 6
loc_814d02:
cmp byte ptr [esp + ecx*8 + 0F6h], al
jne short loc_814d16
mov dl, byte ptr [esp + ecx*8 + 0F7h]
test dl, dl
je short loc_814d22
loc_814d16:
cmp byte ptr [esp + ecx*8 + 0F4h], bl
je short loc_814d22
inc ecx
jmp short loc_814d02
loc_814d22:
mov dl, byte ptr [esp + ecx*8 + 0F4h]
db 03Ah,0D3h ; cmp dl, bl
je near ptr loc_815055
xor eax, eax
xor esi, esi
mov ax, word ptr [esp + ecx*8 + 0F0h]
mov si, word ptr [esp + ecx*8 + 0F2h]
and edx, 0FFh
mov ebx, dword ptr [esp + eax*4 + 0DCh]
mov dword ptr [esp + 078h], edx
add esi, ebx
shl eax, 4
test esi, esi
mov ebx, dword ptr [eax + ebp*1 + 018h]
je near ptr loc_815055
mov ecx, dword ptr [esp + 0208h]
xor eax, eax
mov dword ptr [esp + 010h], eax
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
mov dword ptr [esp + 0A0h], ecx
jle near ptr loc_815bd7
mov edi, dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 08Ch]
loc_814d91:
cmp dword ptr [esp + 054h], 2
jne short loc_814dbb
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 060h]
imul edx, eax
add edx, ecx
mov ecx, dword ptr [edx]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 034h], edx
jmp short loc_814ddf
loc_814dbb:
mov ecx, dword ptr [esp + 038h]
lea edx, [esp + 02Ch]
imul ecx, eax
mov eax, dword ptr [esp + 060h]
add ecx, eax
mov eax, dword ptr [esp + 054h]
push ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
loc_814ddf:
cmp dword ptr [esp + 050h], 1
jne short loc_814dfe
mov ecx, dword ptr [esp + 058h]
imul ecx, eax
mov edx, dword ptr [ecx + ebp*1]
mov dword ptr [esp + 03Ch], edx
mov ecx, dword ptr [ecx + ebp*1 + 4]
mov dword ptr [esp + 040h], ecx
jmp short loc_814e1e
loc_814dfe:
mov edx, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 050h]
imul edx, eax
add edx, ebp
lea eax, [esp + 03Ch]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
loc_814e1e:
test edi, edi
je short loc_814e6a
cmp dword ptr [esp + 07Ch], 2
jne short loc_814e48
mov edx, dword ptr [esp + 074h]
imul edx, eax
add edx, edi
mov ecx, dword ptr [edx]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], edx
jmp short loc_814e82
loc_814e48:
mov ecx, dword ptr [esp + 074h]
lea edx, [esp + 014h]
imul ecx, eax
mov eax, dword ptr [esp + 07Ch]
add ecx, edi
push ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
jmp short loc_814e82
loc_814e6a:
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
loc_814e82:
cmp dword ptr [esp + 078h], 2
jne short loc_814ea6
mov ecx, ebx
imul ecx, eax
add ecx, esi
mov edx, dword ptr [ecx]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 024h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], ecx
jmp short loc_814ec0
loc_814ea6:
mov edx, ebx
mov ecx, dword ptr [esp + 078h]
imul edx, eax
add edx, esi
lea eax, [esp + 020h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
add esp, 0Ch
loc_814ec0:
fld dword ptr [esp + 0D0h]
fsub dword ptr [esp + 02Ch]
push ecx
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 0D8h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 0DCh]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 04Ch]
fxch st(2)
fmul dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 020h]
add esp, 4
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
fsubp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fstp dword ptr [esp + 0ECh]
fld dword ptr [esp + 024h]
fmul st(0), st(5)
fld dword ptr [esp + 020h]
fmul st(0), st(5)
faddp st(1), st(0)
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 020Ch]
test edi, edi
fld dword ptr [esp + 028h]
fmul st(0), st(4)
lea edx, [eax + eax*4]
faddp st(1), st(0)
lea eax, [eax + edx*2]
mov edx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 068h]
lea eax, [ecx + eax*4]
fmul st(0), st(4)
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esp + 034h]
fxch st(1)
fmul st(0), st(3)
mov dword ptr [eax + 8], edx
faddp st(1), st(0)
fld dword ptr [esp + 0ECh]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 06Ch]
fstp st(0)
fstp st(1)
fstp st(0)
je short loc_814fdb
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 0Ch], ecx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [esp + 01Ch]
jmp short loc_814fe3
loc_814fdb:
xor ecx, ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
loc_814fe3:
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [esp + 09Ch]
test ecx, ecx
je short loc_815005
mov edx, dword ptr [esp + 0C4h]
imul edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + ecx*1]
mov dword ptr [eax + 018h], ecx
jmp short loc_81500c
loc_815005:
mov dword ptr [eax + 018h], 0FFFFFFFFh
loc_81500c:
fld dword ptr [esp + 068h]
mov edx, dword ptr [esp + 03Ch]
fmul dword ptr [esp + 070h]
mov dword ptr [eax + 01Ch], edx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 020h], ecx
mov ecx, dword ptr [esp + 0A0h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [eax + 024h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 070h]
fadd dword ptr [esp + 040h]
fstp dword ptr [eax + 028h]
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_814d91
jmp near ptr loc_815bd7
loc_815055:
mov eax, dword ptr [ebp + 8]
test eax, eax
je near ptr loc_815679
mov esi, dword ptr [esp + 0208h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030120h
mov edx, dword ptr [esi + 018h]
push edx
call dword ptr [eax + 0134h]
mov ecx, dword ptr [esi + 018h]
mov ebx, eax
mov edx, ecx
xor eax, eax
mov edi, ebx
add esp, 8
shr ecx, 2
rep stosd
mov ecx, edx
lea edx, [esp + 0A0h]
and ecx, 3
push 0800h
rep stosb
mov esi, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
push edx
mov dword ptr [esp + 080h], ebx
lea edx, [esi + esi*1]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 0214h]
mov dword ptr [esp + 074h], esi
mov edx, dword ptr [edx + 01Ch]
add edx, edx
push edx
push eax
call dword ptr [ecx + 02Ch]
xor ecx, ecx
test esi, esi
mov dword ptr [esp + 010h], ecx
jle near ptr loc_81565a
mov ebx, dword ptr [esp + 0A0h]
mov esi, dword ptr [esp + 068h]
mov edi, dword ptr [esp + 068h]
mov ebp, dword ptr [esp + 068h]
loc_8150ea:
mov edx, dword ptr [esp + 078h]
xor eax, eax
mov ax, word ptr [ebx + ecx*2]
cmp byte ptr [eax + edx*1], 0
jne near ptr loc_81563e
mov eax, dword ptr [esp + 0204h]
mov eax, dword ptr [eax + 0Ch]
cmp eax, 4
jne short loc_815146
mov eax, 055555556h
mov edi, 3
imul ecx
mov eax, edx
xor esi, esi
shr eax, 01Fh
add edx, eax
lea eax, [ecx + 1]
mov si, word ptr [ebx + ecx*2]
lea ebp, [edx + edx*2]
cdq
idiv edi
xor edi, edi
lea eax, [ecx + 2]
mov ecx, 3
add edx, ebp
mov di, word ptr [ebx + edx*2]
cdq
idiv ecx
add edx, ebp
jmp short loc_81519b
loc_815146:
cmp eax, 5
jne short loc_8151a1
cmp ecx, 2
jge short loc_815171
mov edx, ecx
and edx, 080000001h
jns short loc_81515f
dec edx
or edx, 0FFFFFFFEh
inc edx
loc_81515f:
je short loc_815169
lea eax, [ecx + 2]
lea edx, [ecx + 1]
jmp short loc_81518f
loc_815169:
lea eax, [ecx + 1]
lea edx, [ecx + 2]
jmp short loc_81518f
loc_815171:
mov eax, ecx
and eax, 080000001h
jns short loc_81517f
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_81517f:
je short loc_815189
lea eax, [ecx - 1]
lea edx, [ecx - 2]
jmp short loc_81518f
loc_815189:
lea eax, [ecx - 2]
lea edx, [ecx - 1]
loc_81518f:
xor esi, esi
xor edi, edi
mov si, word ptr [ebx + ecx*2]
mov di, word ptr [ebx + eax*2]
loc_81519b:
xor ebp, ebp
mov bp, word ptr [ebx + edx*2]
loc_8151a1:
cmp dword ptr [esp + 054h], 2
jne short loc_815215
mov ecx, dword ptr [esp + 038h]
mov edx, esi
imul edx, ecx
mov eax, dword ptr [esp + 060h]
add edx, eax
mov ebx, dword ptr [edx]
mov dword ptr [esp + 02Ch], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [esp + 030h], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 034h], edx
mov edx, edi
imul edx, ecx
add edx, eax
mov ebx, dword ptr [edx]
mov dword ptr [esp + 0A4h], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [esp + 0A8h], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 0ACh], edx
mov edx, ebp
imul edx, ecx
add edx, eax
mov eax, dword ptr [edx]
mov dword ptr [esp + 0B0h], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 0B4h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 0B8h], edx
jmp short loc_81526d
loc_815215:
mov eax, esi
mov ebx, dword ptr [esp + 060h]
imul eax, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 054h]
add eax, ebx
lea ecx, [esp + 02Ch]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov eax, edi
mov edx, dword ptr [esp + 060h]
imul eax, dword ptr [esp + 044h]
add eax, ebx
lea ecx, [esp + 0B0h]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov eax, ebp
mov edx, dword ptr [esp + 06Ch]
imul eax, dword ptr [esp + 050h]
add eax, ebx
lea ecx, [esp + 0C8h]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
add esp, 024h
loc_81526d:
cmp dword ptr [esp + 050h], 1
jne short loc_8152c9
mov ecx, dword ptr [esp + 058h]
mov edx, esi
imul edx, ecx
mov eax, dword ptr [esp + 08Ch]
mov ebx, dword ptr [edx + eax*1]
mov dword ptr [esp + 03Ch], ebx
mov edx, dword ptr [edx + eax*1 + 4]
mov dword ptr [esp + 040h], edx
mov edx, edi
imul edx, ecx
mov ebx, dword ptr [edx + eax*1]
mov dword ptr [esp + 0BCh], ebx
mov edx, dword ptr [edx + eax*1 + 4]
mov dword ptr [esp + 0C0h], edx
mov edx, ebp
imul edx, ecx
mov ecx, dword ptr [edx + eax*1]
mov dword ptr [esp + 0C8h], ecx
mov edx, dword ptr [edx + eax*1 + 4]
mov dword ptr [esp + 0CCh], edx
jmp short loc_815324
loc_8152c9:
mov eax, esi
mov ebx, dword ptr [esp + 08Ch]
imul eax, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 050h]
add eax, ebx
lea ecx, [esp + 03Ch]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
mov eax, edi
mov edx, dword ptr [esp + 05Ch]
imul eax, dword ptr [esp + 064h]
add eax, ebx
lea ecx, [esp + 0C8h]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
mov eax, ebp
mov edx, dword ptr [esp + 068h]
imul eax, dword ptr [esp + 070h]
add eax, ebx
lea ecx, [esp + 0E0h]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
add esp, 024h
loc_815324:
mov eax, dword ptr [esp + 05Ch]
test eax, eax
je short loc_815374
cmp dword ptr [esp + 07Ch], 2
jne short loc_815352
mov ecx, esi
imul ecx, dword ptr [esp + 074h]
add ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 024h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], ecx
jmp short loc_81538c
loc_815352:
mov edx, esi
mov ecx, dword ptr [esp + 05Ch]
imul edx, dword ptr [esp + 074h]
add edx, ecx
mov ecx, dword ptr [esp + 07Ch]
lea eax, [esp + 020h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
add esp, 0Ch
jmp short loc_81538c
loc_815374:
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
loc_81538c:
fld dword ptr [esp + 0D0h]
fsub dword ptr [esp + 02Ch]
push ecx
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0D8h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0DCh]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0A8h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 034h]
fld dword ptr [esp + 0B0h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 0F0h]
fld dword ptr [esp + 0B4h]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 0B8h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 0BCh]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 0D0h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 068h]
fxch st(1)
fmul dword ptr [esp + 068h]
fstp dword ptr [esp + 0E8h]
fmul dword ptr [esp + 068h]
fld dword ptr [esp + 0F0h]
fmul dword ptr [esp + 068h]
fld dword ptr [esp + 0C4h]
fsub dword ptr [esp + 044h]
fld dword ptr [esp + 084h]
fmul st(0), st(1)
fld dword ptr [esp + 088h]
fmul st(0), st(2)
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 08Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 0E8h]
fsub st(0), st(1)
fstp dword ptr [esp + 048h]
fstp st(0)
fstp st(0)
fxch st(1)
fsub dword ptr [esp + 088h]
fstp dword ptr [esp + 04Ch]
fsub dword ptr [esp + 08Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fld dword ptr [esp + 04Ch]
fmul st(0), st(2)
fld dword ptr [esp + 050h]
fmul st(0), st(3)
fld st(1)
fmul dword ptr [esp + 02Ch]
add esp, 4
fld st(1)
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld st(3)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 094h]
fld st(2)
fmul dword ptr [esp + 024h]
fld st(2)
fmul dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020Ch]
lea edx, [esi + esi*4]
fsubp st(1), st(0)
lea eax, [esi + edx*2]
mov edx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 098h]
fxch st(1)
fmul dword ptr [esp + 018h]
lea eax, [ecx + eax*4]
fxch st(2)
fmul dword ptr [esp + 014h]
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 030h]
faddp st(2), st(0)
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax + 8], edx
fmul dword ptr [esp + 01Ch]
xor edx, edx
faddp st(1), st(0)
cmp ecx, edx
fstp st(1)
fld dword ptr [esp + 094h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 090h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 098h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
je short loc_8155d8
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 014h], ecx
jmp short loc_8155e1
loc_8155d8:
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 014h], edx
loc_8155e1:
mov ecx, dword ptr [esp + 09Ch]
cmp ecx, edx
je short loc_8155fe
mov edx, esi
imul edx, dword ptr [esp + 0C4h]
mov ecx, dword ptr [edx + ecx*1]
mov dword ptr [eax + 018h], ecx
jmp short loc_815605
loc_8155fe:
mov dword ptr [eax + 018h], 0FFFFFFFFh
loc_815605:
mov edx, dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 070h]
mov dword ptr [eax + 01Ch], edx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 020h], ecx
mov edx, dword ptr [esp + 078h]
fsubr dword ptr [esp + 03Ch]
fstp dword ptr [eax + 024h]
fmul dword ptr [esp + 070h]
fsubr dword ptr [esp + 040h]
fstp dword ptr [eax + 028h]
mov byte ptr [esi + edx*1], 1
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 0A0h]
loc_81563e:
mov eax, dword ptr [esp + 068h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
jl near ptr loc_8150ea
mov ebp, dword ptr [esp + 0204h]
mov ebx, dword ptr [esp + 078h]
loc_81565a:
mov ebp, dword ptr [ebp + 8]
push ebp
mov eax, dword ptr [ebp]
call dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [ecx + 0138h]
add esp, 4
jmp near ptr loc_815bd7
loc_815679:
mov edx, dword ptr [esp + 0208h]
xor ecx, ecx
mov dword ptr [esp + 010h], ecx
mov eax, dword ptr [edx + 018h]
test eax, eax
mov dword ptr [esp + 068h], eax
jle near ptr loc_815bd7
mov ebx, dword ptr [esp + 068h]
mov esi, dword ptr [esp + 068h]
mov edi, dword ptr [esp + 068h]
mov ebp, dword ptr [esp + 08Ch]
loc_8156a8:
mov eax, dword ptr [esp + 0204h]
mov eax, dword ptr [eax + 0Ch]
cmp eax, 4
jne short loc_8156f1
mov eax, 055555556h
mov esi, 3
imul ecx
mov eax, edx
mov ebx, ecx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + 1]
lea ebp, [edx + edx*2]
cdq
idiv esi
lea eax, [ecx + 2]
mov ecx, 3
mov esi, edx
cdq
idiv ecx
add esi, ebp
mov edi, edx
add edi, ebp
mov ebp, dword ptr [esp + 08Ch]
jmp short loc_81573c
loc_8156f1:
cmp eax, 5
jne short loc_81573c
cmp ecx, 2
mov ebx, ecx
jge short loc_81571e
mov edx, ecx
and edx, 080000001h
jns short loc_81570c
dec edx
or edx, 0FFFFFFFEh
inc edx
loc_81570c:
je short loc_815716
lea esi, [ecx + 2]
lea edi, [ecx + 1]
jmp short loc_81573c
loc_815716:
lea esi, [ecx + 1]
lea edi, [ecx + 2]
jmp short loc_81573c
loc_81571e:
mov eax, ecx
and eax, 080000001h
jns short loc_81572c
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_81572c:
je short loc_815736
lea esi, [ecx - 1]
lea edi, [ecx - 2]
jmp short loc_81573c
loc_815736:
lea esi, [ecx - 2]
lea edi, [ecx - 1]
loc_81573c:
cmp dword ptr [esp + 054h], 2
jne short loc_8157b2
mov ecx, ebx
mov eax, dword ptr [esp + 060h]
imul ecx, dword ptr [esp + 038h]
add ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 030h], edx
mov edx, esi
imul edx, dword ptr [esp + 038h]
mov ecx, dword ptr [ecx + 8]
add edx, eax
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [edx]
mov dword ptr [esp + 0A4h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 0A8h], ecx
mov ecx, edi
imul ecx, dword ptr [esp + 038h]
mov edx, dword ptr [edx + 8]
add ecx, eax
mov dword ptr [esp + 0ACh], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0B0h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 0B4h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 0B8h], ecx
jmp short loc_815812
loc_8157b2:
mov edx, ebx
mov ecx, dword ptr [esp + 060h]
imul edx, dword ptr [esp + 038h]
add edx, ecx
mov ecx, dword ptr [esp + 054h]
lea eax, [esp + 02Ch]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov edx, esi
mov ecx, dword ptr [esp + 06Ch]
imul edx, dword ptr [esp + 044h]
add edx, ecx
mov ecx, dword ptr [esp + 060h]
lea eax, [esp + 0B0h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
mov edx, edi
mov ecx, dword ptr [esp + 078h]
imul edx, dword ptr [esp + 050h]
add edx, ecx
mov ecx, dword ptr [esp + 06Ch]
lea eax, [esp + 0C8h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
add esp, 024h
loc_815812:
mov eax, dword ptr [esp + 050h]
mov edx, ebx
cmp eax, 1
jne short loc_815869
mov eax, dword ptr [esp + 058h]
imul edx, eax
mov ecx, dword ptr [edx + ebp*1]
mov dword ptr [esp + 03Ch], ecx
mov ecx, esi
imul ecx, eax
mov edx, dword ptr [edx + ebp*1 + 4]
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [ecx + ebp*1]
mov dword ptr [esp + 0BCh], edx
mov edx, edi
imul edx, eax
mov ecx, dword ptr [ecx + ebp*1 + 4]
mov dword ptr [esp + 0C0h], ecx
mov eax, dword ptr [edx + ebp*1]
mov dword ptr [esp + 0C8h], eax
mov ecx, dword ptr [edx + ebp*1 + 4]
mov dword ptr [esp + 0CCh], ecx
jmp short loc_8158bb
loc_815869:
imul edx, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 050h]
add edx, ebp
lea eax, [esp + 03Ch]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
mov edx, esi
mov ecx, dword ptr [esp + 05Ch]
imul edx, dword ptr [esp + 064h]
add edx, ebp
lea eax, [esp + 0C8h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
mov edx, edi
mov ecx, dword ptr [esp + 068h]
imul edx, dword ptr [esp + 070h]
add edx, ebp
lea eax, [esp + 0E0h]
push edx
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationUnInstV2d
add esp, 024h
loc_8158bb:
mov eax, dword ptr [esp + 05Ch]
test eax, eax
je short loc_81590b
cmp dword ptr [esp + 07Ch], 2
jne short loc_8158e9
mov edx, ebx
imul edx, dword ptr [esp + 074h]
add edx, eax
mov eax, dword ptr [edx]
mov dword ptr [esp + 020h], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 028h], edx
jmp short loc_815923
loc_8158e9:
mov eax, ebx
mov edx, dword ptr [esp + 05Ch]
imul eax, dword ptr [esp + 074h]
add eax, edx
mov edx, dword ptr [esp + 07Ch]
lea ecx, [esp + 020h]
push eax
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationUnInstV3d
add esp, 0Ch
jmp short loc_815923
loc_81590b:
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
loc_815923:
fld dword ptr [esp + 0D0h]
fsub dword ptr [esp + 02Ch]
push ecx
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 0D8h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0DCh]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0A8h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 034h]
fld dword ptr [esp + 0B0h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 0F0h]
fld dword ptr [esp + 0B4h]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 0B8h]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 0BCh]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 0D0h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 068h]
fxch st(1)
fmul dword ptr [esp + 068h]
fstp dword ptr [esp + 0E8h]
fmul dword ptr [esp + 068h]
fld dword ptr [esp + 0F0h]
fmul dword ptr [esp + 068h]
fld dword ptr [esp + 0C4h]
fsub dword ptr [esp + 044h]
fld dword ptr [esp + 084h]
fmul st(0), st(1)
fld dword ptr [esp + 088h]
fmul st(0), st(2)
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 08Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 0E8h]
fsub st(0), st(1)
fstp dword ptr [esp + 048h]
fstp st(0)
fstp st(0)
fxch st(1)
fsub dword ptr [esp + 088h]
fstp dword ptr [esp + 04Ch]
fsub dword ptr [esp + 08Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fld dword ptr [esp + 04Ch]
fmul st(0), st(2)
fld dword ptr [esp + 050h]
fmul st(0), st(3)
fld st(1)
fmul dword ptr [esp + 02Ch]
add esp, 4
fld st(1)
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld st(3)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 094h]
fld st(2)
fmul dword ptr [esp + 024h]
fld st(2)
fmul dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020Ch]
lea eax, [ebx + ebx*4]
fsubp st(1), st(0)
lea ecx, [ebx + eax*2]
fstp dword ptr [esp + 098h]
fxch st(1)
fmul dword ptr [esp + 018h]
lea eax, [edx + ecx*4]
mov ecx, dword ptr [esp + 02Ch]
fxch st(2)
fmul dword ptr [esp + 014h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 030h]
faddp st(2), st(0)
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr [esp + 01Ch]
test ecx, ecx
faddp st(1), st(0)
fstp st(1)
fld dword ptr [esp + 094h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 090h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 098h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
je short loc_815b6d
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 0Ch], edx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 014h], edx
jmp short loc_815b78
loc_815b6d:
xor ecx, ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
loc_815b78:
mov ecx, dword ptr [esp + 09Ch]
test ecx, ecx
je short loc_815b95
mov edx, ebx
imul edx, dword ptr [esp + 0C4h]
mov ecx, dword ptr [edx + ecx*1]
mov dword ptr [eax + 018h], ecx
jmp short loc_815b9c
loc_815b95:
mov dword ptr [eax + 018h], 0FFFFFFFFh
loc_815b9c:
mov edx, dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 070h]
mov dword ptr [eax + 01Ch], edx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 020h], ecx
fsubr dword ptr [esp + 03Ch]
fstp dword ptr [eax + 024h]
fmul dword ptr [esp + 070h]
fsubr dword ptr [esp + 040h]
fstp dword ptr [eax + 028h]
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 068h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
jl near ptr loc_8156a8
loc_815bd7:
mov esi, dword ptr [esp + 0204h]
xor eax, eax
pop edi
pop ebp
mov dword ptr [esp + 8], eax
pop ebx
loc_815be7:
mov ecx, dword ptr [esp + eax*4 + 0D0h]
test ecx, ecx
je short loc_815c03
inc eax
shl eax, 4
mov eax, dword ptr [eax + esi*1]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 030h]
mov eax, dword ptr [esp + 4]
loc_815c03:
inc eax
cmp eax, 2
mov dword ptr [esp + 4], eax
jl short loc_815be7
mov eax, 1
pop esi
add esp, 01F0h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
