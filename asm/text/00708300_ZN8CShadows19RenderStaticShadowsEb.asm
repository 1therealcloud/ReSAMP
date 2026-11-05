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
extern _ZN12RenderBuffer11StopStoringEv:near
extern _ZN12RenderBuffer17IndicesToBeStoredE:byte
extern _ZN12RenderBuffer18VerticesToBeStoredE:byte
extern _ZN8CShadows26SetRenderModeForShadowTypeEh:near
extern _ZN8CWeather9FoggynessE:byte
extern __ftol2:near
extern fOne:byte
extern sub_707850:near
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_859934:byte
extern unk_c403a8:byte
extern unk_c4a066:byte
extern unk_c4a06b:byte
extern unk_c4ac34:byte
extern unk_c4ac66:byte
extern unk_c4ac6b:byte
public _ZN8CShadows19RenderStaticShadowsEb
public loc_708370
public loc_708386
public loc_7083d0
public loc_7083f2
public loc_708479
public loc_708488
public loc_7084c7
public loc_7084d6
public loc_70855e
public loc_708562
public loc_7085bc
public loc_7085e0
public loc_7085f9
public loc_708611
public loc_708624
public loc_70865f
public loc_70866b
.text segment byte public use32 'CODE'
_ZN8CShadows19RenderStaticShadowsEb:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 018h
push ebx
push ebp
push esi
xor esi, esi
push edi
push esi
push 8
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], esi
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
push esi
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push 01Eh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [edx + 020h]
add esp, 030h
mov eax, offset unk_c4a06b
jmp short loc_708370
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_708370:
mov byte ptr [eax], 0
add eax, 040h
cmp eax, offset unk_c4ac6b
jl short loc_708370
mov edi, offset unk_c4a066
mov dword ptr [esp + 018h], edi
loc_708386:
mov eax, dword ptr [edi - 032h]
cmp eax, esi
lea ebp, [edi - 032h]
je near ptr loc_70866b
mov al, byte ptr [edi + 5]
test al, al
jne near ptr loc_70866b
xor eax, eax
mov al, byte ptr [edi]
push eax
call near ptr _ZN8CShadows26SetRenderModeForShadowTypeEh
mov ecx, dword ptr [edi - 6]
mov edx, dword ptr [ecx]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
add esp, 0Ch
cmp edi, offset unk_c4ac66
jge near ptr loc_708624
mov dword ptr [esp + 014h], ebp
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7083d0:
mov esi, dword ptr [ebp]
test esi, esi
je near ptr loc_708611
mov cl, byte ptr [edi]
cmp cl, byte ptr [ebp + 032h]
jne near ptr loc_708611
mov edx, dword ptr [edi - 6]
cmp edx, dword ptr [ebp + 02Ch]
jne near ptr loc_708611
loc_7083f2:
lea eax, [esp + 013h]
push eax
xor eax, eax
mov al, byte ptr [ebp + 035h]
lea ecx, [esp + 016h]
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 034h]
lea edx, [esp + 019h]
push edx
push eax
xor edx, edx
mov dl, byte ptr [ebp + 033h]
xor eax, eax
mov al, byte ptr [ebp + 039h]
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 032h]
push edx
push eax
push ecx
call near ptr sub_707850
movsx edi, word ptr [esi + 058h]
mov ecx, dword ptr ds:[TempBufferIndicesStored]
lea eax, [edi + edi*2 - 6]
lea edx, [ecx + eax*1]
mov eax, dword ptr ds:[TempBufferVerticesStored]
add esp, 020h
cmp edx, 01000h
jl short loc_708488
test eax, eax
je short loc_708479
push 1
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_708479
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_708479:
xor ecx, ecx
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], eax
loc_708488:
lea edx, [eax + edi*1]
cmp edx, 0800h
jl short loc_7084d6
test eax, eax
je short loc_7084c7
push 1
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_7084c7
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_7084c7:
xor ecx, ecx
xor eax, eax
mov dword ptr ds:[TempBufferIndicesStored], ecx
mov dword ptr ds:[TempBufferVerticesStored], eax
loc_7084d6:
fld dword ptr ds:[_ZN8CWeather9FoggynessE]
movsx edx, word ptr [ebp + 030h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 01Ch], edx
lea ebx, [eax + eax*8]
lea ecx, [ecx*2 + TempBufferRenderIndexList]
fsubr dword ptr ds:[fOne]
lea eax, [edi + edi*2 - 6]
fimul dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], ecx
lea ebx, [ebx*4 + TempVertexBuffer]
mov dword ptr ds:[_ZN12RenderBuffer17IndicesToBeStoredE], eax
mov dword ptr ds:[_ZN12RenderBuffer18VerticesToBeStoredE], edi
call near ptr __ftol2
cmp word ptr [esi + 058h], 0
jle near ptr loc_7085bc
movzx ecx, byte ptr [esp + 011h]
movzx edx, byte ptr [esp + 012h]
shl eax, 8
or eax, ecx
movzx ecx, byte ptr [esp + 013h]
shl eax, 8
or eax, edx
shl eax, 8
mov edi, eax
lea eax, [ebx + 01Ch]
or edi, ecx
mov ebx, 0FFFFFF9Fh
sub ebx, esi
lea ecx, [esi + 061h]
lea edx, [esi + 8]
mov dword ptr [esp + 01Ch], ebx
jmp short loc_708562
loc_70855e:
mov ebx, dword ptr [esp + 01Ch]
loc_708562:
mov dword ptr [eax - 4], edi
movzx ebp, byte ptr [ecx - 7]
mov dword ptr [esp + 020h], ebp
inc ecx
add ebx, ecx
fild dword ptr [esp + 020h]
add edx, 0Ch
add eax, 024h
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [eax - 024h]
movzx ebp, byte ptr [ecx - 1]
mov dword ptr [esp + 020h], ebp
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b4c]
fstp dword ptr [eax - 020h]
mov ebp, dword ptr [edx - 014h]
mov dword ptr [eax - 040h], ebp
mov ebp, dword ptr [edx - 010h]
mov dword ptr [eax - 03Ch], ebp
fld dword ptr [edx - 0Ch]
fadd dword ptr ds:[unk_859934]
fstp dword ptr [eax - 038h]
movsx ebp, word ptr [esi + 058h]
cmp ebx, ebp
jl short loc_70855e
mov ebp, dword ptr [esp + 014h]
loc_7085bc:
movsx eax, word ptr [esi + 058h]
sub eax, 2
lea eax, [eax + eax*2]
xor edx, edx
test eax, eax
jle short loc_7085f9
mov ecx, dword ptr [esp + 024h]
mov edi, offset unk_c403a8
sub edi, ecx
jmp short loc_7085e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7085e0:
mov ax, word ptr [edi + ecx*1]
mov word ptr [ecx], ax
movsx eax, word ptr [esi + 058h]
sub eax, 2
inc edx
lea eax, [eax + eax*2]
add ecx, 2
cmp edx, eax
jl short loc_7085e0
loc_7085f9:
call near ptr _ZN12RenderBuffer11StopStoringEv
mov esi, dword ptr [esi + 054h]
test esi, esi
jne near ptr loc_7083f2
mov edi, dword ptr [esp + 018h]
mov byte ptr [ebp + 037h], 1
loc_708611:
add ebp, 040h
cmp ebp, offset unk_c4ac34
mov dword ptr [esp + 014h], ebp
jl near ptr loc_7083d0
loc_708624:
mov eax, dword ptr ds:[TempBufferVerticesStored]
xor esi, esi
cmp eax, esi
je short loc_70865f
push 1
push esi
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70865f
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70865f:
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], esi
loc_70866b:
add edi, 040h
cmp edi, offset unk_c4ac66
mov dword ptr [esp + 018h], edi
jl near ptr loc_708386
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push 0Ch
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
