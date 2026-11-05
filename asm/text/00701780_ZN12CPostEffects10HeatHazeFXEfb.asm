.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern _RwEngineInstance:byte
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RwRasterPopContextv:near
extern _Z18RwRasterRenderFastP8RwRasterii:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _Z19RwRasterPushContextP8RwRaster:near
extern _ZN12CPostEffects14HeatHazeFXInitEv:near
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects20m_HeatHazeFXSpeedMaxE:byte
extern _ZN12CPostEffects20m_HeatHazeFXSpeedMinE:byte
extern _ZN12CPostEffects21m_HeatHazeFXIntensityE:byte
extern _ZN12CPostEffects21m_HeatHazeFXScanSizeXE:byte
extern _ZN12CPostEffects21m_HeatHazeFXScanSizeYE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRandomShiftE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeXE:byte
extern _ZN12CPostEffects23m_HeatHazeFXRenderSizeYE:byte
extern _ZN12CPostEffects23m_bHeatHazeMaskModeTestE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN4Fx_c6RenderEP8RwCamerah:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _im2DRenderIndexedPrimitive:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_fx:byte
extern radiosityVertexBuffer:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_b6f97c:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c3f868:byte
extern unk_c3fb38:byte
extern unk_c3fe08:byte
extern unk_c4b94c:byte
extern unk_c4b94e:byte
extern unk_c4b952:byte
extern unk_c4b956:byte
extern unk_c4b95a:byte
extern unk_c4b95c:byte
extern unk_c4b95e:byte
extern unk_c4b960:byte
extern unk_c4b962:byte
extern unk_c5f95c:byte
extern unk_c5f960:byte
extern unk_c5f964:byte
extern unk_c5f968:byte
extern unk_c5f96c:byte
extern unk_c5f970:byte
extern unk_c5f974:byte
extern unk_c5f978:byte
extern unk_c5f97c:byte
extern unk_c5f980:byte
extern unk_c5f984:byte
extern unk_c5f988:byte
extern unk_c5f98c:byte
extern unk_c5f990:byte
extern unk_c5f994:byte
extern unk_c5f998:byte
extern unk_c5f99c:byte
extern unk_c5f9a0:byte
extern unk_c5f9a4:byte
extern unk_c5f9a8:byte
extern unk_c5f9ac:byte
extern unk_c5f9b0:byte
extern unk_c5f9b4:byte
extern unk_c5f9b8:byte
extern unk_c5f9bc:byte
extern unk_c5f9c0:byte
extern unk_c5f9c4:byte
public _ZN12CPostEffects10HeatHazeFXEfb
public loc_70179b
public loc_70184c
public loc_70184e
public loc_70188f
public loc_7018a8
public loc_7018b1
public loc_7018cc
public loc_7018e5
public loc_70199f
public loc_701a63
public loc_701a70
public loc_701b33
public loc_701b51
public loc_701b6c
public loc_701b8a
public loc_701ba7
public loc_701e6a
public loc_701e84
public loc_701fbf
public loc_701ff1
public loc_70206e
.text segment byte public use32 'CODE'
_ZN12CPostEffects10HeatHazeFXEfb:
sub esp, 034h
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
cmp dword ptr [ecx + 014h], 010h
mov byte ptr [esp + 3], 1
jne short loc_70179b
mov byte ptr [esp + 3], 0
loc_70179b:
mov cl, byte ptr [esp + 03Ch]
test cl, cl
push ebx
push ebp
push esi
push edi
je near ptr loc_7018a8
push 2
lea edx, [esp + 050h]
push edx
push eax
mov byte ptr [esp + 058h], 0
mov byte ptr [esp + 059h], 0
mov byte ptr [esp + 05Ah], 0
mov byte ptr [esp + 05Bh], 0
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [ecx + 020h]
mov al, byte ptr [esp + 02Fh]
add esp, 01Ch
test al, al
je short loc_70184c
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 015h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 016h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 017h
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 018h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
xor ebx, ebx
push ebx
push 01Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 8
push 019h
call dword ptr [ecx + 020h]
add esp, 030h
jmp short loc_70184e
loc_70184c:
xor ebx, ebx
loc_70184e:
fild dword ptr ds:[unk_c17048]
push ebx
push 0FFh
push ebx
push ebx
push ebx
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push ebx
push ebx
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
mov al, byte ptr [esp + 037h]
add esp, 024h
test al, al
je short loc_70188f
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 01Ah
call dword ptr [edx + 020h]
add esp, 8
loc_70188f:
mov eax, dword ptr ds:[unk_b6f97c]
push 1
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c6RenderEP8RwCamerah
call near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
jmp short loc_7018b1
loc_7018a8:
mov byte ptr ds:[_ZN12CPostEffects23m_bHeatHazeMaskModeTestE], 0
xor ebx, ebx
loc_7018b1:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7018cc
mov dword ptr [esp + 048h], 0
jmp short loc_7018e5
loc_7018cc:
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_7018e5
mov dword ptr [esp + 048h], 03F800000h
loc_7018e5:
call near ptr _ZN12CPostEffects14HeatHazeFXInitEv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
push eax
call near ptr _Z19RwRasterPushContextP8RwRaster
mov ecx, dword ptr ds:[Camera]
mov edx, dword ptr [ecx + 060h]
push ebx
push ebx
push edx
call near ptr _Z18RwRasterRenderFastP8RwRasterii
call near ptr _Z18RwRasterPopContextv
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Eh
mov dword ptr ds:[TempBufferVerticesStored], ebx
mov dword ptr ds:[TempBufferIndicesStored], ebx
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
fild dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXIntensityE]
add esp, 030h
fmul dword ptr [esp + 048h]
call near ptr __ftol2
mov edi, eax
mov al, byte ptr [esp + 013h]
test al, al
mov dword ptr ds:[TempBufferVerticesStored], ebx
je short loc_70199f
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 018h
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 01Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 3
push 019h
call dword ptr [edx + 020h]
add esp, 018h
loc_70199f:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov al, byte ptr ds:[_ZN12CPostEffects23m_bHeatHazeMaskModeTestE]
add esp, 030h
test al, al
jne near ptr loc_701e84
mov ecx, dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeXE]
mov eax, dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeXE]
mov ebp, dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRenderSizeYE]
mov esi, dword ptr ds:[_ZN12CPostEffects21m_HeatHazeFXScanSizeYE]
mov ebx, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 028h], eax
sub eax, ecx
cdq
sub eax, edx
mov dword ptr [esp + 034h], ecx
mov ecx, eax
mov eax, ebp
sub eax, esi
cdq
sub eax, edx
shl edi, 018h
or edi, 0FFFFFFh
mov edx, eax
sar ecx, 1
sar edx, 1
mov dword ptr [esp + 038h], esi
mov esi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov dword ptr [esp + 030h], ebp
mov dword ptr [esp + 040h], edi
mov edi, dword ptr ds:[TempBufferIndicesStored]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
xor ebp, ebp
jmp short loc_701a70
loc_701a63:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
jmp short loc_701a70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_701a70:
mov eax, dword ptr [ebp + unk_c3fe08]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [ebp + unk_c3fb38]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 014h]
sub eax, ecx
mov ecx, dword ptr [esp + 018h]
sub ecx, edx
mov edx, dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE]
test edx, edx
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 048h], ecx
jle near ptr loc_701b33
mov esi, edx
mov edi, edx
neg esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
sub edi, esi
mov dword ptr [esp + 02Ch], edi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 02Ch]
call near ptr __ftol2
add eax, esi
mov esi, dword ptr [esp + 04Ch]
add esi, eax
mov eax, dword ptr ds:[_ZN12CPostEffects23m_HeatHazeFXRandomShiftE]
mov dword ptr [esp + 04Ch], esi
mov esi, eax
neg eax
mov edi, eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
sub esi, edi
mov dword ptr [esp + 02Ch], esi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 02Ch]
call near ptr __ftol2
mov ecx, dword ptr [esp + 048h]
mov esi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov ebx, dword ptr ds:[TempBufferVerticesStored]
add eax, edi
mov edi, dword ptr ds:[TempBufferIndicesStored]
add ecx, eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 048h], ecx
loc_701b33:
test eax, eax
jge short loc_701b51
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 01Ch]
add eax, edx
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 04Ch]
loc_701b51:
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 03Ch], edx
sub edx, dword ptr [esp + 028h]
cmp eax, edx
jle short loc_701b6c
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 04Ch], edx
sub dword ptr [esp + 014h], eax
loc_701b6c:
test ecx, ecx
jge short loc_701b8a
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
add eax, ecx
mov dword ptr [esp + 048h], 0
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 018h], eax
loc_701b8a:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 02Ch], eax
sub eax, edx
cmp ecx, eax
jle short loc_701ba7
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 048h], eax
sub dword ptr [esp + 018h], edx
loc_701ba7:
fild dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, ebx
imul eax, eax, 01Ch
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 02Ch]
fdivr dword ptr [esp + 024h]
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 03Ch]
fdivr dword ptr [esp + 02Ch]
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
fild dword ptr [esp + 04Ch]
fst dword ptr [eax + radiosityVertexBuffer]
fild dword ptr [esp + 048h]
fst dword ptr [eax + unk_c5f95c]
mov edx, dword ptr [ecx + 018h]
mov ecx, dword ptr ds:[Camera]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f960], edx
fdiv dword ptr [ecx + 080h]
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 014h]
add ecx, edx
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 028h]
add edx, ecx
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr ds:[_RwEngineInstance]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esi + 010h]
fdivr dword ptr [esp + 024h]
fild dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
fild dword ptr [esi + 0Ch]
fdivr dword ptr [esp + 024h]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 04Ch]
fst dword ptr [esp + 03Ch]
fstp dword ptr [eax + unk_c5f974]
fstp dword ptr [eax + unk_c5f978]
mov ecx, dword ptr [edx + 018h]
mov edx, dword ptr ds:[Camera]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f97c], ecx
fdiv dword ptr [edx + 080h]
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 018h]
add ecx, edx
mov dword ptr [esp + 04Ch], ecx
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 030h]
add ecx, edx
mov dword ptr [esp + 048h], ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
fstp dword ptr [eax + unk_c5f980]
fild dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fild dword ptr [esi + 010h]
fdivr dword ptr [esp + 04Ch]
fild dword ptr [esi + 0Ch]
fdivr dword ptr [esp + 02Ch]
fstp dword ptr [eax + unk_c5f9a4]
fstp dword ptr [eax + unk_c5f9a8]
fstp dword ptr [eax + unk_c5f990]
fild dword ptr [esp + 048h]
fst dword ptr [eax + unk_c5f994]
mov edx, dword ptr [ecx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f998], edx
mov edx, dword ptr ds:[Camera]
fdiv dword ptr [edx + 080h]
fstp dword ptr [eax + unk_c5f99c]
fild dword ptr [esi + 010h]
fdivr dword ptr [esp + 04Ch]
fild dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 03Ch]
add edi, 6
fdivr dword ptr [esp + 024h]
fstp dword ptr [eax + unk_c5f9c0]
fstp dword ptr [eax + unk_c5f9c4]
mov dword ptr [eax + unk_c5f9ac], edx
mov edx, dword ptr ds:[Camera]
fstp dword ptr [eax + unk_c5f9b0]
mov ecx, dword ptr [ecx + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f9b4], ecx
fdiv dword ptr [edx + 080h]
mov ecx, dword ptr [esp + 040h]
mov word ptr [edi*2 + unk_c4b94c], bx
mov dword ptr ds:[TempBufferIndicesStored], edi
fstp dword ptr [eax + unk_c5f9b8]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [eax + unk_c5f968], ecx
fimul dword ptr [ebp + unk_c3f868]
mov dword ptr [eax + unk_c5f984], ecx
mov dword ptr [eax + unk_c5f9a0], ecx
mov dword ptr [eax + unk_c5f9bc], ecx
lea eax, [ebx + 2]
mov word ptr [edi*2 + unk_c4b94e], ax
lea ecx, [ebx + 1]
mov word ptr [edi*2 + TempBufferVerticesStored], cx
mov word ptr [edi*2 + unk_c4b952], cx
mov word ptr [edi*2 + TempBufferIndicesStored], ax
lea eax, [ebx + 3]
mov word ptr [edi*2 + unk_c4b956], ax
add ebx, 4
mov dword ptr ds:[TempBufferVerticesStored], ebx
call near ptr __ftol2
sub dword ptr [ebp + unk_c3fb38], eax
jns near ptr loc_701e6a
mov ecx, dword ptr [esi + 0Ch]
sub ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 048h], ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 04Ch], eax
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 048h]
call near ptr __ftol2
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov ecx, dword ptr [esp + 038h]
mov esi, dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMaxE]
mov edi, dword ptr ds:[_ZN12CPostEffects20m_HeatHazeFXSpeedMinE]
mov dword ptr [ebp + unk_c3fe08], eax
mov eax, dword ptr [edx + 010h]
sub eax, ecx
mov dword ptr [ebp + unk_c3fb38], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 04Ch], eax
fild dword ptr [esp + 04Ch]
sub esi, edi
mov dword ptr [esp + 04Ch], esi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 04Ch]
call near ptr __ftol2
mov esi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov ebx, dword ptr ds:[TempBufferVerticesStored]
add eax, edi
mov edi, dword ptr ds:[TempBufferIndicesStored]
mov dword ptr [ebp + unk_c3f868], eax
loc_701e6a:
add ebp, 4
cmp ebp, 02D0h
jl near ptr loc_701a63
mov ebp, dword ptr ds:[_RwEngineInstance]
jmp near ptr loc_701fbf
loc_701e84:
mov ecx, dword ptr ds:[TempBufferVerticesStored]
fld dword ptr ds:[fOne]
mov ebp, dword ptr ds:[_RwEngineInstance]
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov edx, dword ptr [ebp + 018h]
mov dword ptr [eax + unk_c5f960], edx
mov edx, dword ptr ds:[Camera]
mov esi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
shl edi, 018h
fdiv dword ptr [edx + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esi + 0Ch]
fstp dword ptr [eax + unk_c5f974]
mov dword ptr [eax + unk_c5f978], ebx
mov ebx, dword ptr [ebp + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f97c], ebx
fdiv dword ptr [edx + 080h]
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f990], 0
fild dword ptr [esi + 010h]
fstp dword ptr [eax + unk_c5f994]
mov ebx, dword ptr [ebp + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f998], ebx
fdiv dword ptr [edx + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esi + 0Ch]
fstp dword ptr [eax + unk_c5f9ac]
fild dword ptr [esi + 010h]
fstp dword ptr [eax + unk_c5f9b0]
mov ebx, dword ptr [ebp + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f9b4], ebx
fdiv dword ptr [edx + 080h]
mov edx, edi
or edx, 0FF0000h
lea edi, [ecx + 1]
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
mov dword ptr [eax + unk_c5f9a0], edx
mov dword ptr [eax + unk_c5f9bc], edx
mov eax, dword ptr ds:[TempBufferIndicesStored]
mov word ptr [eax*2 + TempBufferRenderIndexList], cx
lea edx, [ecx + 2]
mov word ptr [eax*2 + unk_c4b95a], dx
mov word ptr [eax*2 + unk_c4b95c], di
mov word ptr [eax*2 + unk_c4b95e], di
mov word ptr [eax*2 + unk_c4b960], dx
lea edx, [ecx + 3]
add ecx, 4
mov word ptr [eax*2 + unk_c4b962], dx
add eax, 6
mov dword ptr ds:[TempBufferVerticesStored], ecx
mov dword ptr ds:[TempBufferIndicesStored], eax
loc_701fbf:
push esi
push 1
call dword ptr [ebp + 020h]
mov eax, dword ptr ds:[TempBufferVerticesStored]
add esp, 8
test eax, eax
pop edi
pop esi
pop ebp
pop ebx
je short loc_701ff1
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push eax
push offset radiosityVertexBuffer
push 3
call near ptr _im2DRenderIndexedPrimitive
add esp, 014h
loc_701ff1:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
mov dword ptr ds:[TempBufferVerticesStored], 0
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov al, byte ptr [esp + 03Bh]
add esp, 038h
test al, al
je short loc_70206e
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 015h
call dword ptr [eax + 020h]
add esp, 8
loc_70206e:
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
