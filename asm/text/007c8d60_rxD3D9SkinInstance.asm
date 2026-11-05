.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9IndexBufferCreate:near
extern _RwEngineInstance:byte
extern _RwResourcesAllocateResEntry:near
extern __rpD3D9SkinAtomicCreateVertexBuffer:near
extern __rpD3D9SkinGeometryReinstance:near
extern __rwD3D9MeshGetNumVerticesMinIndex:near
extern __rwD3D9ResourceEntryInstanceDataDestroy:near
extern __rwD3D9SkinUseVertexShader:near
extern __rwD3D9SortTriListIndices:near
extern unk_882d74:byte
extern unk_c978a4:byte
extern unk_c978a8:byte
extern unk_c9b8c0:byte
public __rxD3D9SkinInstance
public loc_7c8de3
public loc_7c8dee
public loc_7c8e15
public loc_7c8e42
public loc_7c8e8b
public loc_7c8eb8
public loc_7c8ec1
public loc_7c8ec9
public loc_7c8ed7
public loc_7c8edf
public loc_7c8ee7
public loc_7c8eee
public loc_7c8f29
public loc_7c8f46
public loc_7c8f61
public loc_7c8f80
public loc_7c8f97
public loc_7c8f9d
public loc_7c8fba
public loc_7c8fce
public loc_7c8ffe
public loc_7c9004
public loc_7c901a
public loc_7c9021
public loc_7c9057
public loc_7c9061
public loc_7c906a
public loc_7c9078
public loc_7c9098
public loc_7c909d
public loc_7c90bc
.text segment byte public use32 'CODE'
__rxD3D9SkinInstance:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
xor eax, eax
mov ecx, dword ptr [esp + 028h]
mov ax, word ptr [esi + 4]
mov edx, dword ptr [esp + 024h]
push edi
push offset __rwD3D9ResourceEntryInstanceDataDestroy
lea eax, [eax + eax*8]
lea edi, [eax*4 + 040h]
push edi
push ecx
push edx
call near ptr _RwResourcesAllocateResEntry
mov ecx, edi
lea ebx, [eax + 018h]
mov edx, ecx
mov dword ptr [esp + 038h], eax
xor eax, eax
mov edi, ebx
shr ecx, 2
rep stosd
mov ecx, edx
lea ebp, [ebx + 8]
and ecx, 3
add esp, 010h
rep stosb
xor eax, eax
xor ecx, ecx
mov ax, word ptr [esi + 6]
xor edi, edi
mov dword ptr [ebx], eax
mov cx, word ptr [esi + 4]
mov dword ptr [ebx + 4], ecx
mov dword ptr [esp + 030h], edi
mov dword ptr [ebp], edi
mov dword ptr [ebx + 038h], edi
mov ax, word ptr [esi + 4]
mov dword ptr [esp + 01Ch], ebp
cmp ax, di
je short loc_7c8dee
lea ecx, [esi + 014h]
and eax, 0FFFFh
loc_7c8de3:
mov edx, dword ptr [ecx]
add ecx, 0Ch
add dword ptr [ebx + 038h], edx
dec eax
jne short loc_7c8de3
loc_7c8dee:
mov eax, dword ptr [ebx + 038h]
cmp eax, edi
je short loc_7c8e15
push ebp
push eax
call near ptr _RwD3D9IndexBufferCreate
add esp, 8
test eax, eax
je short loc_7c8e15
mov ebp, dword ptr [ebp]
lea ecx, [esp + 030h]
push edi
push ecx
mov eax, dword ptr [ebp]
push edi
push edi
push ebp
call dword ptr [eax + 02Ch]
loc_7c8e15:
mov edx, dword ptr [esi]
mov eax, dword ptr ds:[unk_c9b8c0]
mov ecx, dword ptr ds:[_RwEngineInstance]
and edx, 0FFh
add edx, eax
xor eax, eax
add ebx, 014h
mov al, byte ptr [edx + ecx*1 + 8]
mov edx, dword ptr [eax*4 + unk_882d74]
mov eax, 2
mov dword ptr [ebx - 8], edx
loc_7c8e42:
mov dword ptr [ebx - 4], edi
mov dword ptr [ebx], edi
mov dword ptr [ebx + 4], edi
mov byte ptr [ebx + 0Ah], 0
mov word ptr [ebx + 8], di
add ebx, 010h
dec eax
jne short loc_7c8e42
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 010h], edi
lea ebx, [eax + 018h]
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [ebx + 034h], edi
lea edi, [esi + 010h]
mov si, word ptr [esi + 4]
lea ebp, [ebx + 040h]
test si, si
mov dword ptr [esp + 014h], edi
db 0Fh,084h,039h,01h,00h,00h ; je 0x7c8fba
and esi, 0FFFFh
mov dword ptr [esp + 018h], esi
loc_7c8e8b:
mov ebx, dword ptr [edi + 4]
mov edx, dword ptr [edi]
lea esi, [ebp + 4]
lea ecx, [ebp + 018h]
push esi
push ecx
push ebx
push edx
call near ptr __rwD3D9MeshGetNumVerticesMinIndex
mov eax, dword ptr [esp + 03Ch]
add esp, 010h
mov eax, dword ptr [eax + 0Ch]
add eax, -2
cmp eax, 4
db 077h,036h ; ja 0x7c8ee7
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7c90bc]
dd offset loc_7c90bc
loc_7c8eb8:
mov ecx, ebx
shr ecx, 1
mov dword ptr [ebp + 020h], ecx
jmp short loc_7c8eee
loc_7c8ec1:
lea edx, [ebx - 1]
mov dword ptr [ebp + 020h], edx
jmp short loc_7c8eee
loc_7c8ec9:
mov eax, 0AAAAAAABh
mul ebx
shr edx, 1
mov dword ptr [ebp + 020h], edx
jmp short loc_7c8eee
loc_7c8ed7:
lea eax, [ebx - 2]
mov dword ptr [ebp + 020h], eax
jmp short loc_7c8eee
loc_7c8edf:
lea ecx, [ebx - 2]
mov dword ptr [ebp + 020h], ecx
jmp short loc_7c8eee
loc_7c8ee7:
mov dword ptr [ebp + 020h], 0
loc_7c8eee:
mov edx, dword ptr [edi + 8]
mov dword ptr [ebp + 8], edx
xor edx, edx
mov dword ptr [ebp + 010h], edx
mov dword ptr [ebp + 014h], edx
mov dword ptr [ebp + 0Ch], edx
mov eax, dword ptr [esp + 030h]
cmp eax, edx
je near ptr loc_7c8f97
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebp], ebx
mov dword ptr [ebp + 01Ch], eax
mov eax, dword ptr [esi]
cmp eax, edx
je short loc_7c8f46
mov eax, dword ptr [edi]
mov ecx, dword ptr [esp + 030h]
cmp ebx, edx
je short loc_7c8f61
mov dword ptr [esp + 02Ch], ebx
loc_7c8f29:
mov dx, word ptr [eax]
add eax, 2
sub dx, word ptr [esi]
add ecx, 2
mov word ptr [ecx - 2], dx
mov edx, dword ptr [esp + 02Ch]
dec edx
mov dword ptr [esp + 02Ch], edx
jne short loc_7c8f29
jmp short loc_7c8f61
loc_7c8f46:
mov esi, dword ptr [edi]
mov edi, dword ptr [esp + 030h]
lea ecx, [ebx + ebx*1]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [esp + 014h]
loc_7c8f61:
mov ecx, dword ptr [esp + 028h]
lea eax, [ecx + 018h]
mov dword ptr [esp + 02Ch], eax
cmp dword ptr [eax + 0Ch], 4
jne short loc_7c8f80
mov edx, dword ptr [esp + 030h]
push ebx
push edx
call near ptr __rwD3D9SortTriListIndices
add esp, 8
loc_7c8f80:
mov eax, dword ptr [esp + 030h]
lea ecx, [eax + ebx*2]
mov eax, dword ptr [esp + 010h]
add eax, ebx
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 010h], eax
jmp short loc_7c8f9d
loc_7c8f97:
mov dword ptr [ebp], edx
mov dword ptr [ebp + 01Ch], edx
loc_7c8f9d:
mov eax, dword ptr [esp + 018h]
add ebp, 024h
add edi, 0Ch
dec eax
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 018h], eax
db 0Fh,085h,0D5h,0FEh,0FFh,0FFh ; jne 0x7c8e8b
mov ebx, dword ptr [esp + 02Ch]
loc_7c8fba:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_7c8fce
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [edx]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
loc_7c8fce:
mov ebp, dword ptr [esp + 024h]
mov ecx, dword ptr ds:[unk_c978a8]
mov edx, dword ptr ds:[unk_c978a4]
mov edi, dword ptr [ebp + 018h]
mov eax, dword ptr [edx + ebp*1]
mov esi, dword ptr [ecx + edi*1]
mov dword ptr [esp + 024h], eax
test esi, esi
je short loc_7c9021
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
je short loc_7c8ffe
mov edx, dword ptr [esi + 024h]
mov dword ptr [esi + 01Ch], edx
jmp short loc_7c9004
loc_7c8ffe:
mov ecx, dword ptr [esi + 4]
mov dword ptr [esi + 01Ch], ecx
loc_7c9004:
test eax, eax
je short loc_7c901a
push ebp
call near ptr __rwD3D9SkinUseVertexShader
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [esp + 028h]
add esp, 4
jmp short loc_7c9021
loc_7c901a:
mov dword ptr [esi + 020h], 0
loc_7c9021:
mov edx, dword ptr [edi + 014h]
xor ecx, ecx
test eax, eax
setne cl
push ecx
push ebx
push ebp
mov dword ptr [ebx + 03Ch], edx
call near ptr __rpD3D9SkinAtomicCreateVertexBuffer
mov eax, dword ptr [esi + 020h]
add esp, 0Ch
test eax, eax
jne short loc_7c9098
mov ecx, dword ptr [edi + 8]
mov eax, 2
mov edx, ecx
and edx, 010h
cmp dl, 010h
jne short loc_7c9057
mov eax, 6
loc_7c9057:
and ecx, 8
cmp cl, 8
jne short loc_7c9061
or al, cl
loc_7c9061:
mov edi, dword ptr [edi + 01Ch]
xor ecx, ecx
test edi, edi
jle short loc_7c9078
loc_7c906a:
mov edx, 010h
shl edx, cl
or eax, edx
inc ecx
cmp ecx, edi
jl short loc_7c906a
loc_7c9078:
mov ecx, dword ptr [esp + 028h]
add ecx, 018h
mov dword ptr [esp + 02Ch], ecx
mov ebx, ecx
mov dl, byte ptr [ecx + 01Eh]
test dl, dl
jne short loc_7c909d
xor edx, edx
mov dx, word ptr [ecx + 01Ch]
not edx
and eax, edx
jmp short loc_7c909d
loc_7c9098:
mov eax, 0FFFh
loc_7c909d:
mov edx, dword ptr [esp + 024h]
push eax
push edx
push ebx
push ebp
call near ptr __rpD3D9SkinGeometryReinstance
mov eax, dword ptr [esp + 038h]
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7c90bc:
dd offset loc_7c8eb8
dd offset loc_7c8ec1
dd offset loc_7c8ec9
dd offset loc_7c8ed7
dd offset loc_7c8edf
.text ends
end
