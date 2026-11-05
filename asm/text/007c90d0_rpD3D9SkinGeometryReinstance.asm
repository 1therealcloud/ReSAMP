.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9GeometryGetUsageFlags:near
extern __rpD3D9VertexDeclarationInstColor:near
extern __rpD3D9VertexDeclarationInstIndicesRemap:near
extern __rpD3D9VertexDeclarationInstTangent:near
extern __rpD3D9VertexDeclarationInstV2d:near
extern __rpD3D9VertexDeclarationInstV3d:near
extern __rpD3D9VertexDeclarationInstWeights:near
extern fOne:byte
extern unk_c978a8:byte
extern unk_c978e8:byte
public __rpD3D9SkinGeometryReinstance
public loc_7c9134
public loc_7c9140
public loc_7c914e
public loc_7c9166
public loc_7c9186
public loc_7c91c0
public loc_7c91da
public loc_7c91de
public loc_7c91ef
public loc_7c91f9
public loc_7c9209
public loc_7c920c
public loc_7c9248
public loc_7c9284
public loc_7c9292
public loc_7c9295
public loc_7c92b3
public loc_7c92fa
public loc_7c9307
public loc_7c9336
public loc_7c933c
public loc_7c934b
public loc_7c934e
public loc_7c938d
public loc_7c93a5
public loc_7c93bb
public loc_7c93ca
public loc_7c93e0
public loc_7c93f8
public loc_7c940f
public loc_7c942e
public loc_7c9432
public loc_7c9476
public loc_7c9483
public loc_7c9492
public loc_7c9495
public loc_7c94d1
public loc_7c94e7
public loc_7c94f5
public loc_7c94f8
public loc_7c953a
public loc_7c9557
public loc_7c9566
public loc_7c9577
public loc_7c957a
public loc_7c95b0
public loc_7c95bc
public loc_7c95cf
public loc_7c95dd
public loc_7c95e0
public loc_7c960c
public loc_7c9643
public loc_7c9654
public loc_7c966d
public loc_7c9676
.text segment byte public use32 'CODE'
__rpD3D9SkinGeometryReinstance:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 01BCh
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov esi, dword ptr [eax + 018h]
push esi
mov dword ptr [esp + 018h], esi
call near ptr _RpD3D9GeometryGetUsageFlags
mov ecx, dword ptr ds:[unk_c978a8]
mov ebx, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [ecx + esi*1]
add esp, 4
mov dword ptr [esp + 010h], edx
lea edx, [esp + 0Ch]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ebx + 034h]
push edx
lea edx, [esp + 03Ch]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 010h]
mov al, byte ptr [esp + 03Ch]
mov dl, 011h
xor edi, edi
db 03Ah,0C2h ; cmp al, dl
mov dword ptr [esp + 02Ch], edi
je short loc_7c914e
lea ecx, [esp + 038h]
loc_7c9134:
xor eax, eax
mov ax, word ptr [ecx]
cmp eax, edi
jb short loc_7c9140
lea edi, [eax + 1]
loc_7c9140:
mov al, byte ptr [ecx + 0Ch]
add ecx, 8
db 03Ah,0C2h ; cmp al, dl
jne short loc_7c9134
mov dword ptr [esp + 02Ch], edi
loc_7c914e:
xor eax, eax
xor ecx, ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 0Ch], ecx
test edi, edi
mov dword ptr [esp + 01Ch], eax
jbe near ptr loc_7c91ef
loc_7c9166:
mov edx, dword ptr [ebp + 014h]
lea eax, [ecx + 1]
shl eax, 4
add eax, ebx
cmp edx, 0FFFh
je short loc_7c9186
mov esi, dword ptr [ebp + 014h]
xor edx, edx
mov dx, word ptr [eax + 0Ch]
db 085h,0D6h ; test esi, edx
je short loc_7c91de
loc_7c9186:
mov edx, dword ptr [eax + 8]
imul edx, dword ptr [ebx + 03Ch]
cmp byte ptr [eax + 0Eh], 0
jne short loc_7c91c0
mov esi, dword ptr [eax + 4]
test esi, esi
jne short loc_7c91c0
mov esi, dword ptr [ebp + 014h]
xor edx, edx
mov dx, word ptr [eax + 0Ch]
mov eax, dword ptr [eax]
lea ecx, [esp + ecx*4 + 018h]
push 02800h
push ecx
or esi, edx
mov edx, dword ptr [eax]
push 0
push 0
push eax
mov dword ptr [ebp + 014h], esi
call dword ptr [edx + 02Ch]
jmp short loc_7c91da
loc_7c91c0:
mov esi, dword ptr [eax]
lea ecx, [esp + ecx*4 + 018h]
push 0800h
push ecx
mov ebx, dword ptr [esi]
push edx
mov edx, dword ptr [eax + 4]
push edx
push esi
call dword ptr [ebx + 02Ch]
mov ebx, dword ptr [ebp + 0Ch]
loc_7c91da:
mov ecx, dword ptr [esp + 0Ch]
loc_7c91de:
inc ecx
cmp ecx, edi
mov dword ptr [esp + 0Ch], ecx
jb near ptr loc_7c9166
mov esi, dword ptr [esp + 014h]
loc_7c91ef:
mov edx, dword ptr [ebp + 014h]
test dl, 2
je short loc_7c9248
xor eax, eax
loc_7c91f9:
mov cl, byte ptr [esp + eax*8 + 03Eh]
test cl, cl
jne short loc_7c9209
mov cl, byte ptr [esp + eax*8 + 03Fh]
test cl, cl
je short loc_7c920c
loc_7c9209:
inc eax
jmp short loc_7c91f9
loc_7c920c:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 038h]
mov edx, ecx
shl edx, 4
mov edi, dword ptr [esp + ecx*4 + 018h]
xor ecx, ecx
mov edx, dword ptr [edx + ebx*1 + 018h]
mov cl, byte ptr [esp + eax*8 + 03Ch]
push edx
mov edx, dword ptr [ebx + 03Ch]
push edx
mov edx, dword ptr [esi + 05Ch]
mov edx, dword ptr [edx + 014h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 046h]
add edx, edi
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3d
mov edx, dword ptr [ebp + 014h]
add esp, 014h
loc_7c9248:
mov eax, dword ptr [esp + 010h]
test eax, eax
je near ptr loc_7c9476
mov ecx, dword ptr [eax + 020h]
test ecx, ecx
je near ptr loc_7c9476
cmp edx, 0FFFh
jne near ptr loc_7c9476
mov edx, dword ptr [eax + 4]
mov ecx, 1
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 010h]
cmp edx, ecx
jbe near ptr loc_7c9336
xor ebx, ebx
loc_7c9284:
cmp byte ptr [esp + ebx*8 + 03Eh], cl
jne short loc_7c9292
mov al, byte ptr [esp + ebx*8 + 03Fh]
test al, al
je short loc_7c9295
loc_7c9292:
inc ebx
jmp short loc_7c9284
loc_7c9295:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [ebp + 0Ch]
xor edi, edi
xor esi, esi
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [edx + 03Ch]
mov di, word ptr [esp + ebx*8 + 038h]
mov dword ptr [esp + 0Ch], esi
test eax, eax
jbe short loc_7c9307
loc_7c92b3:
mov eax, esi
shl eax, 4
fld dword ptr [eax + ecx*1]
fcomp dword ptr ds:[fOne]
lea edx, [eax + ecx*1]
fnstsw ax
and eax, 04100h
jne short loc_7c92fa
mov dword ptr [edx], 03F800000h
mov edx, dword ptr [esp + 0Ch]
shl edx, 4
xor eax, eax
mov dword ptr [edx + ecx*1 + 4], eax
mov edx, dword ptr [esp + 0Ch]
shl edx, 4
mov dword ptr [edx + ecx*1 + 8], eax
mov edx, dword ptr [esp + 0Ch]
shl edx, 4
mov dword ptr [edx + ecx*1 + 0Ch], eax
mov esi, dword ptr [esp + 0Ch]
loc_7c92fa:
mov eax, dword ptr [ebp + 0Ch]
inc esi
mov dword ptr [esp + 0Ch], esi
cmp esi, dword ptr [eax + 03Ch]
jb short loc_7c92b3
loc_7c9307:
mov eax, dword ptr [ebp + 0Ch]
mov edx, edi
shl edx, 4
mov esi, dword ptr [esp + edi*4 + 018h]
mov edx, dword ptr [edx + eax*1 + 018h]
mov eax, dword ptr [eax + 03Ch]
push edx
push eax
push ecx
xor ecx, ecx
mov cx, word ptr [esp + ebx*8 + 046h]
xor edx, edx
mov dl, byte ptr [esp + ebx*8 + 048h]
add ecx, esi
push ecx
push edx
call near ptr __rpD3D9VertexDeclarationInstWeights
add esp, 014h
loc_7c9336:
xor edx, edx
mov dword ptr [esp + 020h], edx
loc_7c933c:
cmp byte ptr [esp + edx*8 + 03Eh], 2
jne short loc_7c934b
mov al, byte ptr [esp + edx*8 + 03Fh]
test al, al
je short loc_7c934e
loc_7c934b:
inc edx
jmp short loc_7c933c
loc_7c934e:
mov ecx, 03Fh
xor eax, eax
lea edi, [esp + 0C8h]
xor ebx, ebx
rep stosd
stosw
mov bx, word ptr [esp + edx*8 + 038h]
mov dword ptr [esp + 020h], edx
stosb
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 030h], ebx
mov eax, dword ptr [edi + 034h]
test eax, eax
mov eax, dword ptr [ebp + 010h]
je short loc_7c93ca
mov esi, dword ptr [edi + 030h]
xor ecx, ecx
mov cl, byte ptr [esi]
cmp ecx, dword ptr [eax + 4]
jl short loc_7c938d
mov byte ptr [esi], 0
loc_7c938d:
mov eax, dword ptr [eax + 4]
mov esi, dword ptr [edi + 030h]
xor ecx, ecx
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 0Ch], ecx
jbe near ptr loc_7c9432
loc_7c93a5:
mov al, byte ptr [esi + ecx*1]
cmp al, 0FFh
jae short loc_7c93bb
mov dl, 3
imul dl
mov edx, dword ptr [esp + 020h]
mov byte ptr [esp + ecx*1 + 0C8h], al
loc_7c93bb:
mov eax, dword ptr [esp + 010h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 0Ch], ecx
jb short loc_7c93a5
jmp short loc_7c9432
loc_7c93ca:
mov esi, dword ptr [eax + 4]
mov eax, dword ptr ds:[unk_c978e8]
xor ecx, ecx
cmp esi, eax
ja short loc_7c93f8
test esi, esi
mov dword ptr [esp + 0Ch], ecx
jbe short loc_7c9432
loc_7c93e0:
mov al, cl
mov dl, 3
imul dl
mov byte ptr [esp + ecx*1 + 0C8h], al
inc ecx
cmp ecx, esi
jb short loc_7c93e0
mov dword ptr [esp + 0Ch], ecx
jmp short loc_7c942e
loc_7c93f8:
mov edx, dword ptr [esp + 034h]
mov esi, dword ptr [edi + 8]
test edx, edx
mov byte ptr [esp + 0C8h], 0
mov dword ptr [esp + 0Ch], ecx
jbe short loc_7c942e
loc_7c940f:
mov al, cl
mov bl, 3
imul bl
xor ebx, ebx
mov bl, byte ptr [esi + ecx*1]
inc ecx
cmp ecx, edx
mov dword ptr [esp + 0Ch], ecx
mov byte ptr [esp + ebx*1 + 0C8h], al
jb short loc_7c940f
mov ebx, dword ptr [esp + 030h]
loc_7c942e:
mov edx, dword ptr [esp + 020h]
loc_7c9432:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, ebx
shl ecx, 4
mov ecx, dword ptr [ecx + eax*1 + 018h]
mov eax, dword ptr [eax + 03Ch]
push ecx
lea ecx, [esp + 0CCh]
push eax
mov eax, dword ptr [edi + 014h]
mov edi, dword ptr [esp + ebx*4 + 020h]
push ecx
xor ecx, ecx
push eax
mov cx, word ptr [esp + edx*8 + 04Ah]
xor eax, eax
mov al, byte ptr [esp + edx*8 + 04Ch]
add ecx, edi
push ecx
push eax
call near ptr __rpD3D9VertexDeclarationInstIndicesRemap
mov ebx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [ebp + 014h]
add esp, 018h
loc_7c9476:
test byte ptr [esi + 8], 010h
je short loc_7c94d1
test dl, 4
je short loc_7c94d1
xor eax, eax
loc_7c9483:
cmp byte ptr [esp + eax*8 + 03Eh], 3
jne short loc_7c9492
mov cl, byte ptr [esp + eax*8 + 03Fh]
test cl, cl
je short loc_7c9495
loc_7c9492:
inc eax
jmp short loc_7c9483
loc_7c9495:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 038h]
mov edx, ecx
shl edx, 4
mov edi, dword ptr [esp + ecx*4 + 018h]
xor ecx, ecx
mov edx, dword ptr [edx + ebx*1 + 018h]
mov cl, byte ptr [esp + eax*8 + 03Ch]
push edx
mov edx, dword ptr [ebx + 03Ch]
push edx
mov edx, dword ptr [esi + 05Ch]
mov edx, dword ptr [edx + 018h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 046h]
add edx, edi
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3d
mov edx, dword ptr [ebp + 014h]
add esp, 014h
loc_7c94d1:
test dword ptr [esp + 028h], 010000h
je short loc_7c953a
test edx, 0FF2h
je short loc_7c953a
xor eax, eax
mov cl, 6
loc_7c94e7:
cmp byte ptr [esp + eax*8 + 03Eh], cl
jne short loc_7c94f5
mov dl, byte ptr [esp + eax*8 + 03Fh]
test dl, dl
je short loc_7c94f8
loc_7c94f5:
inc eax
jmp short loc_7c94e7
loc_7c94f8:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 038h]
mov edx, ecx
shl edx, 4
mov edi, dword ptr [esp + ecx*4 + 018h]
xor ecx, ecx
mov edx, dword ptr [edx + ebx*1 + 018h]
mov cl, byte ptr [esp + eax*8 + 03Ch]
push edx
mov edx, dword ptr [esp + 028h]
push ebx
mov edx, dword ptr [esi + edx*4 + 030h]
push edx
mov edx, dword ptr [esi + 05Ch]
mov edx, dword ptr [edx + 014h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 04Ah]
add edx, edi
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstTangent
mov edx, dword ptr [ebp + 014h]
add esp, 018h
loc_7c953a:
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_7c95bc
test edx, 0FF0h
je short loc_7c95bc
xor esi, esi
test eax, eax
jbe short loc_7c95bc
mov eax, dword ptr [esp + 014h]
lea edi, [eax + 034h]
loc_7c9557:
mov eax, 010h
mov ecx, esi
shl eax, cl
db 085h,0C2h ; test edx, eax
je short loc_7c95b0
xor eax, eax
loc_7c9566:
cmp byte ptr [esp + eax*8 + 03Eh], 5
jne short loc_7c9577
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 03Fh]
cmp ecx, esi
je short loc_7c957a
loc_7c9577:
inc eax
jmp short loc_7c9566
loc_7c957a:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 038h]
mov edx, ecx
shl edx, 4
mov edx, dword ptr [edx + ebx*1 + 018h]
push edx
mov edx, dword ptr [ebx + 03Ch]
push edx
mov edx, dword ptr [edi]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 046h]
add edx, dword ptr [esp + ecx*4 + 024h]
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 048h]
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV2d
mov edx, dword ptr [ebp + 014h]
add esp, 014h
loc_7c95b0:
mov eax, dword ptr [esp + 024h]
inc esi
add edi, 4
cmp esi, eax
jb short loc_7c9557
loc_7c95bc:
mov eax, dword ptr [esp + 014h]
test byte ptr [eax + 8], 8
je short loc_7c9643
test dl, 8
je short loc_7c9643
xor ecx, ecx
mov al, 0Ah
loc_7c95cf:
cmp byte ptr [esp + ecx*8 + 03Eh], al
jne short loc_7c95dd
mov dl, byte ptr [esp + ecx*8 + 03Fh]
test dl, dl
je short loc_7c95e0
loc_7c95dd:
inc ecx
jmp short loc_7c95cf
loc_7c95e0:
mov esi, dword ptr [ebp + 0Ch]
xor eax, eax
mov ax, word ptr [esp + ecx*8 + 038h]
xor ebx, ebx
mov bx, word ptr [esp + ecx*8 + 03Ah]
mov edx, dword ptr [esi + 4]
mov ecx, eax
lea eax, [esp + eax*4 + 018h]
shl ecx, 4
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 028h], eax
mov edi, dword ptr [ecx + esi*1 + 018h]
add esi, 044h
loc_7c960c:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push edi
mov edx, dword ptr [ecx + 030h]
lea ecx, [edx + eax*4]
mov edx, dword ptr [esi + 014h]
imul eax, edi
push edx
push ecx
mov ecx, dword ptr [esp + 034h]
add eax, dword ptr [ecx]
add eax, ebx
push eax
call near ptr __rpD3D9VertexDeclarationInstColor
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 020h]
add esp, 010h
add esi, 024h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_7c960c
loc_7c9643:
mov edi, dword ptr [esp + 02Ch]
xor eax, eax
test edi, edi
mov dword ptr [esp + 0Ch], eax
jbe short loc_7c9676
mov esi, dword ptr [ebp + 0Ch]
loc_7c9654:
mov ecx, dword ptr [esp + eax*4 + 018h]
test ecx, ecx
je short loc_7c966d
inc eax
shl eax, 4
mov eax, dword ptr [eax + esi*1]
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 030h]
mov eax, dword ptr [esp + 0Ch]
loc_7c966d:
inc eax
cmp eax, edi
mov dword ptr [esp + 0Ch], eax
jb short loc_7c9654
loc_7c9676:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h
.text ends
end
