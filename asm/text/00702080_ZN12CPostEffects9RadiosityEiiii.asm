.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TempBufferVerticesStored:byte
extern _RwEngineInstance:byte
extern _ZN12CPostEffects17m_bRadiosityDebugE:byte
extern _ZN12CPostEffects18m_RadiosityPixelsXE:byte
extern _ZN12CPostEffects18m_RadiosityPixelsYE:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects24m_bRadiosityLinearFilterE:byte
extern _ZN12CPostEffects25m_bRadiosityStripCopyModeE:byte
extern _ZN12CPostEffects28m_RadiosityFilterUCorrectionE:byte
extern _ZN12CPostEffects28m_RadiosityFilterVCorrectionE:byte
extern _im2DRenderPrimitive:near
extern fOne:byte
extern radiosityVertexBuffer:byte
extern unk_c17044:byte
extern unk_c17048:byte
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
public _ZN12CPostEffects9RadiosityEiiii
public loc_702172
public loc_702184
public loc_702205
public loc_70256f
public loc_702590
public loc_702671
public loc_702748
public loc_702765
public loc_702771
public loc_7027d3
public loc_702859
public loc_70286f
public loc_7028fb
public loc_702911
public loc_70299d
public loc_7029b3
public loc_702a38
public loc_702a7b
public loc_702aa0
public loc_702b1a
public loc_702b21
public loc_702b4a
public loc_702b85
public loc_702dbb
public loc_702de4
public loc_702e71
public loc_702e79
public loc_702e90
.text segment byte public use32 'CODE'
_ZN12CPostEffects9RadiosityEiiii:
sub esp, 014h
mov eax, dword ptr ds:[_ZN12CPostEffects18m_RadiosityPixelsYE]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN12CPostEffects18m_RadiosityPixelsXE]
push 1
push 9
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 010h], eax
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
xor ebx, ebx
push ebx
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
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
push ebx
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
fld dword ptr ds:[fOne]
mov al, byte ptr ds:[_ZN12CPostEffects25m_bRadiosityStripCopyModeE]
add esp, 040h
db 03Ah,0C3h ; cmp al, bl
mov eax, dword ptr ds:[Camera]
mov dword ptr ds:[TempBufferVerticesStored], ebx
mov dword ptr ds:[unk_c5f960], ebx
mov dword ptr ds:[unk_c5f95c], ebx
mov dword ptr ds:[radiosityVertexBuffer], ebx
mov dword ptr ds:[unk_c5f970], ebx
mov dword ptr ds:[unk_c5f96c], ebx
fdiv dword ptr [eax + 080h]
mov dword ptr ds:[unk_c5f97c], ebx
mov dword ptr ds:[unk_c5f98c], 03F800000h
mov dword ptr ds:[unk_c5f988], 03F800000h
fstp dword ptr ds:[unk_c5f964]
jne short loc_702172
fild dword ptr [esp + 014h]
fstp dword ptr ds:[unk_c5f974]
fild dword ptr [esp + 8]
jmp short loc_702184
loc_702172:
fild dword ptr ds:[unk_c17044]
fstp dword ptr ds:[unk_c5f974]
fild dword ptr ds:[unk_c17048]
loc_702184:
fstp dword ptr ds:[unk_c5f978]
mov ecx, dword ptr ds:[_RwEngineInstance]
fld dword ptr ds:[fOne]
push esi
fdiv dword ptr [eax + 080h]
push edi
push 1
push 6
mov dword ptr ds:[TempBufferVerticesStored], ebx
fstp dword ptr ds:[unk_c5f980]
call dword ptr [ecx + 020h]
mov esi, dword ptr [esp + 034h]
add esp, 8
cmp esi, ebx
jle near ptr loc_702671
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
mov ecx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov edi, dword ptr ds:[Camera]
xor eax, eax
add esp, 8
cmp esi, 4
mov esi, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 014h], eax
jl near ptr loc_70256f
fild dword ptr ds:[_ZN12CPostEffects28m_RadiosityFilterVCorrectionE]
mov dword ptr [esp + 020h], 3
fild dword ptr ds:[_ZN12CPostEffects28m_RadiosityFilterUCorrectionE]
loc_702205:
fild dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
mov eax, ebp
fdivr st(0), st(2)
cdq
sub eax, edx
mov dword ptr [esp + 01Ch], ebp
mov ebp, eax
mov eax, dword ptr [esp + 010h]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
mov eax, esi
sar ebp, 1
lea edx, [ebp + 1]
add esi, 2
fild dword ptr [ecx + 0Ch]
imul eax, eax, 01Ch
fdivr st(0), st(2)
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [edi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 018h]
fidiv dword ptr [ecx + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 010h]
inc edx
fidiv dword ptr [ecx + 0Ch]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
or edx, 0FFFFFFFFh
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ebp
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], esi
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
fild dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
fdivr st(0), st(2)
mov eax, ebp
cdq
sub eax, edx
mov ebp, eax
mov eax, dword ptr [esp + 010h]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
mov eax, esi
sar ebp, 1
fild dword ptr [ecx + 0Ch]
imul eax, eax, 01Ch
fdivr st(0), st(2)
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], ebx
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [edi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 018h]
lea edx, [ebp + 1]
add esi, 2
fidiv dword ptr [ecx + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 010h]
inc edx
fidiv dword ptr [ecx + 0Ch]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
or edx, 0FFFFFFFFh
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ebp
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], esi
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
fild dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
fdivr st(0), st(2)
mov eax, ebp
cdq
sub eax, edx
mov ebp, eax
mov eax, dword ptr [esp + 010h]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
mov eax, esi
sar ebp, 1
lea edx, [ebp + 1]
fild dword ptr [ecx + 0Ch]
imul eax, eax, 01Ch
fdivr st(0), st(2)
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], ebx
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [edi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 018h]
fidiv dword ptr [ecx + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 010h]
inc edx
fidiv dword ptr [ecx + 0Ch]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
or edx, 0FFFFFFFFh
add esi, 2
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ebp
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], esi
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
fild dword ptr [ecx + 010h]
mov eax, ebp
cdq
sub eax, edx
fdivr st(0), st(2)
sar eax, 1
mov ebp, eax
mov eax, dword ptr [esp + 010h]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
mov eax, esi
lea edx, [ebp + 1]
add esi, 2
fild dword ptr [ecx + 0Ch]
imul eax, eax, 01Ch
fdivr st(0), st(2)
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], ebx
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [edi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 018h]
fidiv dword ptr [ecx + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 010h]
inc edx
fidiv dword ptr [ecx + 0Ch]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
or edx, 0FFFFFFFFh
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 01Ch]
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], esi
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 02Ch]
add eax, 4
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 020h]
add eax, 4
cmp eax, edx
mov dword ptr [esp + 020h], eax
jl near ptr loc_702205
mov eax, dword ptr [esp + 014h]
fstp st(0)
mov dword ptr [esp + 01Ch], ebp
fstp st(0)
loc_70256f:
mov edx, dword ptr [esp + 02Ch]
cmp eax, edx
jge near ptr loc_702671
fild dword ptr ds:[_ZN12CPostEffects28m_RadiosityFilterVCorrectionE]
sub edx, eax
fild dword ptr ds:[_ZN12CPostEffects28m_RadiosityFilterUCorrectionE]
mov dword ptr [esp + 02Ch], edx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_702590:
fild dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
mov eax, ebp
fdivr st(0), st(2)
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 01Ch], ebp
mov ebp, eax
mov eax, dword ptr [esp + 010h]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 010h], eax
mov eax, esi
lea edx, [ebp + 1]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esp + 010h]
add esi, 2
fild dword ptr [ecx + 0Ch]
imul eax, eax, 01Ch
fdivr st(0), st(2)
inc edx
fstp dword ptr [eax + unk_c5f96c]
fstp dword ptr [eax + unk_c5f970]
mov dword ptr [eax + radiosityVertexBuffer], ebx
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [edi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 018h]
fidiv dword ptr [ecx + 010h]
fild dword ptr [esp + 01Ch]
fidiv dword ptr [ecx + 0Ch]
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], edx
or edx, 0FFFFFFFFh
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 020h]
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], esi
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
dec dword ptr [esp + 02Ch]
jne near ptr loc_702590
fstp st(0)
mov dword ptr [esp + 01Ch], ebp
fstp st(0)
loc_702671:
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
fld dword ptr ds:[fOne]
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov edx, dword ptr ds:[Camera]
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
mov esi, dword ptr [esp + 020h]
fdiv dword ptr [edx + 080h]
add esp, 010h
inc ebp
mov dword ptr [esp + 02Ch], ebp
inc esi
add ecx, 2
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], esi
mov esi, dword ptr [esp + 028h]
fstp dword ptr [eax + unk_c5f974]
fild dword ptr [esp + 02Ch]
fstp dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [edx + 080h]
mov edx, esi
or edx, 0FFFF8000h
shl edx, 8
or edx, esi
shl edx, 8
or edx, esi
mov esi, dword ptr [esp + 030h]
cmp esi, ebx
mov dword ptr ds:[TempBufferVerticesStored], ecx
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edx
mov dword ptr [eax + unk_c5f984], edx
jle near ptr loc_702e79
cmp ecx, 2
jle short loc_702748
push ecx
push offset radiosityVertexBuffer
push 4
call near ptr _im2DRenderPrimitive
add esp, 0Ch
loc_702748:
cmp byte ptr ds:[_ZN12CPostEffects24m_bRadiosityLinearFilterE], bl
mov dword ptr ds:[TempBufferVerticesStored], ebx
je short loc_702765
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
jmp short loc_702771
loc_702765:
mov eax, dword ptr ds:[_RwEngineInstance]
push 3
push 9
call dword ptr [eax + 020h]
loc_702771:
mov ecx, dword ptr ds:[unk_c17044]
mov al, byte ptr ds:[_ZN12CPostEffects25m_bRadiosityStripCopyModeE]
mov edx, dword ptr ds:[unk_c17048]
add esp, 8
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr ds:[TempBufferVerticesStored]
mov dword ptr [esp + 020h], edx
jne near ptr loc_702b4a
mov edi, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov ebp, dword ptr ds:[Camera]
mov al, byte ptr ds:[_ZN12CPostEffects17m_bRadiosityDebugE]
xor edx, edx
cmp esi, 4
mov dword ptr [esp + 014h], edx
jl near ptr loc_702a7b
fild dword ptr [esp + 010h]
mov dword ptr [esp + 02Ch], 3
fild dword ptr [esp + 01Ch]
fild dword ptr [esp + 028h]
fild dword ptr [esp + 020h]
loc_7027d3:
fld dword ptr ds:[fOne]
mov esi, ecx
imul esi, esi, 01Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + unk_c5f96c], ebx
mov dword ptr [esi + unk_c5f970], ebx
mov dword ptr [esi + radiosityVertexBuffer], ebx
mov dword ptr [esi + unk_c5f95c], ebx
mov dword ptr [esi + unk_c5f960], ebx
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f964]
fild dword ptr [edi + 010h]
fdivr st(0), st(4)
fild dword ptr [edi + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [esi + unk_c5f988]
fstp dword ptr [esi + unk_c5f98c]
fld st(1)
fstp dword ptr [esi + unk_c5f974]
fst dword ptr [esi + unk_c5f978]
mov dword ptr [esi + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f980]
je short loc_702859
or edx, 0FFFFFFFFh
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
jmp short loc_70286f
loc_702859:
mov edx, dword ptr [esp + 034h]
shl edx, 018h
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
or edx, 0FFFFFFFFh
loc_70286f:
fld dword ptr ds:[fOne]
add ecx, 2
mov esi, ecx
imul esi, esi, 01Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + unk_c5f96c], ebx
mov dword ptr [esi + unk_c5f970], ebx
mov dword ptr [esi + radiosityVertexBuffer], ebx
mov dword ptr [esi + unk_c5f95c], ebx
mov dword ptr [esi + unk_c5f960], ebx
mov dword ptr ds:[TempBufferVerticesStored], ecx
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f964]
fild dword ptr [edi + 010h]
fdivr st(0), st(4)
fild dword ptr [edi + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [esi + unk_c5f988]
fstp dword ptr [esi + unk_c5f98c]
fld st(1)
fstp dword ptr [esi + unk_c5f974]
fst dword ptr [esi + unk_c5f978]
mov dword ptr [esi + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f980]
je short loc_7028fb
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
jmp short loc_702911
loc_7028fb:
mov edx, dword ptr [esp + 034h]
shl edx, 018h
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
or edx, 0FFFFFFFFh
loc_702911:
fld dword ptr ds:[fOne]
add ecx, 2
mov esi, ecx
imul esi, esi, 01Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + unk_c5f96c], ebx
mov dword ptr [esi + unk_c5f970], ebx
mov dword ptr [esi + radiosityVertexBuffer], ebx
mov dword ptr [esi + unk_c5f95c], ebx
mov dword ptr [esi + unk_c5f960], ebx
mov dword ptr ds:[TempBufferVerticesStored], ecx
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f964]
fild dword ptr [edi + 010h]
fdivr st(0), st(4)
fild dword ptr [edi + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [esi + unk_c5f988]
fstp dword ptr [esi + unk_c5f98c]
fld st(1)
fstp dword ptr [esi + unk_c5f974]
fst dword ptr [esi + unk_c5f978]
mov dword ptr [esi + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f980]
je short loc_70299d
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
jmp short loc_7029b3
loc_70299d:
mov edx, dword ptr [esp + 034h]
shl edx, 018h
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
or edx, 0FFFFFFFFh
loc_7029b3:
fld dword ptr ds:[fOne]
add ecx, 2
mov esi, ecx
imul esi, esi, 01Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + unk_c5f96c], ebx
mov dword ptr [esi + unk_c5f970], ebx
mov dword ptr [esi + radiosityVertexBuffer], ebx
mov dword ptr [esi + unk_c5f95c], ebx
mov dword ptr [esi + unk_c5f960], ebx
mov dword ptr ds:[TempBufferVerticesStored], ecx
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f964]
fild dword ptr [edi + 010h]
fdivr st(0), st(4)
fild dword ptr [edi + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [esi + unk_c5f988]
fstp dword ptr [esi + unk_c5f98c]
fld st(1)
fstp dword ptr [esi + unk_c5f974]
fst dword ptr [esi + unk_c5f978]
mov dword ptr [esi + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f980]
jne short loc_702a38
mov edx, dword ptr [esp + 034h]
shl edx, 018h
loc_702a38:
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 030h]
add edx, 4
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esp + 02Ch]
add edx, 4
add ecx, 2
cmp edx, esi
mov dword ptr ds:[TempBufferVerticesStored], ecx
mov dword ptr [esp + 02Ch], edx
jl near ptr loc_7027d3
mov edx, dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
loc_702a7b:
cmp edx, esi
jge near ptr loc_702e79
fild dword ptr [esp + 010h]
sub esi, edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 030h], esi
fild dword ptr [esp + 028h]
fild dword ptr [esp + 020h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_702aa0:
fld dword ptr ds:[fOne]
mov esi, ecx
imul esi, esi, 01Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + unk_c5f96c], ebx
mov dword ptr [esi + unk_c5f970], ebx
mov dword ptr [esi + radiosityVertexBuffer], ebx
mov dword ptr [esi + unk_c5f95c], ebx
mov dword ptr [esi + unk_c5f960], ebx
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f964]
fild dword ptr [edi + 010h]
fdivr st(0), st(4)
fild dword ptr [edi + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [esi + unk_c5f988]
fstp dword ptr [esi + unk_c5f98c]
fld st(1)
fstp dword ptr [esi + unk_c5f974]
fst dword ptr [esi + unk_c5f978]
mov dword ptr [esi + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [ebp + 080h]
fstp dword ptr [esi + unk_c5f980]
je short loc_702b1a
or edx, 0FFFFFFFFh
jmp short loc_702b21
loc_702b1a:
mov edx, dword ptr [esp + 034h]
shl edx, 018h
loc_702b21:
mov dword ptr [esi + unk_c5f968], edx
mov dword ptr [esi + unk_c5f984], edx
mov edx, dword ptr [esp + 030h]
add ecx, 2
dec edx
mov dword ptr ds:[TempBufferVerticesStored], ecx
mov dword ptr [esp + 030h], edx
jne near ptr loc_702aa0
jmp near ptr loc_702e71
loc_702b4a:
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
xor eax, eax
cmp esi, 4
mov esi, dword ptr ds:[Camera]
mov dword ptr [esp + 014h], eax
jl near ptr loc_702dbb
fild dword ptr [esp + 010h]
mov edi, dword ptr [esp + 034h]
fild dword ptr [esp + 01Ch]
shl edi, 018h
fild dword ptr ds:[unk_c17044]
mov ebp, 3
fild dword ptr ds:[unk_c17048]
loc_702b85:
fld dword ptr ds:[fOne]
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + unk_c5f96c], ebx
mov dword ptr [eax + unk_c5f970], ebx
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
add ecx, 2
fdiv dword ptr [esi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [edx + 010h]
fdivr st(0), st(4)
fild dword ptr [edx + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fld st(1)
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], ecx
fstp dword ptr [eax + unk_c5f980]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + unk_c5f96c], ebx
mov dword ptr [eax + unk_c5f970], ebx
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
add ecx, 2
fdiv dword ptr [esi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [edx + 010h]
fdivr st(0), st(4)
fild dword ptr [edx + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fld st(1)
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], ecx
fstp dword ptr [eax + unk_c5f980]
fld dword ptr ds:[fOne]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + unk_c5f96c], ebx
mov dword ptr [eax + unk_c5f970], ebx
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
fdiv dword ptr [esi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [edx + 010h]
fdivr st(0), st(4)
fild dword ptr [edx + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fld st(1)
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 080h]
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
fld dword ptr ds:[fOne]
add ecx, 2
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + unk_c5f96c], ebx
mov dword ptr [eax + unk_c5f970], ebx
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
mov dword ptr ds:[TempBufferVerticesStored], ecx
add ecx, 2
fdiv dword ptr [esi + 080h]
add ebp, 4
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [edx + 010h]
fdivr st(0), st(4)
fild dword ptr [edx + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fld st(1)
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], ecx
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
add dword ptr [esp + 014h], 4
cmp ebp, dword ptr [esp + 030h]
jl near ptr loc_702b85
mov eax, dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
loc_702dbb:
mov ebp, dword ptr [esp + 030h]
cmp eax, ebp
jge near ptr loc_702e79
fild dword ptr [esp + 010h]
mov edi, dword ptr [esp + 034h]
fild dword ptr [esp + 01Ch]
shl edi, 018h
fild dword ptr ds:[unk_c17044]
sub ebp, eax
fild dword ptr ds:[unk_c17048]
loc_702de4:
fld dword ptr ds:[fOne]
mov eax, ecx
imul eax, eax, 01Ch
mov dword ptr [eax + unk_c5f96c], ebx
mov dword ptr [eax + unk_c5f970], ebx
mov dword ptr [eax + radiosityVertexBuffer], ebx
mov dword ptr [eax + unk_c5f95c], ebx
mov dword ptr [eax + unk_c5f960], ebx
add ecx, 2
dec ebp
fdiv dword ptr [esi + 080h]
fstp dword ptr [eax + unk_c5f964]
fild dword ptr [edx + 010h]
fdivr st(0), st(4)
fild dword ptr [edx + 0Ch]
fdivr st(0), st(4)
fstp dword ptr [eax + unk_c5f988]
fstp dword ptr [eax + unk_c5f98c]
fld st(1)
fstp dword ptr [eax + unk_c5f974]
fst dword ptr [eax + unk_c5f978]
mov dword ptr [eax + unk_c5f97c], ebx
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 080h]
mov dword ptr ds:[TempBufferVerticesStored], ecx
fstp dword ptr [eax + unk_c5f980]
mov dword ptr [eax + unk_c5f968], edi
mov dword ptr [eax + unk_c5f984], edi
jne near ptr loc_702de4
loc_702e71:
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
loc_702e79:
cmp ecx, 2
pop edi
pop esi
jle short loc_702e90
push ecx
push offset radiosityVertexBuffer
push 4
call near ptr _im2DRenderPrimitive
add esp, 0Ch
loc_702e90:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Eh
mov dword ptr ds:[TempBufferVerticesStored], ebx
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
add esp, 038h
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
