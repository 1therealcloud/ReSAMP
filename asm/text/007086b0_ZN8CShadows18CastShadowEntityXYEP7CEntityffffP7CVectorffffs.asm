.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MAX_DISTANCE_PED_SHADOWS_SQR:byte
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN10CCollision23CalculateTrianglePlanesEP9CColModel:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN12RenderBuffer11StopStoringEv:near
extern _ZN12RenderBuffer17IndicesToBeStoredE:byte
extern _ZN12RenderBuffer18VerticesToBeStoredE:byte
extern _ZNK14CCollisionData16GetTrianglePointER7CVectori:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern __ftol2:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_707850:near
extern unk_858a48:byte
extern unk_858b1c:byte
extern unk_858bfc:byte
extern unk_859934:byte
extern unk_c403a8:byte
extern unk_c403d8:byte
extern unk_c4b6ac:byte
extern unk_c4b6b8:byte
extern unk_c4b6bc:byte
extern unk_c4b6c4:byte
extern unk_c4b6c8:byte
extern unk_c4b6d0:byte
extern unk_c4b6d4:byte
extern unk_c4b6dc:byte
extern unk_c4b6e0:byte
extern unk_c4b718:byte
extern unk_c4b71c:byte
extern unk_c4b724:byte
extern unk_c4b728:byte
extern unk_c4b730:byte
extern unk_c4b734:byte
extern unk_c4b73c:byte
extern unk_c4b740:byte
extern unk_c4b79c:byte
extern unk_c4b7a0:byte
extern unk_c4b7a8:byte
extern unk_c4b7ac:byte
extern unk_c4b7b4:byte
extern unk_c4b7b8:byte
extern unk_c4b7c0:byte
extern unk_c4b7c4:byte
extern unk_c4b7cc:byte
extern unk_c4b7d0:byte
extern unk_c4b810:byte
extern unk_c4b814:byte
extern unk_c4b818:byte
extern unk_c4b81c:byte
extern unk_c4b820:byte
extern unk_c4b824:byte
extern unk_c4b828:byte
extern unk_c4b82c:byte
extern unk_c4b830:byte
extern unk_c4b834:byte
extern unk_c4b838:byte
extern unk_c4b83c:byte
extern unk_c4b844:byte
extern unk_c4b848:byte
extern unk_c4b898:byte
extern unk_c4b89c:byte
extern unk_c4b8a4:byte
extern unk_c4b8a8:byte
extern unk_c4b8b0:byte
extern unk_c4b8b4:byte
extern unk_c4b8bc:byte
extern unk_c4b8c0:byte
extern unk_c4b8c8:byte
public _ZN8CShadows18CastShadowEntityXYEP7CEntityffffP7CVectorffffshhhffPP10CPolyBunchPhi
public loc_7086c4
public loc_7086d0
public loc_7086dc
public loc_708730
public loc_70874e
public loc_708781
public loc_70879d
public loc_7087d1
public loc_7087ed
public loc_708820
public loc_70883c
public loc_708863
public loc_70887c
public loc_70889d
public loc_7088b9
public loc_7088e6
public loc_708900
public loc_7089a3
public loc_7089a6
public loc_7089ce
public loc_7089d8
public loc_7089f3
public loc_7089f9
public loc_708a0a
public loc_708a14
public loc_708a32
public loc_708a3c
public loc_708a57
public loc_708a5d
public loc_708a6e
public loc_708a78
public loc_708a96
public loc_708aa0
public loc_708abb
public loc_708ac1
public loc_708ad2
public loc_708adc
public loc_708afa
public loc_708b04
public loc_708b1f
public loc_708b25
public loc_708b36
public loc_708b40
public loc_708b4e
public loc_708b53
public loc_708b69
public loc_708b70
public loc_708bd7
public loc_708bdd
public loc_708bf0
public loc_708ca0
public loc_708cd1
public loc_708d02
public loc_708d33
public loc_708d64
public loc_708da4
public loc_708e80
public loc_708f48
public loc_708f71
public loc_708f7b
public loc_708ffd
public loc_709002
public loc_70903f
public loc_70905e
public loc_7090f2
public loc_709130
public loc_709202
public loc_70922b
public loc_709235
public loc_7092c5
public loc_7092ca
public loc_7092dc
public loc_70930d
public loc_70932c
public loc_7093cc
public loc_709410
public loc_7094d8
public loc_709501
public loc_70950b
public loc_709591
public loc_709596
public loc_7095ac
public loc_7095dd
public loc_7095fc
public loc_70969c
public loc_7096a0
public loc_70972f
public loc_7097a2
public loc_7097c0
public loc_7097df
public loc_709800
public loc_709821
public loc_70983d
public loc_70984a
public loc_709875
public loc_709891
public loc_70989e
public loc_7098bd
public loc_7098c0
public loc_7098db
public loc_709940
public loc_70998c
public loc_7099de
public loc_7099ed
public loc_709a2c
public loc_709a3b
public loc_709ade
public loc_709c0b
public loc_709c50
public loc_709c9c
public loc_709cb4
public loc_709cb9
public loc_709cce
public loc_709ce3
public loc_709ce5
.text segment byte public use32 'CODE'
_ZN8CShadows18CastShadowEntityXYEP7CEntityffffP7CVectorffffshhhffPP10CPolyBunchPhi:
mov eax, dword ptr ds:[unk_c4b8c8]
sub esp, 074h
test al, 1
jne short loc_7086c4
or eax, 1
mov dword ptr ds:[unk_c4b8c8], eax
loc_7086c4:
test al, 2
jne short loc_7086d0
or eax, 2
mov dword ptr ds:[unk_c4b8c8], eax
loc_7086d0:
test al, 4
jne short loc_7086dc
or eax, 4
mov dword ptr ds:[unk_c4b8c8], eax
loc_7086dc:
push ebp
push esi
mov esi, dword ptr [esp + 080h]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov ebp, dword ptr [eax + 02Ch]
test ebp, ebp
mov dword ptr [esp + 020h], ebp
je near ptr loc_709ce5
cmp word ptr [ebp + 4], 0
je near ptr loc_709ce5
push eax
call near ptr _ZN10CCollision23CalculateTrianglePlanesEP9CColModel
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
jne short loc_708730
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_708730:
mov eax, dword ptr [esi + 014h]
test eax, eax
push ebx
push edi
mov edi, eax
jne short loc_70874e
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70874e:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 0A4h]
test eax, eax
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0A0h]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
jne short loc_708781
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_708781:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edi, eax
jne short loc_70879d
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70879d:
fld dword ptr [esp + 0A0h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [edi + 010h]
fld dword ptr [esp + 0A4h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
jne short loc_7087d1
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_7087d1:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edi, eax
jne short loc_7087ed
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_7087ed:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 0ACh]
test eax, eax
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0A8h]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
jne short loc_708820
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_708820:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edi, eax
jne short loc_70883c
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70883c:
fld dword ptr [esp + 0A8h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [edi + 010h]
fld dword ptr [esp + 0ACh]
lea ecx, [eax + 030h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
jne short loc_708863
lea ecx, [esi + 4]
loc_708863:
test eax, eax
mov ebx, dword ptr [esp + 09Ch]
fld dword ptr [ebx]
fsub dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 01Ch]
jne short loc_70887c
lea ecx, [esi + 4]
loc_70887c:
test eax, eax
fld dword ptr [ebx + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 038h]
jne short loc_70889d
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70889d:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edi, eax
jne short loc_7088b9
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_7088b9:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 038h]
test eax, eax
fmul dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
jne short loc_7088e6
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_7088e6:
mov edi, dword ptr [esi + 014h]
test edi, edi
jne short loc_708900
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_708900:
mov edx, dword ptr [esi + 014h]
fld dword ptr [esp + 038h]
fmul dword ptr [edx + 014h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [edi + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
fstp dword ptr ds:[unk_c4b898]
fld dword ptr [esp + 02Ch]
fadd st(0), st(1)
fsub dword ptr [esp + 020h]
fstp dword ptr ds:[unk_c4b89c]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 024h]
fadd dword ptr [esp + 030h]
fstp dword ptr ds:[unk_c4b8a4]
fld dword ptr [esp + 020h]
fadd st(0), st(1)
fadd dword ptr [esp + 02Ch]
fstp dword ptr ds:[unk_c4b8a8]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c4b8b0]
fxch st(1)
fsub dword ptr [esp + 02Ch]
fst dword ptr [esp + 038h]
fadd dword ptr [esp + 020h]
fstp dword ptr ds:[unk_c4b8b4]
fsub dword ptr [esp + 024h]
fstp dword ptr ds:[unk_c4b8bc]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 020h]
fstp dword ptr ds:[unk_c4b8c0]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_7089a3
add eax, 030h
jmp short loc_7089a6
loc_7089a3:
lea eax, [esi + 4]
loc_7089a6:
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[unk_c4b8b0]
fcomp dword ptr ds:[unk_c4b8bc]
fnstsw ax
test ah, 5
jp short loc_7089ce
mov eax, dword ptr ds:[unk_c4b8b0]
mov dword ptr [esp + 034h], eax
jmp short loc_7089d8
loc_7089ce:
mov ecx, dword ptr ds:[unk_c4b8bc]
mov dword ptr [esp + 034h], ecx
loc_7089d8:
fld dword ptr ds:[unk_c4b898]
fcomp dword ptr ds:[unk_c4b8a4]
fnstsw ax
test ah, 5
jp short loc_7089f3
fld dword ptr ds:[unk_c4b898]
jmp short loc_7089f9
loc_7089f3:
fld dword ptr ds:[unk_c4b8a4]
loc_7089f9:
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp short loc_708a0a
fstp dword ptr [esp + 018h]
jmp short loc_708a14
loc_708a0a:
mov edx, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [esp + 018h], edx
loc_708a14:
fld dword ptr ds:[unk_c4b8b0]
fcomp dword ptr ds:[unk_c4b8bc]
fnstsw ax
test ah, 041h
jne short loc_708a32
mov eax, dword ptr ds:[unk_c4b8b0]
mov dword ptr [esp + 034h], eax
jmp short loc_708a3c
loc_708a32:
mov ecx, dword ptr ds:[unk_c4b8bc]
mov dword ptr [esp + 034h], ecx
loc_708a3c:
fld dword ptr ds:[unk_c4b898]
fcomp dword ptr ds:[unk_c4b8a4]
fnstsw ax
test ah, 041h
jne short loc_708a57
fld dword ptr ds:[unk_c4b898]
jmp short loc_708a5d
loc_708a57:
fld dword ptr ds:[unk_c4b8a4]
loc_708a5d:
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_708a6e
fstp dword ptr [esp + 01Ch]
jmp short loc_708a78
loc_708a6e:
mov edx, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [esp + 01Ch], edx
loc_708a78:
fld dword ptr ds:[unk_c4b8b4]
fcomp dword ptr ds:[unk_c4b8c0]
fnstsw ax
test ah, 5
jp short loc_708a96
mov eax, dword ptr ds:[unk_c4b8b4]
mov dword ptr [esp + 034h], eax
jmp short loc_708aa0
loc_708a96:
mov ecx, dword ptr ds:[unk_c4b8c0]
mov dword ptr [esp + 034h], ecx
loc_708aa0:
fld dword ptr ds:[unk_c4b89c]
fcomp dword ptr ds:[unk_c4b8a8]
fnstsw ax
test ah, 5
jp short loc_708abb
fld dword ptr ds:[unk_c4b89c]
jmp short loc_708ac1
loc_708abb:
fld dword ptr ds:[unk_c4b8a8]
loc_708ac1:
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp short loc_708ad2
fstp dword ptr [esp + 020h]
jmp short loc_708adc
loc_708ad2:
mov edx, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [esp + 020h], edx
loc_708adc:
fld dword ptr ds:[unk_c4b8b4]
fcomp dword ptr ds:[unk_c4b8c0]
fnstsw ax
test ah, 041h
jne short loc_708afa
mov eax, dword ptr ds:[unk_c4b8b4]
mov dword ptr [esp + 034h], eax
jmp short loc_708b04
loc_708afa:
mov ecx, dword ptr ds:[unk_c4b8c0]
mov dword ptr [esp + 034h], ecx
loc_708b04:
fld dword ptr ds:[unk_c4b89c]
fcomp dword ptr ds:[unk_c4b8a8]
fnstsw ax
test ah, 041h
jne short loc_708b1f
fld dword ptr ds:[unk_c4b89c]
jmp short loc_708b25
loc_708b1f:
fld dword ptr ds:[unk_c4b8a8]
loc_708b25:
fcom dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_708b36
fstp dword ptr [esp + 024h]
jmp short loc_708b40
loc_708b36:
mov edx, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [esp + 024h], edx
loc_708b40:
test byte ptr [ebp + 7], 2
je short loc_708b4e
mov eax, dword ptr [ebp + 018h]
mov eax, dword ptr [eax - 4]
jmp short loc_708b53
loc_708b4e:
mov eax, 1
loc_708b53:
test eax, eax
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 038h], 0
jle near ptr loc_709ce3
jmp short loc_708b70
loc_708b69:
mov ebp, dword ptr [esp + 028h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_708b70:
test byte ptr [ebp + 7], 2
je short loc_708bd7
mov edx, dword ptr [esp + 038h]
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 018h]
imul edx, edx, 01Ch
sub ecx, edx
sub ecx, 020h
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne near ptr loc_709cce
fld dword ptr [esp + 018h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp near ptr loc_709cce
fld dword ptr [esp + 024h]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_709cce
fld dword ptr [esp + 020h]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_709cce
movsx eax, word ptr [ecx + 01Ah]
movsx edx, word ptr [ecx + 018h]
inc eax
jmp short loc_708bdd
loc_708bd7:
movsx eax, word ptr [ebp + 4]
xor edx, edx
loc_708bdd:
cmp edx, eax
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 034h], edx
jge near ptr loc_709cce
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_708bf0:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 01Ch]
lea eax, [eax + eax*4]
shl eax, 1
mov dword ptr [esp + 048h], eax
movsx eax, word ptr [edx + eax*1 + 4]
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858bfc]
fabs
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne near ptr loc_709cb9
mov eax, dword ptr [esp + 034h]
mov edi, ecx
mov esi, dword ptr [edi + 018h]
shl eax, 3
movzx ecx, word ptr [esi + eax*1]
add esi, eax
push ecx
lea edx, [esp + 058h]
push edx
mov ecx, edi
mov dword ptr [esp + 058h], eax
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx eax, word ptr [esi + 2]
push eax
lea ecx, [esp + 064h]
push ecx
mov ecx, edi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
movzx edx, word ptr [esi + 4]
push edx
lea eax, [esp + 070h]
push eax
mov ecx, edi
call near ptr _ZNK14CCollisionData16GetTrianglePointER7CVectori
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je short loc_708ca0
fld dword ptr [esp + 060h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
je short loc_708ca0
fld dword ptr [esp + 06Ch]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne near ptr loc_709cb9
loc_708ca0:
fld dword ptr [esp + 054h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_708cd1
fld dword ptr [esp + 060h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jnp short loc_708cd1
fld dword ptr [esp + 06Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_709cb9
loc_708cd1:
fld dword ptr [esp + 058h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
je short loc_708d02
fld dword ptr [esp + 064h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
je short loc_708d02
fld dword ptr [esp + 070h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne near ptr loc_709cb9
loc_708d02:
fld dword ptr [esp + 058h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp short loc_708d33
fld dword ptr [esp + 064h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp short loc_708d33
fld dword ptr [esp + 070h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_709cb9
loc_708d33:
fld dword ptr [esp + 05Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jnp short loc_708d64
fld dword ptr [esp + 068h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jnp short loc_708d64
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp near ptr loc_709cb9
loc_708d64:
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 0C0h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 05Ch]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
je short loc_708da4
fld dword ptr [esp + 068h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
je short loc_708da4
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne near ptr loc_709cb9
loc_708da4:
mov ecx, dword ptr ds:[unk_c4b898]
fld dword ptr [esp + 060h]
mov edx, dword ptr ds:[unk_c4b89c]
fsub dword ptr [esp + 054h]
mov eax, dword ptr ds:[unk_c4b8a4]
fld dword ptr [esp + 064h]
fsub dword ptr [esp + 058h]
mov dword ptr ds:[unk_c4b7a8], ecx
mov ecx, dword ptr ds:[unk_c4b8a8]
mov dword ptr ds:[unk_c4b7ac], edx
mov edx, dword ptr ds:[unk_c4b8b0]
mov dword ptr ds:[unk_c4b7b8], ecx
mov ecx, dword ptr ds:[unk_c4b8bc]
mov dword ptr ds:[unk_c4b7c0], edx
mov edx, dword ptr ds:[unk_c4b8c0]
mov dword ptr ds:[unk_c4b7b4], eax
mov eax, dword ptr ds:[unk_c4b8b4]
mov dword ptr ds:[unk_c4b7cc], ecx
mov edi, offset unk_c4b7a8
mov dword ptr ds:[unk_c4b7d0], edx
xor ebp, ebp
xor ebx, ebx
xor ecx, ecx
mov dword ptr ds:[unk_c4b7c4], eax
mov dword ptr ds:[unk_c4b6b8], 0
mov dword ptr ds:[unk_c4b6bc], 0
mov dword ptr ds:[unk_c4b6c4], 03F800000h
mov dword ptr ds:[unk_c4b6c8], 0
mov dword ptr ds:[unk_c4b6d0], 03F800000h
mov dword ptr ds:[unk_c4b6d4], 03F800000h
mov dword ptr ds:[unk_c4b6dc], 0
mov dword ptr ds:[unk_c4b6e0], 03F800000h
mov esi, offset unk_c4b820
mov edx, offset unk_c4b730
sub edi, 8
jmp short loc_708e80
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_708e80:
fld dword ptr [ecx + unk_c4b7a8]
fsub dword ptr [esp + 054h]
fmul st(0), st(1)
fld dword ptr [ecx + unk_c4b7ac]
fsub dword ptr [esp + 058h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
movsx eax, bx
jne near ptr loc_708f7b
sub eax, 0
je near ptr loc_708f48
dec eax
je near ptr loc_708f48
dec eax
jne near ptr loc_708f71
fld dword ptr [edi + ecx*1 - 4]
inc ebp
fsub dword ptr [esp + 054h]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [edi + ecx*1]
fsub dword ptr [esp + 058h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [ecx + unk_c4b6ac]
fld st(2)
fmul dword ptr [ecx + unk_c4b6b8]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(0)
fmul dword ptr [ecx + MAX_DISTANCE_PED_SHADOWS_SQR]
fld st(2)
fmul dword ptr [ecx + unk_c4b6bc]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b7a8]
fld st(1)
fmul dword ptr [edi + ecx*1 - 4]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b7ac]
fxch st(1)
fmul dword ptr [edi + ecx*1]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_708f48:
mov eax, dword ptr [ecx + unk_c4b6b8]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + unk_c4b6bc]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + unk_c4b7a8]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + unk_c4b7ac]
add edx, 0Ch
mov dword ptr [esi + 4], eax
inc ebp
add esi, 0Ch
loc_708f71:
mov ebx, 1
jmp near ptr loc_709002
loc_708f7b:
dec eax
jne short loc_708ffd
fld dword ptr [edi + ecx*1 - 4]
inc ebp
fsub dword ptr [esp + 054h]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [edi + ecx*1]
fsub dword ptr [esp + 058h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(1)
fmul dword ptr [ecx + unk_c4b6b8]
fld st(1)
fmul dword ptr [ecx + unk_c4b6ac]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(0)
fmul dword ptr [ecx + MAX_DISTANCE_PED_SHADOWS_SQR]
fld st(2)
fmul dword ptr [ecx + unk_c4b6bc]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b7a8]
fld st(1)
fmul dword ptr [edi + ecx*1 - 4]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b7ac]
fxch st(1)
fmul dword ptr [edi + ecx*1]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_708ffd:
mov ebx, 2
loc_709002:
add ecx, 0Ch
cmp ecx, 030h
jl near ptr loc_708e80
fld dword ptr ds:[unk_c4b7a8]
fsub dword ptr [esp + 054h]
fmul st(0), st(1)
fld dword ptr ds:[unk_c4b7ac]
fsub dword ptr [esp + 058h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_70903f
cmp bx, 2
je short loc_70905e
loc_70903f:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_7090f2
cmp bx, 1
jne near ptr loc_7090f2
loc_70905e:
fld dword ptr ds:[unk_c4b7cc]
lea eax, [ebp + ebp*2]
fsub dword ptr [esp + 054h]
shl eax, 2
inc ebp
fmul st(0), st(1)
fld dword ptr ds:[unk_c4b7d0]
fsub dword ptr [esp + 058h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld dword ptr ds:[unk_c4b6dc]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[unk_c4b6b8]
faddp st(1), st(0)
fstp dword ptr [eax + unk_c4b730]
fld dword ptr ds:[unk_c4b6e0]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[unk_c4b6bc]
faddp st(1), st(0)
fstp dword ptr [eax + unk_c4b734]
fld dword ptr ds:[unk_c4b7cc]
fmul st(0), st(1)
fld st(2)
fmul dword ptr ds:[unk_c4b7a8]
faddp st(1), st(0)
fstp dword ptr [eax + unk_c4b820]
fmul dword ptr ds:[unk_c4b7d0]
fxch st(1)
fmul dword ptr ds:[unk_c4b7ac]
faddp st(1), st(0)
fstp dword ptr [eax + unk_c4b824]
loc_7090f2:
mov eax, ebp
xor ebp, ebp
xor ebx, ebx
test eax, eax
mov dword ptr [esp + 030h], eax
jle near ptr loc_7092dc
fstp st(0)
mov esi, offset unk_c4b7a8
fstp st(0)
mov edx, offset unk_c4b6b8
fld dword ptr [esp + 06Ch]
xor ecx, ecx
fsub dword ptr [esp + 060h]
mov dword ptr [esp + 03Ch], eax
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 064h]
jmp short loc_709130
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_709130:
fld dword ptr [ecx + unk_c4b820]
fsub dword ptr [esp + 060h]
fmul st(0), st(1)
fld dword ptr [ecx + unk_c4b824]
fsub dword ptr [esp + 064h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
movsx eax, bx
jne near ptr loc_709235
sub eax, 0
je near ptr loc_709202
dec eax
je near ptr loc_709202
dec eax
jne near ptr loc_70922b
fld dword ptr [ecx + unk_c4b814]
inc ebp
fsub dword ptr [esp + 060h]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [ecx + unk_c4b818]
fsub dword ptr [esp + 064h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [ecx + unk_c4b724]
fld st(2)
fmul dword ptr [ecx + unk_c4b730]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(0)
fmul dword ptr [ecx + unk_c4b728]
fld st(2)
fmul dword ptr [ecx + unk_c4b734]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b820]
fld st(1)
fmul dword ptr [ecx + unk_c4b814]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b824]
fxch st(1)
fmul dword ptr [ecx + unk_c4b818]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_709202:
mov eax, dword ptr [ecx + unk_c4b730]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + unk_c4b734]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + unk_c4b820]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + unk_c4b824]
add edx, 0Ch
mov dword ptr [esi + 4], eax
inc ebp
add esi, 0Ch
loc_70922b:
mov ebx, 1
jmp near ptr loc_7092ca
loc_709235:
dec eax
jne near ptr loc_7092c5
fld dword ptr [ecx + unk_c4b814]
inc ebp
fsub dword ptr [esp + 060h]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [ecx + unk_c4b818]
fsub dword ptr [esp + 064h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(1)
fmul dword ptr [ecx + unk_c4b730]
fld st(1)
fmul dword ptr [ecx + unk_c4b724]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(0)
fmul dword ptr [ecx + unk_c4b728]
fld st(2)
fmul dword ptr [ecx + unk_c4b734]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b820]
fld st(1)
fmul dword ptr [ecx + unk_c4b814]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b824]
fxch st(1)
fmul dword ptr [ecx + unk_c4b818]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_7092c5:
mov ebx, 2
loc_7092ca:
mov eax, dword ptr [esp + 03Ch]
add ecx, 0Ch
dec eax
mov dword ptr [esp + 03Ch], eax
jne near ptr loc_709130
loc_7092dc:
fld dword ptr ds:[unk_c4b820]
fsub dword ptr [esp + 060h]
fmul st(0), st(1)
fld dword ptr ds:[unk_c4b824]
fsub dword ptr [esp + 064h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_70930d
cmp bx, 2
je short loc_70932c
loc_70930d:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_7093cc
cmp bx, 1
jne near ptr loc_7093cc
loc_70932c:
mov eax, dword ptr [esp + 030h]
lea eax, [eax + eax*2]
shl eax, 2
fld dword ptr [eax + unk_c4b814]
lea ecx, [ebp + ebp*2]
fsub dword ptr [esp + 060h]
shl ecx, 2
inc ebp
fmul st(0), st(1)
fld dword ptr [eax + unk_c4b818]
fsub dword ptr [esp + 064h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [eax + unk_c4b724]
fld dword ptr ds:[unk_c4b730]
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b6b8]
fld st(0)
fmul dword ptr [eax + unk_c4b728]
fld dword ptr ds:[unk_c4b734]
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b6bc]
fld dword ptr ds:[unk_c4b820]
fmul st(0), st(2)
fld st(1)
fmul dword ptr [eax + unk_c4b814]
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b7a8]
fmul dword ptr [eax + unk_c4b818]
fld dword ptr ds:[unk_c4b824]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b7ac]
fstp st(0)
loc_7093cc:
mov ecx, ebp
xor ebp, ebp
xor ebx, ebx
test ecx, ecx
mov dword ptr [esp + 030h], ecx
jle near ptr loc_7095ac
mov eax, dword ptr [esp + 030h]
fstp st(0)
fstp st(0)
mov esi, offset unk_c4b820
fld dword ptr [esp + 054h]
mov edx, offset unk_c4b730
fsub dword ptr [esp + 06Ch]
xor ecx, ecx
fld dword ptr [esp + 058h]
mov dword ptr [esp + 03Ch], eax
fsub dword ptr [esp + 070h]
jmp short loc_709410
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_709410:
fld dword ptr [ecx + unk_c4b7a8]
fsub dword ptr [esp + 06Ch]
fmul st(0), st(1)
fld dword ptr [ecx + unk_c4b7ac]
fsub dword ptr [esp + 070h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
movsx eax, bx
jne near ptr loc_70950b
sub eax, 0
je near ptr loc_7094d8
dec eax
je near ptr loc_7094d8
dec eax
jne near ptr loc_709501
fld dword ptr [ecx + edi*1 - 4]
inc ebp
fsub dword ptr [esp + 06Ch]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [ecx + edi*1]
fsub dword ptr [esp + 070h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [ecx + unk_c4b6ac]
fld st(2)
fmul dword ptr [ecx + unk_c4b6b8]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(1)
fmul dword ptr [ecx + unk_c4b6bc]
fld st(1)
fmul dword ptr [ecx + MAX_DISTANCE_PED_SHADOWS_SQR]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b7a8]
fld st(1)
fmul dword ptr [ecx + edi*1 - 4]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b7ac]
fxch st(1)
fmul dword ptr [ecx + edi*1]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_7094d8:
mov eax, dword ptr [ecx + unk_c4b6b8]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + unk_c4b6bc]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [ecx + unk_c4b7a8]
mov dword ptr [esi], eax
mov eax, dword ptr [ecx + unk_c4b7ac]
add edx, 0Ch
mov dword ptr [esi + 4], eax
inc ebp
add esi, 0Ch
loc_709501:
mov ebx, 1
jmp near ptr loc_709596
loc_70950b:
dec eax
jne near ptr loc_709591
fld dword ptr [ecx + edi*1 - 4]
inc ebp
fsub dword ptr [esp + 06Ch]
add edx, 0Ch
add esi, 0Ch
fmul st(0), st(1)
fld dword ptr [ecx + edi*1]
fsub dword ptr [esp + 070h]
fmul st(0), st(3)
fsubp st(1), st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(1)
fmul dword ptr [ecx + unk_c4b6b8]
fld st(1)
fmul dword ptr [ecx + unk_c4b6ac]
faddp st(1), st(0)
fstp dword ptr [edx - 0Ch]
fld st(1)
fmul dword ptr [ecx + unk_c4b6bc]
fld st(1)
fmul dword ptr [ecx + MAX_DISTANCE_PED_SHADOWS_SQR]
faddp st(1), st(0)
fstp dword ptr [edx - 8]
fld st(1)
fmul dword ptr [ecx + unk_c4b7a8]
fld st(1)
fmul dword ptr [ecx + edi*1 - 4]
faddp st(1), st(0)
fstp dword ptr [esi - 0Ch]
fxch st(1)
fmul dword ptr [ecx + unk_c4b7ac]
fxch st(1)
fmul dword ptr [ecx + edi*1]
faddp st(1), st(0)
fstp dword ptr [esi - 8]
loc_709591:
mov ebx, 2
loc_709596:
mov eax, dword ptr [esp + 03Ch]
add ecx, 0Ch
dec eax
mov dword ptr [esp + 03Ch], eax
jne near ptr loc_709410
mov ecx, dword ptr [esp + 030h]
loc_7095ac:
fld dword ptr ds:[unk_c4b7a8]
fsub dword ptr [esp + 06Ch]
fmul st(0), st(1)
fld dword ptr ds:[unk_c4b7ac]
fsub dword ptr [esp + 070h]
fmul st(0), st(3)
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_7095dd
cmp bx, 2
je short loc_7095fc
loc_7095dd:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_70969c
cmp bx, 1
jne near ptr loc_70969c
loc_7095fc:
lea eax, [ecx + ecx*2]
shl eax, 2
fld dword ptr [eax + unk_c4b79c]
lea ecx, [ebp + ebp*2]
fsub dword ptr [esp + 06Ch]
shl ecx, 2
inc ebp
fmul st(0), st(1)
fld dword ptr [eax + unk_c4b7a0]
fsub dword ptr [esp + 070h]
fmul st(0), st(3)
fsubp st(1), st(0)
fstp st(2)
fstp st(0)
fabs
fld dword ptr [esp + 014h]
fabs
fadd st(0), st(1)
fdivp st(1), st(0)
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fld st(0)
fmul dword ptr [eax + unk_c4b6ac]
fld st(2)
fmul dword ptr ds:[unk_c4b6b8]
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b730]
fld st(0)
fmul dword ptr [eax + MAX_DISTANCE_PED_SHADOWS_SQR]
fld st(2)
fmul dword ptr ds:[unk_c4b6bc]
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b734]
fld st(1)
fmul dword ptr ds:[unk_c4b7a8]
fld st(1)
fmul dword ptr [eax + unk_c4b79c]
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b820]
fmul dword ptr [eax + unk_c4b7a0]
fxch st(1)
fmul dword ptr ds:[unk_c4b7ac]
faddp st(1), st(0)
fstp dword ptr [ecx + unk_c4b824]
jmp short loc_7096a0
loc_70969c:
fstp st(0)
fstp st(0)
loc_7096a0:
cmp ebp, 3
jl near ptr loc_709cb9
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ecx + 01Ch]
mov ecx, dword ptr [esp + 048h]
movsx edx, word ptr [eax + ecx*1]
add eax, ecx
movsx ecx, word ptr [eax + 2]
mov dword ptr [esp + 048h], edx
movsx edx, word ptr [eax + 4]
fild dword ptr [esp + 048h]
mov dword ptr [esp + 048h], ecx
xor ecx, ecx
cmp ebp, 4
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 078h]
fild dword ptr [esp + 048h]
mov dword ptr [esp + 048h], edx
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 07Ch]
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858bfc]
fld dword ptr [esp + 05Ch]
fmul st(0), st(1)
fld dword ptr [esp + 07Ch]
fmul dword ptr [esp + 058h]
faddp st(1), st(0)
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 054h]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
jl near ptr loc_7097a2
fld dword ptr ds:[fMinusOne]
mov edx, 3
fdiv st(0), st(1)
mov eax, offset unk_c4b828
loc_70972f:
fld dword ptr [esp + 07Ch]
add edx, 4
fmul dword ptr [eax - 4]
add ecx, 4
fld dword ptr [esp + 078h]
add eax, 030h
cmp edx, ebp
fmul dword ptr [eax - 038h]
faddp st(1), st(0)
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax - 030h]
fld dword ptr [esp + 07Ch]
fmul dword ptr [eax - 028h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax - 02Ch]
faddp st(1), st(0)
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax - 024h]
fld dword ptr [esp + 07Ch]
fmul dword ptr [eax - 01Ch]
fld dword ptr [esp + 078h]
fmul dword ptr [eax - 020h]
faddp st(1), st(0)
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax - 018h]
fld dword ptr [esp + 07Ch]
fmul dword ptr [eax - 010h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax - 014h]
faddp st(1), st(0)
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax - 0Ch]
jl short loc_70972f
fstp st(0)
loc_7097a2:
cmp ecx, ebp
jge short loc_7097df
fdivr dword ptr ds:[fMinusOne]
lea eax, [ecx + ecx*2]
mov edx, ebp
lea eax, [eax*4 + unk_c4b828]
sub edx, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_7097c0:
fld dword ptr [esp + 07Ch]
add eax, 0Ch
dec edx
fmul dword ptr [eax - 010h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax - 014h]
faddp st(1), st(0)
fsub dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax - 0Ch]
jne short loc_7097c0
loc_7097df:
test ebp, ebp
fstp st(0)
jle near ptr loc_7098db
mov edi, dword ptr [esp + 088h]
mov esi, offset unk_c4b824
mov dword ptr [esp + 03Ch], ebp
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_709800:
mov eax, dword ptr [esi - 4]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_709821
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_709821:
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, eax
jne short loc_70983d
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_70983d:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_70984a
lea ecx, [edi + 4]
loc_70984a:
fld dword ptr [eax + 010h]
fmul dword ptr [esi]
fld dword ptr [ebx]
fmul dword ptr [esi - 4]
faddp st(1), st(0)
fadd dword ptr [ecx]
fstp dword ptr [esi - 4]
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_709875
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_709875:
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, eax
jne short loc_709891
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_709891:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_70989e
lea ecx, [edi + 4]
loc_70989e:
fld dword ptr [eax + 014h]
fmul dword ptr [esi]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fadd dword ptr [ecx + 4]
fstp dword ptr [esi]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_7098bd
add eax, 030h
jmp short loc_7098c0
loc_7098bd:
lea eax, [edi + 4]
loc_7098c0:
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
fadd dword ptr [esi + 4]
add esi, 0Ch
dec eax
mov dword ptr [esp + 03Ch], eax
fstp dword ptr [esi - 8]
jne near ptr loc_709800
loc_7098db:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [edx + 018h]
mov ecx, dword ptr [esp + 050h]
mov dl, byte ptr [ecx + eax*1 + 7]
mov eax, dword ptr [esp + 0CCh]
mov byte ptr [eax], dl
mov eax, dword ptr [esp + 0C8h]
test eax, eax
je near ptr loc_70998c
mov ebx, dword ptr ds:[unk_c403d8]
test ebx, ebx
je near ptr loc_709cb9
test ebp, ebp
mov ecx, dword ptr [ebx + 054h]
lea eax, [ebx + 054h]
mov dword ptr ds:[unk_c403d8], ecx
mov ecx, dword ptr [esp + 0C8h]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov dword ptr [ecx], ebx
mov word ptr [ebx + 058h], bp
jle near ptr loc_709cb9
lea edi, [ebx + 061h]
xor esi, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_709940:
lea eax, [esi + unk_c4b820]
mov edx, dword ptr [eax]
lea ecx, [esi + ebx*1]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
fld dword ptr [esi + unk_c4b730]
fmul dword ptr ds:[unk_858a48]
call near ptr __ftol2
mov byte ptr [edi - 7], al
fld dword ptr [esi + unk_c4b734]
fmul dword ptr ds:[unk_858a48]
call near ptr __ftol2
add esi, 0Ch
mov byte ptr [edi], al
inc edi
dec ebp
jne short loc_709940
jmp near ptr loc_709cb9
loc_70998c:
mov ecx, dword ptr ds:[TempBufferIndicesStored]
mov eax, dword ptr ds:[TempBufferVerticesStored]
lea edi, [ebp + ebp*2 - 6]
lea edx, [ecx + edi*1]
cmp edx, 01000h
mov dword ptr [esp + 050h], edi
jl short loc_7099ed
test eax, eax
je short loc_7099de
push 1
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_7099de
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_7099de:
xor ecx, ecx
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], eax
loc_7099ed:
lea edx, [eax + ebp*1]
cmp edx, 0800h
jl short loc_709a3b
test eax, eax
je short loc_709a2c
push 1
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_709a2c
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_709a2c:
xor ecx, ecx
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], eax
loc_709a3b:
lea ebx, [eax + eax*8]
lea ecx, [ecx*2 + TempBufferRenderIndexList]
lea edx, [esp + 013h]
push edx
mov edx, dword ptr [esp + 0C0h]
mov dword ptr [esp + 040h], ecx
lea eax, [esp + 016h]
push eax
mov eax, dword ptr [esp + 0C0h]
lea ecx, [esp + 019h]
push ecx
mov ecx, dword ptr [esp + 0C0h]
push edx
mov edx, dword ptr [esp + 0DCh]
push eax
xor eax, eax
mov dword ptr ds:[_ZN12RenderBuffer17IndicesToBeStoredE], edi
mov dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE], ebp
mov al, byte ptr [edx]
push ecx
mov ecx, dword ptr [esp + 0E8h]
lea ebx, [ebx*4 + TempVertexBuffer]
mov dword ptr [esp + 060h], ebx
push eax
push ecx
call near ptr sub_707850
add esp, 020h
xor esi, esi
cmp ebp, 4
jl near ptr loc_709c0b
movsx edx, word ptr [esp + 0B0h]
movzx eax, byte ptr [esp + 011h]
movzx ecx, byte ptr [esp + 012h]
shl edx, 8
or edx, eax
movzx eax, byte ptr [esp + 013h]
shl edx, 8
or edx, ecx
shl edx, 8
or edx, eax
mov edi, 3
lea eax, [ebx + 01Ch]
xor ecx, ecx
loc_709ade:
fld dword ptr [esp + 0C4h]
mov ebx, dword ptr [ecx + unk_c4b820]
fmul dword ptr [ecx + unk_c4b730]
mov dword ptr [eax - 01Ch], ebx
mov ebx, dword ptr [ecx + unk_c4b824]
mov dword ptr [eax - 018h], ebx
fstp dword ptr [eax]
fld dword ptr [esp + 0C4h]
mov ebx, dword ptr [ecx + unk_c4b82c]
fmul dword ptr [ecx + unk_c4b734]
mov dword ptr [eax + 8], ebx
mov ebx, dword ptr [ecx + unk_c4b830]
mov dword ptr [eax + 0Ch], ebx
fstp dword ptr [eax + 4]
fld dword ptr [ecx + unk_c4b828]
mov ebx, dword ptr [ecx + unk_c4b838]
fadd dword ptr ds:[unk_859934]
mov dword ptr [eax + 02Ch], ebx
mov ebx, dword ptr [ecx + unk_c4b83c]
mov dword ptr [eax + 030h], ebx
fstp dword ptr [eax - 014h]
mov ebx, dword ptr [ecx + unk_c4b844]
fld dword ptr [esp + 0C4h]
mov dword ptr [eax + 050h], ebx
fmul dword ptr [ecx + unk_c4b73c]
mov ebx, dword ptr [ecx + unk_c4b848]
mov dword ptr [eax - 4], edx
mov dword ptr [eax + 020h], edx
fstp dword ptr [eax + 024h]
fld dword ptr [esp + 0C4h]
mov dword ptr [eax + 044h], edx
fmul dword ptr [ecx + unk_c4b740]
mov dword ptr [eax + 068h], edx
mov dword ptr [eax + 054h], ebx
add edi, 4
fstp dword ptr [eax + 028h]
fld dword ptr [ecx + unk_c4b834]
add esi, 4
fadd dword ptr ds:[unk_859934]
add ecx, 030h
add eax, 090h
cmp edi, ebp
fstp dword ptr [eax - 080h]
fld dword ptr [esp + 0C4h]
fmul dword ptr [ecx + unk_c4b718]
fstp dword ptr [eax - 048h]
fld dword ptr [esp + 0C4h]
fmul dword ptr [ecx + unk_c4b71c]
fstp dword ptr [eax - 044h]
fld dword ptr [ecx + unk_c4b810]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [eax - 05Ch]
fld dword ptr [esp + 0C4h]
fmul dword ptr [ecx + unk_c4b724]
fstp dword ptr [eax - 024h]
fld dword ptr [esp + 0C4h]
fmul dword ptr [ecx + unk_c4b728]
fstp dword ptr [eax - 020h]
fld dword ptr [ecx + unk_c4b81c]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [eax - 038h]
jl near ptr loc_709ade
mov edi, dword ptr [esp + 050h]
mov ebx, dword ptr [esp + 048h]
loc_709c0b:
cmp esi, ebp
jge near ptr loc_709c9c
movsx ecx, word ptr [esp + 0B0h]
movzx edx, byte ptr [esp + 011h]
movzx eax, byte ptr [esp + 012h]
shl ecx, 8
or ecx, edx
movzx edx, byte ptr [esp + 013h]
shl ecx, 8
or ecx, eax
shl ecx, 8
lea eax, [esi + esi*8]
or ecx, edx
lea edx, [ebx + eax*4 + 01Ch]
lea eax, [esi + esi*2]
shl eax, 2
sub ebp, esi
jmp short loc_709c50
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_709c50:
fld dword ptr [esp + 0C4h]
mov esi, dword ptr [eax + unk_c4b820]
fmul dword ptr [eax + unk_c4b730]
mov dword ptr [edx - 01Ch], esi
mov esi, dword ptr [eax + unk_c4b824]
mov dword ptr [edx - 4], ecx
fstp dword ptr [edx]
fld dword ptr [esp + 0C4h]
mov dword ptr [edx - 018h], esi
fmul dword ptr [eax + unk_c4b734]
add eax, 0Ch
add edx, 024h
dec ebp
fstp dword ptr [edx - 020h]
fld dword ptr [eax + unk_c4b81c]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [edx - 038h]
jne short loc_709c50
loc_709c9c:
test edi, edi
jle short loc_709cb4
mov ecx, edi
mov edi, dword ptr [esp + 03Ch]
shr ecx, 1
mov esi, offset unk_c403a8
rep movsd
adc ecx, ecx
db 066h,0F3h,0A5h ; rep movsw word ptr es:[edi], word ptr [esi]
loc_709cb4:
call near ptr _ZN12RenderBuffer11StopStoringEv
loc_709cb9:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 040h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 034h], eax
jl near ptr loc_708bf0
loc_709cce:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 044h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 038h], eax
jl near ptr loc_708b69
loc_709ce3:
pop edi
pop ebx
loc_709ce5:
pop esi
pop ebp
add esp, 074h
ret
db 090h,090h,090h,090h,090h
.text ends
end
