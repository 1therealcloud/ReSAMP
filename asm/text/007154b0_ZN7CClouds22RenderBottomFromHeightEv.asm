.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN7CSprite16InitSpriteBufferEv:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN7CSprite26RenderBufferedOneXLUSpriteEfffffhhhsfh:near
extern _ZN8CWeather4WindE:byte
extern __ftol2:near
extern _texCloudmasked:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern sniperZoomValue:byte
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858970:byte
extern unk_858a20:byte
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c24:byte
extern unk_858c84:byte
extern unk_858ccc:byte
extern unk_858ce8:byte
extern unk_858f34:byte
extern unk_8594d8:byte
extern unk_859aa0:byte
extern unk_859ce0:byte
extern unk_859ce8:byte
extern unk_8d5658:byte
extern unk_8d57a0:byte
extern unk_8d5818:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b7c502:byte
extern unk_b7c504:byte
extern unk_b7c506:byte
extern unk_b7c538:byte
extern unk_c4b95a:byte
extern unk_c4b95c:byte
extern unk_c4b95e:byte
extern unk_c4b960:byte
extern unk_c4b962:byte
extern unk_c4d95c:byte
extern unk_c4d960:byte
extern unk_c4d970:byte
extern unk_c4d974:byte
extern unk_c4d978:byte
extern unk_c4d97c:byte
extern unk_c4d980:byte
extern unk_c4d984:byte
extern unk_c4d994:byte
extern unk_c4d998:byte
extern unk_c4d99c:byte
extern unk_c4d9a0:byte
extern unk_c4d9a4:byte
extern unk_c4d9a8:byte
extern unk_c4d9b8:byte
extern unk_c4d9bc:byte
extern unk_c4d9c0:byte
extern unk_c4d9c4:byte
extern unk_c4d9c8:byte
extern unk_c4d9cc:byte
extern unk_c4d9dc:byte
extern unk_c4d9e0:byte
extern unk_c4d9e4:byte
extern unk_c6e954:byte
public _ZN7CClouds22RenderBottomFromHeightEv
public loc_7154f8
public loc_715522
public loc_71554c
public loc_715567
public loc_715597
public loc_7155d1
public loc_7155d3
public loc_715693
public loc_7156c8
public loc_7156d0
public loc_7156ff
public loc_715707
public loc_715772
public loc_715779
public loc_7157ce
public loc_7157fb
public loc_715801
public loc_715819
public loc_715838
public loc_715842
public loc_71584b
public loc_715851
public loc_71585d
public loc_71587d
public loc_715888
public loc_715891
public loc_715898
public loc_7158b1
public loc_7158d0
public loc_7158da
public loc_7158e3
public loc_7158eb
public loc_7158f4
public loc_715914
public loc_71591f
public loc_715928
public loc_71592f
public loc_715965
public loc_715967
public loc_715afd
public loc_715b43
public loc_715b57
public loc_715b80
public loc_715b8c
public loc_715bb3
public loc_715c05
public loc_715c1b
public loc_715c4b
public loc_715c6b
public loc_715c76
public loc_715c7f
public loc_715c86
public loc_715cd7
public loc_715cf6
public loc_715d00
public loc_715d09
public loc_715d0f
public loc_715d1b
public loc_715d3b
public loc_715d46
public loc_715d4f
public loc_715d56
public loc_715d6f
public loc_715d8e
public loc_715d98
public loc_715da1
public loc_715da9
public loc_715db2
public loc_715dd2
public loc_715ddd
public loc_715de6
public loc_715ded
public loc_715e0a
public loc_715e17
public loc_715e3a
public loc_715e71
public loc_715e73
public loc_715ee7
public loc_715eef
public loc_715ef1
public loc_715efb
public loc_715f39
.text segment byte public use32 'CODE'
_ZN7CClouds22RenderBottomFromHeightEv:
sub esp, 044h
movzx eax, word ptr ds:[unk_b7c504]
movzx ecx, word ptr ds:[unk_b7c506]
push ebp
movzx ebp, word ptr ds:[unk_b7c502]
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 018h], ecx
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr ds:[g_blendDist_]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_7154f8
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_7154f8:
call near ptr __ftol2
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], eax
fmul dword ptr ds:[unk_858ce8]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_715522
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_715522:
call near ptr __ftol2
fild dword ptr [esp + 018h]
mov dword ptr [esp + 028h], eax
fmul dword ptr ds:[unk_858ce8]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_71554c
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_71554c:
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
mov dword ptr [esp + 02Ch], eax
lea eax, [ecx + 030h]
jne short loc_715567
mov eax, offset unk_b6f02c
loc_715567:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_859ce8]
fnstsw ax
test ah, 5
jnp near ptr loc_715f39
test ecx, ecx
mov dword ptr [esp + 8], 043200000h
mov dword ptr [esp + 014h], 0433E0000h
lea eax, [ecx + 030h]
jne short loc_715597
mov eax, offset unk_b6f02c
loc_715597:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858a20]
fsub dword ptr ds:[unk_85862c]
fmul dword ptr ds:[unk_858c24]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_7155d1
fld dword ptr ds:[unk_858970]
fadd st(0), st(1)
fstp dword ptr [esp + 8]
fadd dword ptr ds:[unk_858a20]
fstp dword ptr [esp + 014h]
jmp short loc_7155d3
loc_7155d1:
fstp st(0)
loc_7155d3:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr ds:[_RwEngineInstance]
fmul dword ptr ds:[_ZN8CWeather4WindE]
push ebx
push esi
push edi
fmul dword ptr ds:[unk_858c84]
push 0
push 8
fadd dword ptr ds:[unk_c6e954]
fstp dword ptr ds:[unk_c6e954]
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_texCloudmasked]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
fld dword ptr ds:[unk_b7c538]
add esp, 038h
call near ptr __ftol2
mov esi, eax
test esi, esi
mov dword ptr [esp + 018h], esi
je near ptr loc_715b57
fld dword ptr [esp + 020h]
mov ebx, dword ptr ds:[unk_b6f03c]
fsub dword ptr [esp + 014h]
xor esi, esi
xor edi, edi
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], edi
mov ebp, 1
loc_715693:
lea eax, [ebp + 5]
cdq
mov ecx, 050h
idiv ecx
test ebx, ebx
fld dword ptr [edx*4 + unk_8d5658]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_c6e954]
fstp dword ptr [esp + 02Ch]
je short loc_7156c8
lea edx, [ebx + 030h]
mov dword ptr [esp + 010h], edx
jmp short loc_7156d0
loc_7156c8:
mov dword ptr [esp + 010h], offset unk_b6f02c
loc_7156d0:
lea eax, [ebp - 1]
cdq
mov ecx, 050h
idiv ecx
test ebx, ebx
fld dword ptr [edx*4 + unk_8d5658]
mov edx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_8594d8]
fadd dword ptr [esp + 02Ch]
fsub dword ptr [edx]
je short loc_7156ff
lea eax, [ebx + 030h]
mov dword ptr [esp + 010h], eax
jmp short loc_715707
loc_7156ff:
mov dword ptr [esp + 010h], offset unk_b6f02c
loc_715707:
mov eax, ebp
cdq
mov ecx, 050h
idiv ecx
fld dword ptr [edx*4 + unk_8d5658]
mov edx, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_8594d8]
fadd dword ptr [esp + 02Ch]
fsub dword ptr [edx + 4]
fld st(1)
call near ptr __ftol2
and eax, 0FFFFFE00h
add eax, 0100h
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fsubr st(0), st(2)
fstp dword ptr [esp + 010h]
fld st(0)
call near ptr __ftol2
and eax, 0FFFFFE00h
add eax, 0100h
test ebx, ebx
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fsubr st(0), st(1)
fstp st(2)
fstp st(0)
je short loc_715772
lea eax, [ebx + 030h]
mov ecx, eax
jmp short loc_715779
loc_715772:
mov eax, offset unk_b6f02c
mov ecx, eax
loc_715779:
fld dword ptr [esp + 010h]
fadd dword ptr [ecx]
mov ecx, 050h
fstp dword ptr [esp + 03Ch]
fadd dword ptr [eax + 4]
lea eax, [ebp + 1]
mov dword ptr [esp + 02Ch], eax
cdq
idiv ecx
test ebx, ebx
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 04Ch], eax
fld st(0)
lea eax, [ebx + 030h]
fmul dword ptr [edx*4 + unk_8d5658]
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 048h], edx
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 050h], ecx
jne short loc_7157ce
mov eax, offset unk_b6f02c
loc_7157ce:
fld dword ptr [esp + 044h]
fsub dword ptr [eax + 8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_7157fb
fmul dword ptr ds:[unk_859ce0]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 018h]
call near ptr __ftol2
mov ecx, eax
jmp short loc_715801
loc_7157fb:
mov ecx, dword ptr [esp + 018h]
fstp st(0)
loc_715801:
test ecx, ecx
mov dword ptr [esp + 010h], ecx
jle near ptr loc_715afd
test ebx, ebx
lea eax, [ebx + 030h]
jne short loc_715819
mov eax, offset unk_b6f02c
loc_715819:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ebx + 030h]
jp short loc_715842
test ebx, ebx
jne short loc_715838
mov eax, offset unk_b6f02c
loc_715838:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fchs
jmp short loc_715851
loc_715842:
test ebx, ebx
jne short loc_71584b
mov eax, offset unk_b6f02c
loc_71584b:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
loc_715851:
test ebx, ebx
lea eax, [ebx + 030h]
jne short loc_71585d
mov eax, offset unk_b6f02c
loc_71585d:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ebx + 030h]
jp short loc_715888
test ebx, ebx
jne short loc_71587d
mov eax, offset unk_b6f02c
loc_71587d:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fchs
jmp short loc_715898
loc_715888:
test ebx, ebx
jne short loc_715891
mov eax, offset unk_b6f02c
loc_715891:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
loc_715898:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
lea eax, [ebx + 030h]
jne short loc_7158eb
test ebx, ebx
jne short loc_7158b1
mov eax, offset unk_b6f02c
loc_7158b1:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ebx + 030h]
jp short loc_7158da
test ebx, ebx
jne short loc_7158d0
mov eax, offset unk_b6f02c
loc_7158d0:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
fchs
jmp short loc_71592f
loc_7158da:
test ebx, ebx
jne short loc_7158e3
mov eax, offset unk_b6f02c
loc_7158e3:
fld dword ptr [eax]
fsub dword ptr [esp + 03Ch]
jmp short loc_71592f
loc_7158eb:
test ebx, ebx
jne short loc_7158f4
mov eax, offset unk_b6f02c
loc_7158f4:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ebx + 030h]
jp short loc_71591f
test ebx, ebx
jne short loc_715914
mov eax, offset unk_b6f02c
loc_715914:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
fchs
jmp short loc_71592f
loc_71591f:
test ebx, ebx
jne short loc_715928
mov eax, offset unk_b6f02c
loc_715928:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 040h]
loc_71592f:
fmul dword ptr ds:[unk_859aa0]
fcom dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_715965
fsub dword ptr ds:[unk_858f34]
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov ecx, eax
mov dword ptr [esp + 010h], ecx
jmp short loc_715967
loc_715965:
fstp st(0)
loc_715967:
test ecx, ecx
jle near ptr loc_715afd
lea eax, [ebp + 2]
cdq
mov ecx, 050h
idiv ecx
lea eax, [ebp + 3]
mov ebp, dword ptr [esp + 030h]
fld dword ptr [edx*4 + unk_8d5658]
cdq
idiv ecx
fmul dword ptr ds:[unk_858628]
fadd dword ptr ds:[unk_858b34]
mov ecx, dword ptr [esp + 010h]
lea eax, [edi + 2]
mov word ptr [esi*2 + TempBufferRenderIndexList], ax
shl ecx, 8
fld dword ptr [edx*4 + unk_8d5658]
lea edx, [edi + 1]
fmul dword ptr ds:[unk_858628]
mov word ptr [esi*2 + unk_c4b95a], dx
mov word ptr [esi*2 + unk_c4b95c], di
mov word ptr [esi*2 + unk_c4b95e], ax
fadd dword ptr ds:[unk_858b34]
lea eax, [edi + 3]
fld dword ptr [esp + 03Ch]
mov word ptr [esi*2 + unk_c4b960], ax
mov word ptr [esi*2 + unk_c4b962], dx
fsub st(0), st(2)
mov edx, ecx
or edx, ebp
mov ebp, dword ptr [esp + 034h]
shl edx, 8
or edx, ebp
mov ebp, dword ptr [esp + 038h]
shl edx, 8
or edx, ebp
lea eax, [edi + edi*8]
shl eax, 2
mov dword ptr [eax + unk_c4d970], edx
fst dword ptr [eax + TempVertexBuffer]
fld dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
fld st(2)
fadd st(0), st(1)
fstp dword ptr [eax + unk_c4d95c]
mov dword ptr [eax + unk_c4d960], edx
mov edx, dword ptr [esp + 01Ch]
fld st(3)
fadd dword ptr [esp + 03Ch]
or ecx, edx
mov edx, dword ptr [esp + 028h]
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 024h]
shl ecx, 8
or ecx, edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [eax + unk_c4d994], ecx
fstp dword ptr [eax + unk_c4d97c]
fld st(2)
fadd dword ptr [esp + 040h]
fstp dword ptr [eax + unk_c4d980]
mov dword ptr [eax + unk_c4d984], edx
mov dword ptr [eax + unk_c4d9b8], ecx
fxch st(1)
fstp dword ptr [eax + unk_c4d9a0]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d9a4]
mov dword ptr [eax + unk_c4d9a8], edx
fxch st(1)
mov dword ptr [eax + unk_c4d9dc], ecx
fadd dword ptr [esp + 03Ch]
mov ecx, edx
xor edx, edx
fstp dword ptr [eax + unk_c4d9c4]
fld dword ptr [esp + 040h]
fsub st(0), st(1)
fstp dword ptr [eax + unk_c4d9c8]
mov dword ptr [eax + unk_c4d9cc], ecx
mov dword ptr [eax + unk_c4d974], edx
fstp st(0)
mov dword ptr [eax + unk_c4d978], edx
mov dword ptr [eax + unk_c4d998], edx
mov ecx, 03F800000h
mov dword ptr [eax + unk_c4d99c], ecx
mov dword ptr [eax + unk_c4d9bc], ecx
add esi, 6
mov dword ptr [eax + unk_c4d9c0], edx
add edi, 4
mov dword ptr [eax + unk_c4d9e0], ecx
mov dword ptr [eax + unk_c4d9e4], ecx
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], edi
loc_715afd:
mov ebp, dword ptr [esp + 02Ch]
lea edx, [ebp - 1]
cmp edx, 01Ch
jl near ptr loc_715693
test esi, esi
fstp st(0)
je short loc_715b43
push 019h
push 0
push edi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_715b43
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_715b43:
mov esi, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 01Ch]
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], eax
mov dword ptr ds:[TempBufferVerticesStored], eax
loc_715b57:
call near ptr _ZN7CSprite16InitSpriteBufferEv
test esi, esi
jle near ptr loc_715efb
fld dword ptr [esp + 020h]
mov esi, dword ptr ds:[unk_b6f03c]
fsub dword ptr [esp + 014h]
xor ebx, ebx
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 030h]
loc_715b80:
test esi, esi
lea eax, [esi + 030h]
jne short loc_715b8c
mov eax, offset unk_b6f02c
loc_715b8c:
test esi, esi
fld dword ptr ds:[unk_c6e954]
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fadd dword ptr [ebx*4 + unk_8d5818]
fsub dword ptr [eax]
lea eax, [esi + 030h]
fstp dword ptr [esp + 010h]
jne short loc_715bb3
mov eax, offset unk_b6f02c
loc_715bb3:
fadd dword ptr [ebx*4 + unk_8d57a0]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 010h]
call near ptr __ftol2
and eax, 0FFFFFF00h
add eax, 080h
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld st(0)
call near ptr __ftol2
and eax, 0FFFFFF00h
add eax, 080h
test esi, esi
mov dword ptr [esp + 038h], eax
fisub dword ptr [esp + 038h]
lea eax, [esi + 030h]
jne short loc_715c05
mov eax, offset unk_b6f02c
loc_715c05:
test esi, esi
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
lea eax, [esi + 030h]
fstp dword ptr [esp + 048h]
jne short loc_715c1b
mov eax, offset unk_b6f02c
loc_715c1b:
fadd dword ptr [eax + 4]
mov eax, ebx
cdq
mov ecx, 050h
idiv ecx
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 034h]
test esi, esi
lea eax, [esi + 030h]
fmul dword ptr [edx*4 + unk_8d5658]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 050h]
jne short loc_715c4b
mov eax, offset unk_b6f02c
loc_715c4b:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [esi + 030h]
jp short loc_715c76
test esi, esi
jne short loc_715c6b
mov eax, offset unk_b6f02c
loc_715c6b:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 050h]
fchs
jmp short loc_715c86
loc_715c76:
test esi, esi
jne short loc_715c7f
mov eax, offset unk_b6f02c
loc_715c7f:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 050h]
loc_715c86:
fmul dword ptr ds:[unk_859ce0]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 030h]
call near ptr __ftol2
mov edi, eax
test edi, edi
mov dword ptr [esp + 010h], edi
jle near ptr loc_715ef1
lea eax, [ebx + 1]
cdq
mov ecx, 050h
idiv ecx
test esi, esi
lea eax, [esi + 030h]
fld dword ptr [edx*4 + unk_8d5658]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 02Ch]
jne short loc_715cd7
mov eax, offset unk_b6f02c
loc_715cd7:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [esi + 030h]
jp short loc_715d00
test esi, esi
jne short loc_715cf6
mov eax, offset unk_b6f02c
loc_715cf6:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
fchs
jmp short loc_715d0f
loc_715d00:
test esi, esi
jne short loc_715d09
mov eax, offset unk_b6f02c
loc_715d09:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
loc_715d0f:
test esi, esi
lea eax, [esi + 030h]
jne short loc_715d1b
mov eax, offset unk_b6f02c
loc_715d1b:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [esi + 030h]
jp short loc_715d46
test esi, esi
jne short loc_715d3b
mov eax, offset unk_b6f02c
loc_715d3b:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
fchs
jmp short loc_715d56
loc_715d46:
test esi, esi
jne short loc_715d4f
mov eax, offset unk_b6f02c
loc_715d4f:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
loc_715d56:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
lea eax, [esi + 030h]
jne short loc_715da9
test esi, esi
jne short loc_715d6f
mov eax, offset unk_b6f02c
loc_715d6f:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [esi + 030h]
jp short loc_715d98
test esi, esi
jne short loc_715d8e
mov eax, offset unk_b6f02c
loc_715d8e:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
fchs
jmp short loc_715ded
loc_715d98:
test esi, esi
jne short loc_715da1
mov eax, offset unk_b6f02c
loc_715da1:
fld dword ptr [eax]
fsub dword ptr [esp + 048h]
jmp short loc_715ded
loc_715da9:
test esi, esi
jne short loc_715db2
mov eax, offset unk_b6f02c
loc_715db2:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [esi + 030h]
jp short loc_715ddd
test esi, esi
jne short loc_715dd2
mov eax, offset unk_b6f02c
loc_715dd2:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
fchs
jmp short loc_715ded
loc_715ddd:
test esi, esi
jne short loc_715de6
mov eax, offset unk_b6f02c
loc_715de6:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 04Ch]
loc_715ded:
fmul dword ptr ds:[unk_858b88]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_715e0a
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_715e17
loc_715e0a:
fcom dword ptr ds:[unk_858f34]
fnstsw ax
test ah, 041h
jne short loc_715e3a
loc_715e17:
fld dword ptr ds:[unk_858f34]
fsubr st(0), st(1)
fmul dword ptr ds:[unk_858b90]
fsubr dword ptr ds:[fOne]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov edi, eax
mov dword ptr [esp + 010h], edi
loc_715e3a:
fcom dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne near ptr loc_715eef
fcom dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_715e71
fsub dword ptr ds:[g_blendDistInv_]
fimul dword ptr [esp + 010h]
fmul dword ptr ds:[g_blendDist_]
call near ptr __ftol2
mov edi, eax
jmp short loc_715e73
loc_715e71:
fstp st(0)
loc_715e73:
push 1
push 0
lea edx, [esp + 028h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 05Ch]
push edx
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je short loc_715ee7
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 024h]
fdiv dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
push edi
push ecx
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [esp]
fld dword ptr [esp + 028h]
push 0100h
fmul dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 050h]
push ecx
mov ecx, dword ptr [esp + 050h]
push ebp
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp]
push edx
push eax
push ecx
call near ptr _ZN7CSprite26RenderBufferedOneXLUSpriteEfffffhhhsfh
add esp, 02Ch
loc_715ee7:
mov esi, dword ptr ds:[unk_b6f03c]
jmp short loc_715ef1
loc_715eef:
fstp st(0)
loc_715ef1:
inc ebx
cmp ebx, 01Eh
jl near ptr loc_715b80
loc_715efb:
call near ptr _ZN7CSprite17FlushSpriteBufferEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
add esp, 020h
pop edi
pop esi
pop ebx
loc_715f39:
pop ebp
add esp, 044h
ret
db 090h,090h
.text ends
end
