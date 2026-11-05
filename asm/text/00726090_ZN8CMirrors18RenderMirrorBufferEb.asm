.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z12DefinedStatev:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN8CMirrors7pBufferE:byte
extern _im2DRenderIndexedPrimitive:near
extern fOne:byte
extern indices:byte
extern unk_858b40:byte
extern unk_8729ec:byte
extern unk_8729f0:byte
extern unk_8729f4:byte
extern unk_8d5de0:byte
extern unk_8d5e3a:byte
extern unk_8d5e3c:byte
extern unk_8d5e3e:byte
extern unk_8d5e40:byte
extern unk_8d5e42:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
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
extern unk_c7c5a8:byte
extern unk_c7c5ac:byte
extern unk_c7c5b0:byte
extern unk_c7c5b4:byte
extern unk_c7c5b8:byte
extern unk_c7c5bc:byte
extern unk_c7c5c0:byte
extern unk_c7c5c4:byte
extern unk_c7c5c8:byte
extern unk_c7c5cc:byte
extern unk_c7c5d0:byte
extern unk_c7c5d4:byte
extern unk_c7c5d8:byte
extern unk_c7c5dc:byte
extern unk_c7c5e0:byte
extern unk_c7c5e4:byte
extern unk_c7c5e8:byte
extern unk_c7c5ec:byte
extern unk_c7c5f0:byte
extern unk_c7c5f4:byte
extern unk_c7c5f8:byte
extern unk_c7c5fc:byte
extern unk_c7c600:byte
extern unk_c7c604:byte
extern unk_c7c608:byte
extern unk_c7c60c:byte
extern unk_c7c610:byte
extern unk_c7c614:byte
extern unk_c7c618:byte
extern unk_c7c724:byte
extern unk_c7c72a:byte
public _ZN8CMirrors18RenderMirrorBufferEb
public loc_726291
public loc_7262d6
public loc_72643b
public loc_726447
public loc_726455
public loc_72645a
public loc_726645
public loc_7266a2
.text segment byte public use32 'CODE'
_ZN8CMirrors18RenderMirrorBufferEb:
mov eax, dword ptr ds:[unk_c7c724]
sub esp, 8
test eax, eax
je near ptr loc_7266a2
mov eax, dword ptr ds:[Camera]
mov eax, dword ptr [eax + 060h]
fild dword ptr [eax + 0Ch]
push edi
fstp dword ptr [esp + 8]
fild dword ptr [eax + 010h]
fstp dword ptr [esp + 4]
call near ptr _Z12DefinedStatev
mov ecx, dword ptr ds:[_RwEngineInstance]
push 2
push 9
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_ZN8CMirrors7pBufferE]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [eax + 020h]
mov al, byte ptr ds:[unk_c7c618]
add esp, 040h
test al, 2
jne near ptr loc_726291
mov al, byte ptr ds:[unk_c7c72a]
test al, al
jne near ptr loc_726291
mov eax, dword ptr ds:[_RwEngineInstance]
fld dword ptr ds:[fOne]
mov dword ptr ds:[unk_c7c5a8], 0
mov dword ptr ds:[unk_c7c5ac], 0
mov ecx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_c7c5b0], ecx
mov ecx, dword ptr ds:[Camera]
fdiv dword ptr [ecx + 080h]
mov edx, dword ptr [esp + 4]
mov dword ptr ds:[unk_c7c5c8], edx
mov dword ptr ds:[unk_c7c5bc], 03F800000h
mov dword ptr ds:[unk_c7c5c0], 0
mov dword ptr ds:[unk_c7c5c4], 0
or edi, 0FFFFFFFFh
mov dword ptr ds:[unk_c7c5b8], edi
push 6
push offset indices
push 4
push offset unk_c7c5a8
push 3
fstp dword ptr ds:[unk_c7c5b4]
fld dword ptr ds:[fOne]
mov edx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_c7c5cc], edx
fdiv dword ptr [ecx + 080h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_c7c5e0], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_c7c5e4], edx
mov dword ptr ds:[unk_c7c5d8], 03F800000h
mov dword ptr ds:[unk_c7c5dc], 03F800000h
mov dword ptr ds:[unk_c7c5d4], edi
fstp dword ptr ds:[unk_c7c5d0]
fld dword ptr ds:[fOne]
mov edx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_c7c5e8], edx
fdiv dword ptr [ecx + 080h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_c7c5f4], 0
mov dword ptr ds:[unk_c7c5f8], 03F800000h
mov dword ptr ds:[unk_c7c5f0], edi
mov dword ptr ds:[unk_c7c5fc], edx
mov dword ptr ds:[unk_c7c600], 0
fstp dword ptr ds:[unk_c7c5ec]
fld dword ptr ds:[fOne]
mov eax, dword ptr [eax + 018h]
mov dword ptr ds:[unk_c7c604], eax
fdiv dword ptr [ecx + 080h]
mov dword ptr ds:[unk_c7c610], 0
mov dword ptr ds:[unk_c7c614], 0
mov dword ptr ds:[unk_c7c60c], edi
fstp dword ptr ds:[unk_c7c608]
call near ptr _im2DRenderIndexedPrimitive
add esp, 014h
jmp near ptr loc_726447
loc_726291:
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
push esi
push 1
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [ecx + 020h]
add esp, 020h
mov esi, offset unk_8d5de0
mov ebp, 2
or edi, 0FFFFFFFFh
loc_7262d6:
mov edx, dword ptr [esi - 8]
mov eax, dword ptr [esi - 4]
mov ecx, dword ptr [esi]
mov dword ptr ds:[TempVertexBuffer], edx
mov edx, dword ptr [esi + 4]
mov dword ptr ds:[unk_c4d95c], eax
mov eax, dword ptr [esi + 8]
mov dword ptr ds:[unk_c4d960], ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr ds:[unk_c4d97c], edx
mov edx, dword ptr [esi + 010h]
mov dword ptr ds:[unk_c4d980], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr ds:[unk_c4d984], ecx
mov ecx, dword ptr [esi + 018h]
mov dword ptr ds:[unk_c4d9a0], edx
mov edx, dword ptr [esi + 01Ch]
mov dword ptr ds:[unk_c4d9a4], eax
mov eax, dword ptr [esi + 020h]
mov dword ptr ds:[unk_c4d9a8], ecx
mov ecx, dword ptr [esi + 024h]
push 1
mov dword ptr ds:[unk_c4d9c4], edx
mov dx, word ptr ds:[indices]
mov dword ptr ds:[unk_c4d9c8], eax
mov ax, word ptr ds:[unk_8d5e3a]
mov dword ptr ds:[unk_c4d9cc], ecx
mov cx, word ptr ds:[unk_8d5e3c]
push 0
mov word ptr ds:[TempBufferRenderIndexList], dx
mov dx, word ptr ds:[unk_8d5e3e]
mov word ptr ds:[unk_c4b95a], ax
mov ax, word ptr ds:[unk_8d5e40]
mov word ptr ds:[unk_c4b95c], cx
mov cx, word ptr ds:[unk_8d5e42]
push 4
push offset TempVertexBuffer
mov dword ptr ds:[unk_c4d970], edi
mov dword ptr ds:[unk_c4d994], edi
mov dword ptr ds:[unk_c4d9b8], edi
mov dword ptr ds:[unk_c4d9dc], edi
mov dword ptr ds:[unk_c4d974], 0
mov dword ptr ds:[unk_c4d978], 0
mov dword ptr ds:[unk_c4d998], 03F800000h
mov dword ptr ds:[unk_c4d99c], 0
mov dword ptr ds:[unk_c4d9bc], 03F800000h
mov dword ptr ds:[unk_c4d9c0], 03F800000h
mov dword ptr ds:[unk_c4d9e0], 0
mov dword ptr ds:[unk_c4d9e4], 03F800000h
mov word ptr ds:[unk_c4b95e], dx
mov word ptr ds:[unk_c4b960], ax
mov word ptr ds:[unk_c4b962], cx
mov dword ptr ds:[TempBufferIndicesStored], 6
mov dword ptr ds:[TempBufferVerticesStored], 4
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_72643b
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_72643b:
add esi, 030h
dec ebp
jne near ptr loc_7262d6
pop esi
pop ebp
loc_726447:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_726455
add eax, 030h
jmp short loc_72645a
loc_726455:
mov eax, offset unk_b6f02c
loc_72645a:
fld dword ptr [eax]
fsub dword ptr ds:[unk_8729f4]
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_8729f0]
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_8729ec]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 5
jp near ptr loc_726645
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
mov cx, word ptr ds:[indices]
mov dx, word ptr ds:[unk_8d5e3a]
mov ax, word ptr ds:[unk_8d5e3c]
push 1
push 0
mov word ptr ds:[TempBufferRenderIndexList], cx
mov cx, word ptr ds:[unk_8d5e3e]
mov word ptr ds:[unk_c4b95a], dx
mov dx, word ptr ds:[unk_8d5e40]
mov word ptr ds:[unk_c4b95c], ax
mov ax, word ptr ds:[unk_8d5e42]
push 4
push offset TempVertexBuffer
mov dword ptr ds:[TempVertexBuffer], 043580000h
mov dword ptr ds:[unk_c4d95c], 0C2340000h
mov dword ptr ds:[unk_c4d960], 0447A0000h
mov dword ptr ds:[unk_c4d97c], 043580000h
mov dword ptr ds:[unk_c4d980], 0C2340000h
mov dword ptr ds:[unk_c4d984], 0447B8000h
mov dword ptr ds:[unk_c4d9a0], 043580000h
mov dword ptr ds:[unk_c4d9a4], 0C21C0000h
mov dword ptr ds:[unk_c4d9a8], 0447B8000h
mov dword ptr ds:[unk_c4d9c4], 043580000h
mov dword ptr ds:[unk_c4d9c8], 0C21C0000h
mov dword ptr ds:[unk_c4d9cc], 0447A0000h
mov dword ptr ds:[unk_c4d970], edi
mov dword ptr ds:[unk_c4d994], edi
mov dword ptr ds:[unk_c4d9b8], edi
mov dword ptr ds:[unk_c4d9dc], edi
mov dword ptr ds:[unk_c4d974], 0
mov dword ptr ds:[unk_c4d978], 0
mov dword ptr ds:[unk_c4d998], 03F800000h
mov dword ptr ds:[unk_c4d99c], 0
mov dword ptr ds:[unk_c4d9bc], 03F800000h
mov dword ptr ds:[unk_c4d9c0], 03F800000h
mov dword ptr ds:[unk_c4d9e0], 0
mov dword ptr ds:[unk_c4d9e4], 03F800000h
mov word ptr ds:[unk_c4b95e], cx
mov word ptr ds:[unk_c4b960], dx
mov word ptr ds:[unk_c4b962], ax
mov dword ptr ds:[TempBufferIndicesStored], 6
mov dword ptr ds:[TempBufferVerticesStored], 4
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 030h
test eax, eax
je short loc_726645
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_726645:
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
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
add esp, 038h
pop edi
loc_7266a2:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
