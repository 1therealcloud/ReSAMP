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
extern _ZN11CWaterLevel15AddWaveToResultEiiPfff:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN12RenderBuffer11StopStoringEv:near
extern _ZN12RenderBuffer17IndicesToBeStoredE:byte
extern _ZN12RenderBuffer18VerticesToBeStoredE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi:near
extern _ZN8CShadows26CastPlayerShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi:near
extern _ZN8CShadows26SetRenderModeForShadowTypeEh:near
extern _ZN8CShadows28CastRealTimeShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh:near
extern __ftol2:near
extern _ceil:near
extern _floor:near
extern fOne:byte
extern fZero:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858cc8:byte
extern unk_859934:byte
extern unk_c403dc:byte
extern unk_c40454:byte
extern unk_c4045c:byte
extern unk_c4045f:byte
extern unk_c40460:byte
extern unk_c40461:byte
extern unk_c40462:byte
public _ZN8CShadows19RenderStoredShadowsEb
public loc_70a9f5
public loc_70a9fe
public loc_70aa10
public loc_70aa60
public loc_70ab23
public loc_70ab2b
public loc_70ab73
public loc_70ab7b
public loc_70abc4
public loc_70abcc
public loc_70ac15
public loc_70ac1d
public loc_70ac31
public loc_70ac3f
public loc_70ac60
public loc_70ac82
public loc_70ac86
public loc_70ac9a
public loc_70aca8
public loc_70ad17
public loc_70ad76
public loc_70adbd
public loc_70addc
public loc_70adf1
public loc_70adf5
public loc_70ae16
public loc_70ae4f
public loc_70ae5b
public loc_70afb0
public loc_70b000
public loc_70b03f
public loc_70b04f
public loc_70b08e
public loc_70b09e
public loc_70b668
public loc_70b6af
public loc_70b6bd
public loc_70b6d8
.text segment byte public use32 'CODE'
_ZN8CShadows19RenderStoredShadowsEb:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0F0h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
xor ebx, ebx
push edi
push ebx
push 8
mov dword ptr ds:[TempBufferIndicesStored], ebx
mov dword ptr ds:[TempBufferVerticesStored], ebx
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 3
push 2
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 01Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
movzx ecx, word ptr ds:[unk_c403dc]
add esp, 040h
cmp ecx, ebx
jle short loc_70a9fe
mov eax, offset unk_c40462
mov edx, ecx
loc_70a9f5:
and byte ptr [eax], 0FDh
add eax, 034h
dec edx
jne short loc_70a9f5
loc_70a9fe:
xor edi, edi
cmp ecx, ebx
mov dword ptr [esp + 064h], edi
jle near ptr loc_70b6d8
xor ebp, ebp
mov edi, edi
loc_70aa10:
mov al, byte ptr [ebp + unk_c40462]
test al, 2
lea esi, [ebp + unk_c40454]
jne near ptr loc_70ae5b
xor edx, edx
mov dl, byte ptr [esi + 0Ah]
push edx
call near ptr _ZN8CShadows26SetRenderModeForShadowTypeEh
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
movzx eax, word ptr ds:[unk_c403dc]
add esp, 0Ch
cmp edi, eax
mov dword ptr [esp + 044h], edi
jge near ptr loc_70ae16
mov ebx, esi
mov dword ptr [esp + 038h], ebx
jmp short loc_70aa60
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_70aa60:
mov cl, byte ptr [esi + 0Ah]
cmp cl, byte ptr [ebx + 0Ah]
jne near ptr loc_70adf5
mov edx, dword ptr [esi]
cmp edx, dword ptr [ebx]
jne near ptr loc_70adf5
fld dword ptr [ebx - 010h]
lea edi, [ebx - 024h]
fabs
fld dword ptr [ebx - 018h]
fabs
fxch st(1)
fxch st(1)
mov eax, edi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ebx - 0Ch]
mov dword ptr [esp + 058h], ecx
fabs
fld dword ptr [ebx - 014h]
fabs
fxch st(1)
fxch st(1)
mov eax, dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
mov dword ptr [esp + 05Ch], edx
fsub st(0), st(2)
sub esp, 8
mov dword ptr [esp + 068h], eax
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 060h]
fadd st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 064h]
fsub st(0), st(1)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 064h]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_70ab23
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 050h], eax
jmp short loc_70ab2b
loc_70ab23:
mov dword ptr [esp + 050h], 0
loc_70ab2b:
fld dword ptr [esp + 028h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_70ab73
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 030h], eax
jmp short loc_70ab7b
loc_70ab73:
mov dword ptr [esp + 030h], 0
loc_70ab7b:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_70abc4
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 03Ch], eax
jmp short loc_70abcc
loc_70abc4:
mov dword ptr [esp + 03Ch], 077h
loc_70abcc:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_70ac15
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 034h], eax
jmp short loc_70ac1d
loc_70ac15:
mov dword ptr [esp + 034h], 077h
loc_70ac1d:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_70ac31
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_70ac3f
loc_70ac31:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_70ac3f:
mov ecx, dword ptr [esp + 030h]
cmp ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 014h], ecx
jg near ptr loc_70adf1
mov ebx, dword ptr [esp + 024h]
jmp short loc_70ac60
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_70ac60:
mov eax, dword ptr [esp + 050h]
cmp eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 030h], eax
jg near ptr loc_70addc
xor edx, edx
test ecx, ecx
setle dl
dec edx
and edx, ecx
mov dword ptr [esp + 024h], edx
jmp short loc_70ac86
loc_70ac82:
mov eax, dword ptr [esp + 030h]
loc_70ac86:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 077h
jl short loc_70ac9a
mov ecx, 077h
loc_70ac9a:
mov eax, dword ptr [esp + 024h]
cmp eax, 077h
jl short loc_70aca8
mov eax, 077h
loc_70aca8:
imul eax, eax, 078h
add eax, ecx
mov ecx, dword ptr [edi + 028h]
test ecx, ecx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
lea edx, [esp + 023h]
je short loc_70ad17
push edx
mov edx, dword ptr [edi + 01Ch]
push ecx
mov ecx, dword ptr [edi + 020h]
push 0
push ecx
push edx
xor ecx, ecx
mov cl, byte ptr [edi + 031h]
xor edx, edx
mov dl, byte ptr [edi + 030h]
push ecx
xor ecx, ecx
mov cl, byte ptr [edi + 02Fh]
push edx
xor edx, edx
mov dx, word ptr [edi + 02Ch]
push ecx
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [edi + 010h]
push edx
mov edx, dword ptr [edi + 0Ch]
push ecx
push edx
mov edx, dword ptr [esp + 050h]
lea ecx, [esp + 08Ch]
push ecx
mov ecx, dword ptr [esp + 050h]
push edx
mov edx, dword ptr [esp + 064h]
push ecx
push edx
push ebx
push eax
call near ptr _ZN8CShadows28CastRealTimeShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchP15CRealTimeShadowPh
jmp near ptr loc_70adbd
loc_70ad17:
test byte ptr [edi + 032h], 4
movzx ecx, byte ptr [esi + 0Ah]
push ecx
mov ecx, dword ptr [edi + 020h]
push edx
mov edx, dword ptr [edi + 01Ch]
push 0
push ecx
push edx
je short loc_70ad76
xor ecx, ecx
mov cl, byte ptr [edi + 031h]
xor edx, edx
mov dl, byte ptr [edi + 030h]
push ecx
xor ecx, ecx
mov cl, byte ptr [edi + 02Fh]
push edx
xor edx, edx
mov dx, word ptr [edi + 02Ch]
push ecx
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [edi + 010h]
push edx
mov edx, dword ptr [edi + 0Ch]
push ecx
push edx
mov edx, dword ptr [esp + 050h]
lea ecx, [esp + 08Ch]
push ecx
mov ecx, dword ptr [esp + 050h]
push edx
mov edx, dword ptr [esp + 064h]
push ecx
push edx
push ebx
push eax
call near ptr _ZN8CShadows26CastPlayerShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi
jmp short loc_70adbd
loc_70ad76:
xor ecx, ecx
mov cl, byte ptr [edi + 031h]
xor edx, edx
mov dl, byte ptr [edi + 030h]
push ecx
xor ecx, ecx
mov cl, byte ptr [edi + 02Fh]
push edx
xor edx, edx
mov dx, word ptr [edi + 02Ch]
push ecx
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [edi + 010h]
push edx
mov edx, dword ptr [edi + 0Ch]
push ecx
push edx
mov edx, dword ptr [esp + 050h]
lea ecx, [esp + 08Ch]
push ecx
mov ecx, dword ptr [esp + 050h]
push edx
mov edx, dword ptr [esp + 064h]
push ecx
push edx
push ebx
push eax
call near ptr _ZN8CShadows20CastShadowSectorListER8CPtrListffffP7CVectorffffshhhffPP10CPolyBunchPhi
loc_70adbd:
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 088h]
add esp, 04Ch
inc eax
cmp eax, ecx
mov dword ptr [esp + 030h], eax
jle near ptr loc_70ac82
mov ecx, dword ptr [esp + 014h]
loc_70addc:
mov eax, dword ptr [esp + 034h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
jle near ptr loc_70ac60
mov ebx, dword ptr [esp + 038h]
loc_70adf1:
or byte ptr [ebx + 0Eh], 2
loc_70adf5:
mov eax, dword ptr [esp + 044h]
movzx ecx, word ptr ds:[unk_c403dc]
inc eax
add ebx, 034h
cmp eax, ecx
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 038h], ebx
jl near ptr loc_70aa60
xor ebx, ebx
loc_70ae16:
mov eax, dword ptr ds:[TempBufferVerticesStored]
cmp eax, ebx
je short loc_70ae4f
push 1
push ebx
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70ae4f
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70ae4f:
mov dword ptr ds:[TempBufferIndicesStored], ebx
mov dword ptr ds:[TempBufferVerticesStored], ebx
loc_70ae5b:
test byte ptr [esi + 0Eh], 1
je near ptr loc_70b6bd
lea eax, [esp + 04Ch]
push eax
mov eax, dword ptr [esp + 064h]
lea ecx, [esp + 058h]
push ecx
mov ecx, dword ptr [esp + 064h]
lea edx, [esp + 050h]
push edx
mov edx, dword ptr [esp + 064h]
push eax
push ecx
push edx
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je near ptr loc_70b6bd
fld dword ptr [esp + 048h]
fcomp dword ptr [esi - 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_70b6bd
fld dword ptr [esi - 010h]
sub esp, 8
fabs
fld dword ptr [esi - 018h]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esi - 0Ch]
fabs
fld dword ptr [esi - 014h]
fabs
fxch st(1)
fxch st(1)
faddp st(1), st(0)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esi - 024h]
fsub dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi - 020h]
fsub dword ptr [esp + 04Ch]
mov edi, eax
shl edi, 1
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 040h]
fadd dword ptr [esi - 024h]
shl eax, 1
mov dword ptr [esp + 058h], eax
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _ceil
call near ptr __ftol2
fld dword ptr [esp + 04Ch]
fadd dword ptr [esi - 020h]
mov ebx, eax
shl ebx, 1
mov dword ptr [esp + 098h], ebx
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
fld dword ptr [esi - 014h]
fld dword ptr [esi - 018h]
shl eax, 1
fld st(1)
mov dword ptr [esp + 038h], eax
fmul st(0), st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 080h]
fstp st(0)
fstp st(0)
fld dword ptr [esi - 0Ch]
fld dword ptr [esi - 010h]
fld st(1)
fmul st(0), st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 044h]
fstp st(0)
fstp st(0)
xor edx, edx
xor ecx, ecx
cmp edi, ebx
mov dword ptr ds:[TempBufferIndicesStored], edx
mov dword ptr ds:[TempBufferVerticesStored], ecx
mov dword ptr [esp + 028h], edi
jg near ptr loc_70b6af
jmp short loc_70afb0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_70afb0:
mov eax, dword ptr [esp + 050h]
cmp eax, dword ptr [esp + 038h]
mov dword ptr [esp + 01Ch], eax
jg near ptr loc_70b668
fild dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
add eax, 2
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 024h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 044h]
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 080h]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 034h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_70b000:
lea eax, [edx + 6]
cmp eax, 01000h
jl short loc_70b04f
test ecx, ecx
je short loc_70b03f
push 1
push 0
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70b03f
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70b03f:
xor edx, edx
xor ecx, ecx
mov dword ptr ds:[TempBufferIndicesStored], edx
mov dword ptr ds:[TempBufferVerticesStored], ecx
loc_70b04f:
lea eax, [ecx + 4]
cmp eax, 0800h
jl short loc_70b09e
test ecx, ecx
je short loc_70b08e
push 1
push 0
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70b08e
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70b08e:
xor edx, edx
xor ecx, ecx
mov dword ptr ds:[TempBufferIndicesStored], edx
mov dword ptr ds:[TempBufferVerticesStored], ecx
loc_70b09e:
mov eax, dword ptr [esp + 04Ch]
push eax
mov eax, dword ptr [esp + 020h]
lea ebx, [edx*2 + TempBufferRenderIndexList]
mov edx, dword ptr [esp + 04Ch]
lea edi, [ecx + ecx*8]
mov ecx, dword ptr [esp + 058h]
push ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 034h], edx
lea edx, [esp + 034h]
push edx
push eax
push ecx
lea edi, [edi*4 + TempVertexBuffer]
mov dword ptr ds:[_ZN12RenderBuffer17IndicesToBeStoredE], 6
mov dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE], 4
call near ptr _ZN11CWaterLevel15AddWaveToResultEiiPfff
fld dword ptr [esi - 010h]
fld dword ptr [esi - 0Ch]
movsx ecx, word ptr [ebp + unk_c4045c]
fld dword ptr [esp + 038h]
mov edx, dword ptr [esi - 018h]
fild dword ptr [esp + 030h]
mov eax, dword ptr [esi - 014h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 0B4h], edx
fst dword ptr [esp + 02Ch]
mov dword ptr [esp + 0B8h], eax
fxch st(1)
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 0E4h]
fsub dword ptr [esi - 020h]
fld dword ptr [esi - 01Ch]
fchs
fld dword ptr [esp + 02Ch]
fld dword ptr [esp + 038h]
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 07Ch]
fsub dword ptr [esi - 020h]
fstp dword ptr [esp + 080h]
fld dword ptr [esi - 01Ch]
fchs
fstp dword ptr [esp + 084h]
fild dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
fxch st(1)
fmul st(0), st(2)
movzx ecx, byte ptr [ebp + unk_c40461]
fld dword ptr [esp + 0E4h]
xor edx, edx
fmul st(0), st(4)
mov dh, al
movzx eax, byte ptr [ebp + unk_c40460]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
mov dl, byte ptr [ebp + unk_c4045f]
fmul dword ptr [esp + 050h]
fadd dword ptr ds:[fOne]
shl edx, 8
fmul dword ptr ds:[unk_858b8c]
or edx, eax
shl edx, 8
or edx, ecx
fstp dword ptr [edi + 01Ch]
mov dword ptr [edi + 018h], edx
fstp st(0)
fstp st(0)
fld dword ptr [esp + 080h]
fmul dword ptr [esp + 0B8h]
fld dword ptr [esp + 07Ch]
fmul dword ptr [esp + 0B4h]
mov edx, dword ptr [esp + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 084h]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr ds:[fZero]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [edi], edx
mov edx, dword ptr [esp + 060h]
faddp st(1), st(0)
push edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [edi + 4], eax
mov eax, dword ptr [esp + 06Ch]
fmul dword ptr [esp + 048h]
push eax
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [edi + 020h]
fld dword ptr [esp + 048h]
mov dword ptr [esp + 048h], ecx
fadd dword ptr ds:[unk_859934]
lea ecx, [esp + 048h]
push ecx
push edx
push eax
fstp dword ptr [edi + 8]
call near ptr _ZN11CWaterLevel15AddWaveToResultEiiPfff
fld dword ptr [esi - 010h]
fld dword ptr [esi - 0Ch]
movsx eax, word ptr [ebp + unk_c4045c]
fld dword ptr [esp + 040h]
mov ecx, dword ptr [esi - 018h]
fld dword ptr [esp + 05Ch]
mov edx, dword ptr [esi - 014h]
fsub dword ptr [esi - 024h]
mov dword ptr [esp + 068h], eax
mov dword ptr [esp + 0E0h], ecx
mov dword ptr [esp + 0E4h], edx
fstp dword ptr [esp + 0110h]
fsub dword ptr [esi - 020h]
fld dword ptr [esi - 01Ch]
fchs
fld dword ptr [esp + 040h]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 09Ch]
fsub dword ptr [esi - 020h]
fstp dword ptr [esp + 0A0h]
fld dword ptr [esi - 01Ch]
fchs
fstp dword ptr [esp + 0A4h]
fild dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
fld dword ptr [esp + 0110h]
movzx edx, byte ptr [ebp + unk_c40460]
fmul st(0), st(4)
xor ecx, ecx
fxch st(2)
mov ch, al
fmul st(0), st(3)
movzx eax, byte ptr [ebp + unk_c40461]
faddp st(2), st(0)
fmul dword ptr ds:[fZero]
mov cl, byte ptr [ebp + unk_c4045f]
faddp st(1), st(0)
fmul dword ptr [esp + 064h]
fadd dword ptr ds:[fOne]
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
mov dword ptr [edi + 03Ch], ecx
fmul dword ptr ds:[unk_858b8c]
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 070h]
fstp dword ptr [edi + 040h]
mov dword ptr [edi + 024h], ecx
fstp st(0)
mov ecx, dword ptr [esp + 074h]
fstp st(0)
push ecx
fld dword ptr [esp + 0A0h]
mov dword ptr [edi + 028h], edx
fmul dword ptr [esp + 0E4h]
mov edx, dword ptr [esp + 080h]
fld dword ptr [esp + 0A4h]
push edx
fmul dword ptr [esp + 0ECh]
mov edx, dword ptr [esp + 058h]
lea ecx, [esp + 05Ch]
push ecx
faddp st(1), st(0)
fld dword ptr [esp + 0B0h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [edi + 044h]
fld dword ptr [esp + 060h]
mov dword ptr [esp + 060h], eax
mov eax, dword ptr [esp + 050h]
fadd dword ptr ds:[unk_859934]
add eax, 2
push eax
push edx
fstp dword ptr [edi + 02Ch]
mov dword ptr [esp + 058h], eax
call near ptr _ZN11CWaterLevel15AddWaveToResultEiiPfff
fld dword ptr [esi - 010h]
fld dword ptr [esi - 0Ch]
movsx edx, word ptr [ebp + unk_c4045c]
fld dword ptr [esp + 060h]
mov eax, dword ptr [esi - 018h]
fild dword ptr [esp + 058h]
mov ecx, dword ptr [esi - 014h]
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 0E8h], eax
fst dword ptr [esp + 054h]
mov dword ptr [esp + 0ECh], ecx
fxch st(1)
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 0118h]
fsub dword ptr [esi - 020h]
fld dword ptr [esi - 01Ch]
fchs
fld dword ptr [esp + 054h]
fld dword ptr [esp + 060h]
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 0C0h]
fsub dword ptr [esi - 020h]
fstp dword ptr [esp + 0C4h]
fld dword ptr [esi - 01Ch]
fchs
fstp dword ptr [esp + 0C8h]
fild dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
movzx edx, byte ptr [ebp + unk_c40460]
xor ecx, ecx
mov ch, al
mov cl, byte ptr [ebp + unk_c4045f]
shl ecx, 8
or ecx, edx
shl ecx, 8
fld dword ptr [esp + 0118h]
movzx eax, byte ptr [ebp + unk_c40461]
fmul st(0), st(4)
mov edx, dword ptr [esp + 054h]
fxch st(2)
or ecx, eax
fmul st(0), st(3)
mov eax, dword ptr [esp + 084h]
mov dword ptr [edi + 060h], ecx
mov ecx, dword ptr [esp + 060h]
faddp st(2), st(0)
mov dword ptr [edi + 048h], ecx
mov ecx, dword ptr [esp + 088h]
push ecx
fmul dword ptr ds:[fZero]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [edi + 04Ch], edx
mov edx, dword ptr [esp + 094h]
faddp st(1), st(0)
push edx
mov edx, dword ptr [esp + 058h]
fmul dword ptr [esp + 080h]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [edi + 064h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0C8h]
fmul dword ptr [esp + 0F0h]
fld dword ptr [esp + 0CCh]
fmul dword ptr [esp + 0F4h]
faddp st(1), st(0)
fld dword ptr [esp + 0D0h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [edi + 068h]
fld dword ptr [esp + 070h]
mov dword ptr [esp + 070h], eax
fadd dword ptr ds:[unk_859934]
lea eax, [esp + 070h]
push eax
push ecx
push edx
fstp dword ptr [edi + 050h]
call near ptr _ZN11CWaterLevel15AddWaveToResultEiiPfff
fld dword ptr [esi - 010h]
fld dword ptr [esi - 0Ch]
movsx edx, word ptr [ebp + unk_c4045c]
fld dword ptr [esp + 068h]
mov eax, dword ptr [esi - 018h]
fld dword ptr [esp + 084h]
mov ecx, dword ptr [esi - 014h]
fsub dword ptr [esi - 024h]
add esp, 050h
mov dword ptr [esp + 0C4h], eax
mov dword ptr [esp + 0C8h], ecx
fstp dword ptr [esp + 0F4h]
mov dword ptr [esp + 040h], edx
fsub dword ptr [esi - 020h]
fld dword ptr [esi - 01Ch]
fchs
fld dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
fsub dword ptr [esi - 024h]
fstp dword ptr [esp + 094h]
fsub dword ptr [esi - 020h]
fstp dword ptr [esp + 098h]
fld dword ptr [esi - 01Ch]
fchs
fstp dword ptr [esp + 09Ch]
fild dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858cc8]
call near ptr __ftol2
fld dword ptr [esp + 0F4h]
fmul st(0), st(4)
movzx edx, byte ptr [ebp + unk_c40460]
fxch st(2)
xor ecx, ecx
fmul st(0), st(3)
mov ch, al
movzx eax, byte ptr [ebp + unk_c40461]
faddp st(2), st(0)
mov word ptr [ebx], 0
mov word ptr [ebx + 8], 3
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
mov cl, byte ptr [ebp + unk_c4045f]
fmul dword ptr [esp + 03Ch]
fadd dword ptr ds:[fOne]
shl ecx, 8
or ecx, edx
fmul dword ptr ds:[unk_858b8c]
mov edx, dword ptr [esp + 018h]
shl ecx, 8
or ecx, eax
fstp dword ptr [edi + 088h]
mov dword ptr [edi + 084h], ecx
fstp st(0)
mov ecx, dword ptr [esp + 034h]
fstp st(0)
mov dword ptr [edi + 06Ch], ecx
fld dword ptr [esp + 094h]
mov eax, 1
fmul dword ptr [esp + 0C4h]
mov ecx, 2
fld dword ptr [esp + 098h]
mov dword ptr [edi + 070h], edx
fmul dword ptr [esp + 0C8h]
mov word ptr [ebx + 2], ax
mov word ptr [ebx + 4], cx
mov word ptr [ebx + 6], ax
faddp st(1), st(0)
mov word ptr [ebx + 0Ah], cx
fld dword ptr [esp + 09Ch]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fmul dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [edi + 08Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [edi + 074h]
call near ptr _ZN12RenderBuffer11StopStoringEv
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr ds:[TempBufferIndicesStored]
cmp eax, ecx
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 01Ch], eax
jle near ptr loc_70b000
mov ebx, dword ptr [esp + 090h]
loc_70b668:
mov eax, dword ptr [esp + 028h]
add eax, 2
cmp eax, ebx
mov dword ptr [esp + 028h], eax
jle near ptr loc_70afb0
test ecx, ecx
je short loc_70b6af
push 1
push 0
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70b6af
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70b6af:
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], eax
mov dword ptr ds:[TempBufferVerticesStored], eax
xor ebx, ebx
loc_70b6bd:
mov edi, dword ptr [esp + 064h]
movzx ecx, word ptr ds:[unk_c403dc]
inc edi
add ebp, 034h
cmp edi, ecx
mov dword ptr [esp + 064h], edi
jl near ptr loc_70aa10
loc_70b6d8:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 2
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
add esp, 028h
pop edi
mov word ptr ds:[unk_c403dc], bx
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
