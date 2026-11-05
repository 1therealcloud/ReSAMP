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
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern sub_710cc0:near
extern unk_c6a16c:byte
public sub_710d50
public loc_710d8b
public loc_710d90
public loc_710df2
public loc_710fa1
public loc_7110de
public loc_711142
public loc_71114e
.text segment byte public use32 'CODE'
sub_710d50:
sub esp, 084h
mov eax, dword ptr [esp + 088h]
mov ecx, dword ptr [eax]
push ebx
push ebp
push esi
mov esi, dword ptr ds:[unk_c6a16c]
xor ebp, ebp
xor ebx, ebx
test esi, esi
mov dword ptr [esp + 0Ch], ecx
mov dword ptr ds:[TempBufferIndicesStored], ebp
mov dword ptr ds:[TempBufferVerticesStored], ebx
mov dword ptr [esp + 010h], esi
je near ptr loc_71114e
push edi
jmp short loc_710d90
loc_710d8b:
mov esi, dword ptr [esp + 014h]
nop
loc_710d90:
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [esi + 010h]
mov dword ptr [esp + 084h], edx
mov eax, 02AAAAAABh
imul ecx
mov eax, edx
shr eax, 01Fh
add edx, eax
xor ecx, ecx
test edx, edx
mov dword ptr [esp + 034h], edi
jle near ptr loc_710fa1
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
shr eax, 010h
movzx esi, ah
shl esi, 8
movzx ebx, cl
or esi, ebx
shl esi, 8
movzx ecx, ch
or esi, ecx
movzx eax, al
shl esi, 8
or esi, eax
lea eax, [edx + edx*2]
add edi, 018h
shl eax, 1
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 074h], eax
loc_710df2:
lea ecx, [edi - 018h]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], ecx
lea edx, [edi - 0Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov eax, edi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 05Ch], ecx
mov dword ptr [esp + 060h], edx
mov dword ptr [esp + 064h], eax
lea ecx, [edi + 0Ch]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
lea edx, [edi + 018h]
mov eax, dword ptr [edx]
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
lea eax, [edi + 024h]
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 6
push 6
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
add edi, 048h
call near ptr sub_710cc0
mov ebp, dword ptr ds:[TempBufferIndicesStored]
mov ebx, dword ptr ds:[TempBufferVerticesStored]
mov ecx, ebp
lea eax, [ebp*2 + TempBufferRenderIndexList]
lea edx, [ecx + 1]
mov word ptr [eax + 2], dx
lea edx, [ecx + 2]
mov word ptr [eax + 4], dx
lea edx, [ecx + 3]
mov word ptr [eax + 6], dx
mov word ptr [eax], cx
lea edx, [ecx + 4]
add ecx, 5
mov word ptr [eax + 8], dx
mov edx, dword ptr [esp + 050h]
mov word ptr [eax + 0Ah], cx
mov ecx, dword ptr [esp + 04Ch]
lea eax, [ebx + ebx*8]
lea eax, [eax*4 + TempVertexBuffer]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 018h], esi
add ebp, 6
add esp, 8
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [esp + 024h]
add ebx, 6
mov dword ptr ds:[TempBufferIndicesStored], ebp
mov dword ptr ds:[TempBufferVerticesStored], ebx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], edx
mov ecx, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 060h]
mov dword ptr [eax + 03Ch], esi
mov dword ptr [eax + 048h], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 04Ch], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 050h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 060h], esi
mov dword ptr [eax + 06Ch], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + 070h], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 074h], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 084h], esi
mov dword ptr [eax + 090h], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 094h], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [eax + 098h], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [eax + 0A8h], esi
mov dword ptr [eax + 0B4h], edx
mov edx, dword ptr [esp + 058h]
mov dword ptr [eax + 0B8h], ecx
mov dword ptr [eax + 0BCh], edx
mov dword ptr [eax + 0CCh], esi
dec dword ptr [esp + 018h]
jne near ptr loc_710df2
mov ecx, dword ptr [esp + 074h]
mov edi, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 014h]
loc_710fa1:
mov esi, dword ptr [esi + 0Ch]
mov eax, 055555556h
imul esi
mov esi, edx
mov eax, edx
shr eax, 01Fh
add edx, eax
test dl, 1
je near ptr loc_7110de
lea eax, [ecx + ecx*2]
lea eax, [edi + eax*4]
mov edx, eax
mov esi, dword ptr [edx]
mov dword ptr [esp + 068h], esi
mov esi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 070h], edx
add eax, 0Ch
mov edx, dword ptr [eax]
mov dword ptr [esp + 078h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 07Ch], edx
lea ecx, [ecx + ecx*2 + 6]
lea edx, [edi + ecx*4]
mov dword ptr [esp + 080h], eax
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
push 3
push 3
mov dword ptr [esp + 074h], esi
mov dword ptr [esp + 090h], eax
mov dword ptr [esp + 094h], ecx
mov dword ptr [esp + 098h], edx
call near ptr sub_710cc0
mov ebp, dword ptr ds:[TempBufferIndicesStored]
mov ebx, dword ptr ds:[TempBufferVerticesStored]
lea eax, [ebp*2 + TempBufferRenderIndexList]
mov ecx, ebp
mov word ptr [eax], cx
lea edx, [ecx + 1]
mov word ptr [eax + 2], dx
add ecx, 2
mov word ptr [eax + 4], cx
mov ecx, dword ptr [esp + 070h]
lea eax, [ebx + ebx*8]
mov dword ptr [eax*4 + TempVertexBuffer], ecx
mov ecx, dword ptr [esp + 078h]
lea eax, [eax*4 + TempVertexBuffer]
mov dword ptr [eax + 8], ecx
movzx ecx, byte ptr [esp + 01Bh]
mov edx, esi
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 018h]
movzx esi, dl
movzx edx, dh
shl ecx, 8
or ecx, esi
shl ecx, 8
or ecx, edx
movzx edx, byte ptr [esp + 01Ah]
add ebp, 3
add ebx, 3
shl ecx, 8
add esp, 8
or ecx, edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 024h], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [eax + 028h], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [eax + 02Ch], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 048h], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [eax + 04Ch], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr ds:[TempBufferIndicesStored], ebp
mov dword ptr ds:[TempBufferVerticesStored], ebx
mov dword ptr [eax + 050h], edx
mov dword ptr [eax + 060h], ecx
loc_7110de:
mov eax, dword ptr [esp + 084h]
test eax, eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_710d8b
test ebp, ebp
pop edi
je short loc_71114e
test ebx, ebx
je short loc_71114e
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
call dword ptr [eax + 020h]
call near ptr _Z10LittleTestv
mov ecx, dword ptr ds:[TempBufferVerticesStored]
push 018h
xor esi, esi
push esi
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 018h
test eax, eax
je short loc_711142
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_711142:
mov dword ptr ds:[TempBufferVerticesStored], esi
mov dword ptr ds:[TempBufferIndicesStored], esi
loc_71114e:
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
