.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferLock:near
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern __rpD3D9SkinAtomicCreateVertexBuffer:near
extern __rpD3D9SkinFFPAtomicRender:near
extern __rpD3D9SkinGenericMatrixBlend:near
extern __rpD3D9SkinGenericMatrixBlend1Matrix:near
extern __rpD3D9SkinGenericMatrixBlend1Weight:near
extern __rpD3D9SkinGenericMatrixBlend2Weights:near
extern __rpD3D9SkinGeometryReinstance:near
extern __rpD3D9SkinVertexShaderAtomicRender:near
extern __rpSkinIntelSSEMatrixBlend:near
extern __rpSkinIntelSSEMatrixBlend1Matrix:near
extern __rpSkinIntelSSEMatrixBlend1Weight:near
extern __rpSkinIntelSSEMatrixBlend2Weights:near
extern __rwD3D9CPUSupportsSSE:byte
extern __rwD3D9SkinNeedsAManagedVertexBuffer:near
extern __rwD3D9SkinPrepareMatrix:near
extern __rwD3D9SkinPrepareMatrixTransposed:near
extern __rxD3D9SkinInstance:near
extern unk_c978a4:byte
extern unk_c978a8:byte
extern unk_c9bc58:byte
public __rwSkinD3D9AtomicAllInOneNode
public loc_7c7bdd
public loc_7c7be6
public loc_7c7c0c
public loc_7c7c28
public loc_7c7c2d
public loc_7c7c49
public loc_7c7c55
public loc_7c7cb3
public loc_7c7cee
public loc_7c7cf1
public loc_7c7d0f
public loc_7c7d17
public loc_7c7d46
public loc_7c7d70
public loc_7c7d86
public loc_7c7db8
public loc_7c7dfa
public loc_7c7e10
public loc_7c7e18
public loc_7c7e35
public loc_7c7e37
public loc_7c7e8a
public loc_7c7eb9
public loc_7c7eed
public loc_7c7f10
public loc_7c7f53
public loc_7c7f7f
public loc_7c7fb2
public loc_7c7fc0
public loc_7c7fc3
public loc_7c7fcd
public loc_7c7fdd
public loc_7c8004
public loc_7c803d
public loc_7c8051
.text segment byte public use32 'CODE'
__rwSkinD3D9AtomicAllInOneNode:
sub esp, 020h
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
push ebx
push ebp
mov ebp, dword ptr [edx]
mov ecx, dword ptr [eax + 014h]
push esi
push edi
mov esi, dword ptr [ebp + 018h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 024h], ebp
mov eax, dword ptr [esi + 014h]
test eax, eax
jle near ptr loc_7c8051
mov eax, dword ptr [esi + 054h]
cmp word ptr [eax + 4], 0
jbe near ptr loc_7c8051
mov ecx, dword ptr [esi + 018h]
mov edi, 1
cmp ecx, edi
je short loc_7c7bdd
mov ebx, dword ptr [ebp + 014h]
mov dword ptr [esp + 014h], ebx
jmp short loc_7c7be6
loc_7c7bdd:
mov ecx, dword ptr [esi + 058h]
mov dword ptr [esp + 014h], ecx
mov ebx, ecx
loc_7c7be6:
test ebx, ebx
je short loc_7c7c0c
xor edx, edx
mov dx, word ptr [eax + 6]
mov eax, dword ptr [ebx + 018h]
cmp eax, edx
je short loc_7c7c0c
push ebx
call near ptr _RwResourcesFreeResEntry
mov dword ptr [esp + 018h], 0
add esp, 4
mov ebx, dword ptr [esp + 014h]
loc_7c7c0c:
mov eax, dword ptr [esi + 8]
test ebx, ebx
mov dword ptr [esp + 02Ch], eax
jne short loc_7c7c55
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 054h]
cmp eax, edi
je short loc_7c7c28
mov eax, ebp
lea ecx, [ebp + 014h]
jmp short loc_7c7c2d
loc_7c7c28:
mov eax, esi
lea ecx, [esi + 058h]
loc_7c7c2d:
push edx
push ecx
push eax
push ebp
call near ptr __rxD3D9SkinInstance
add esp, 010h
mov dword ptr [esp + 014h], eax
test eax, eax
jne short loc_7c7c49
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7c7c49:
mov ebx, dword ptr [esp + 014h]
mov word ptr [esi + 0Ch], 0
jmp short loc_7c7cb3
loc_7c7c55:
mov eax, dword ptr [ebx]
test eax, eax
je short loc_7c7cb3
mov ecx, dword ptr [ebx + 4]
mov dword ptr [ecx], eax
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
mov eax, dword ptr [ecx + edx*1 + 024h]
mov ecx, dword ptr [eax]
mov dword ptr [ebx], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov dword ptr [ebx + 4], ecx
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + eax*1 + 024h]
mov edx, dword ptr [ecx]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr [ecx + eax*1 + 024h]
mov dword ptr [edx], ebx
loc_7c7cb3:
mov eax, dword ptr ds:[unk_c978a8]
mov ecx, dword ptr ds:[unk_c978a4]
mov edi, dword ptr [eax + esi*1]
mov ecx, dword ptr [ecx + ebp*1]
test edi, edi
mov dword ptr [esp + 020h], ecx
je near ptr loc_7c7fdd
mov eax, dword ptr [edi + 020h]
test eax, eax
jne near ptr loc_7c7fdd
test ecx, ecx
je near ptr loc_7c7fdd
cmp dword ptr [esi + 018h], 1
je short loc_7c7cee
mov ebx, dword ptr [ebp + 014h]
jmp short loc_7c7cf1
loc_7c7cee:
mov ebx, dword ptr [esi + 058h]
loc_7c7cf1:
mov eax, dword ptr [esi + 05Ch]
mov cl, byte ptr [esi + 8]
add ebx, 018h
mov edx, dword ptr [eax + 014h]
test cl, 010h
mov dword ptr [esp + 038h], edx
je short loc_7c7d0f
mov eax, dword ptr [eax + 018h]
mov dword ptr [esp + 034h], eax
jmp short loc_7c7d17
loc_7c7d0f:
mov dword ptr [esp + 034h], 0
loc_7c7d17:
push ebx
push ebp
mov dword ptr [esp + 020h], 0
call near ptr __rwD3D9SkinNeedsAManagedVertexBuffer
add esp, 8
test eax, eax
mov al, byte ptr [ebx + 01Eh]
je short loc_7c7d70
test al, al
jne short loc_7c7d46
push 1
push ebx
push ebp
call near ptr __rpD3D9SkinAtomicCreateVertexBuffer
add esp, 0Ch
mov word ptr [esi + 0Ch], 0FFFh
loc_7c7d46:
mov eax, dword ptr [ebx + 010h]
lea edx, [esp + 018h]
push 0800h
mov dword ptr [esp + 020h], eax
mov ebp, dword ptr [ebx + 018h]
push edx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [eax]
imul edx, ebp
push edx
mov edx, dword ptr [ebx + 014h]
push edx
push eax
call dword ptr [ecx + 02Ch]
jmp near ptr loc_7c7e18
loc_7c7d70:
test al, al
je short loc_7c7d86
push 1
push ebx
push ebp
call near ptr __rpD3D9SkinAtomicCreateVertexBuffer
add esp, 0Ch
mov word ptr [esi + 0Ch], 0FFFh
loc_7c7d86:
mov eax, dword ptr [ebx + 010h]
mov dword ptr [esp + 01Ch], eax
mov ebp, dword ptr [ebx + 018h]
test eax, eax
je short loc_7c7db8
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
jne short loc_7c7db8
mov cl, byte ptr [ebx + 01Fh]
test cl, cl
jne short loc_7c7db8
mov ecx, dword ptr [eax]
lea edx, [esp + 018h]
push 02800h
push edx
push 0
push 0
push eax
call dword ptr [ecx + 02Ch]
jmp short loc_7c7e10
loc_7c7db8:
lea eax, [esp + 010h]
lea ecx, [esp + 018h]
push eax
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 020h]
push ecx
push edx
push eax
push ebp
call near ptr _RwD3D9DynamicVertexBufferLock
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 030h]
imul eax, ebp
mov dword ptr [ebx + 010h], ecx
mov ecx, dword ptr [ebx + 030h]
add esp, 014h
mov dword ptr [ebx + 014h], eax
test ecx, ecx
jne short loc_7c7e10
mov edx, dword ptr [ebx + 4]
mov dword ptr [esp + 010h], edx
xor edx, edx
div ebp
lea edx, [ebx + 054h]
loc_7c7dfa:
mov ecx, dword ptr [edx - 010h]
add edx, 024h
add ecx, eax
mov dword ptr [edx - 024h], ecx
mov ecx, dword ptr [esp + 010h]
dec ecx
mov dword ptr [esp + 010h], ecx
jne short loc_7c7dfa
loc_7c7e10:
mov dx, word ptr [ebx + 01Ch]
or word ptr [esi + 0Ch], dx
loc_7c7e18:
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
je near ptr loc_7c7fcd
mov eax, dword ptr [esp + 034h]
mov dword ptr [esp + 010h], ebx
test eax, eax
je short loc_7c7e35
add ebx, 0Ch
jmp short loc_7c7e37
loc_7c7e35:
xor ebx, ebx
loc_7c7e37:
mov eax, dword ptr ds:[__rwD3D9CPUSupportsSSE]
test eax, eax
je near ptr loc_7c7f10
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
push eax
push edi
push ecx
call near ptr __rwD3D9SkinPrepareMatrix
mov ecx, dword ptr [edi + 010h]
add esp, 0Ch
cmp ecx, 2
push ebp
jbe short loc_7c7e8a
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 018h]
push ebx
push ecx
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [edi + 014h]
push eax
push ecx
push edx
call near ptr __rpSkinIntelSSEMatrixBlend
add esp, 024h
jmp near ptr loc_7c7fc3
loc_7c7e8a:
cmp ecx, 1
jbe short loc_7c7eb9
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 018h]
push ebx
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [edi + 018h]
push edx
push eax
push ecx
call near ptr __rpSkinIntelSSEMatrixBlend2Weights
add esp, 024h
jmp near ptr loc_7c7fc3
loc_7c7eb9:
cmp dword ptr [edi + 4], 1
jne short loc_7c7eed
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 018h]
push ebx
push ecx
mov ecx, dword ptr [edi + 8]
push edx
xor edx, edx
mov dl, byte ptr [ecx]
shl edx, 6
add edx, eax
mov eax, dword ptr [esi + 014h]
push edx
push eax
call near ptr __rpSkinIntelSSEMatrixBlend1Matrix
add esp, 01Ch
jmp near ptr loc_7c7fc3
loc_7c7eed:
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 018h]
push ebx
push edx
mov edx, dword ptr [edi + 014h]
push ecx
push eax
mov eax, dword ptr [esi + 014h]
push edx
push eax
call near ptr __rpSkinIntelSSEMatrixBlend1Weight
jmp near ptr loc_7c7fc0
loc_7c7f10:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
push ecx
push edi
push edx
call near ptr __rwD3D9SkinPrepareMatrixTransposed
mov ecx, dword ptr [edi + 010h]
add esp, 0Ch
cmp ecx, 2
push ebp
jbe short loc_7c7f53
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 018h]
push ebx
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [edi + 018h]
push edx
push eax
push ecx
call near ptr __rpD3D9SkinGenericMatrixBlend
add esp, 024h
jmp short loc_7c7fc3
loc_7c7f53:
cmp ecx, 1
jbe short loc_7c7f7f
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [esp + 018h]
push ebx
push ecx
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [edi + 014h]
push eax
push ecx
push edx
call near ptr __rpD3D9SkinGenericMatrixBlend2Weights
add esp, 024h
jmp short loc_7c7fc3
loc_7c7f7f:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [esp + 03Ch]
cmp ecx, 1
mov ecx, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 018h]
push ebx
push edx
push ecx
jne short loc_7c7fb2
mov edx, dword ptr [edi + 8]
xor ecx, ecx
mov cl, byte ptr [edx]
mov edx, dword ptr [esi + 014h]
shl ecx, 6
add ecx, eax
push ecx
push edx
call near ptr __rpD3D9SkinGenericMatrixBlend1Matrix
add esp, 01Ch
jmp short loc_7c7fc3
loc_7c7fb2:
mov edx, dword ptr [edi + 014h]
push eax
mov eax, dword ptr [esi + 014h]
push edx
push eax
call near ptr __rpD3D9SkinGenericMatrixBlend1Weight
loc_7c7fc0:
add esp, 020h
loc_7c7fc3:
mov eax, dword ptr [esp + 01Ch]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
loc_7c7fcd:
and byte ptr [esi + 0Ch], 0F9h
mov ebp, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 020h]
loc_7c7fdd:
mov ax, word ptr [esi + 0Ch]
test ax, ax
je short loc_7c8004
and eax, 0FFFFh
lea edx, [ebx + 018h]
push eax
push ecx
push edx
push ebp
call near ptr __rpD3D9SkinGeometryReinstance
mov ecx, dword ptr [esp + 030h]
add esp, 010h
mov word ptr [esi + 0Ch], 0
loc_7c8004:
mov edx, dword ptr [ebp + 04Ch]
and edx, 0FFFFFFFEh
test edi, edi
mov dword ptr [ebp + 04Ch], edx
je short loc_7c803d
mov eax, dword ptr [edi + 020h]
test eax, eax
je short loc_7c803d
test ecx, ecx
je short loc_7c803d
mov eax, dword ptr [esp + 028h]
push ecx
push edi
push esi
add eax, 8
push ebp
push eax
call near ptr __rpD3D9SkinVertexShaderAtomicRender
add esp, 014h
mov eax, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7c803d:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
push ecx
push ebp
push ebx
push edx
call near ptr __rpD3D9SkinFFPAtomicRender
add esp, 010h
loc_7c8051:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 020h
ret
db 090h,090h
.text ends
end
