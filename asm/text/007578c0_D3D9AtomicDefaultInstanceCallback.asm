.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexElementSortCB:near
extern _RpD3D9GeometryGetUsageFlags:near
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DestroyVertexBuffer:near
extern _RwD3D9DynamicVertexBufferCreate:near
extern _RwD3D9DynamicVertexBufferDestroy:near
extern __rpD3D9AddDynamicGeometry:near
extern __rpD3D9VertexDeclarationInstColor:near
extern __rpD3D9VertexDeclarationInstTangent:near
extern __rpD3D9VertexDeclarationInstV2d:near
extern __rpD3D9VertexDeclarationInstV3d:near
extern __rpD3D9VertexDeclarationInstV3dMorph:near
extern _qsort:near
extern fZero:byte
extern unk_c9bf1c:byte
extern unk_c9bfd4:byte
extern unk_c9bfec:byte
public _D3D9AtomicDefaultInstanceCallback
public loc_757910
public loc_757942
public loc_757957
public loc_757959
public loc_75795b
public loc_75798d
public loc_7579ac
public loc_7579bb
public loc_7579db
public loc_7579ec
public loc_7579f9
public loc_7579fc
public loc_757a4a
public loc_757a4d
public loc_757a79
public loc_757a84
public loc_757a9f
public loc_757aad
public loc_757ab0
public loc_757ae8
public loc_757af6
public loc_757b05
public loc_757b08
public loc_757b5f
public loc_757b77
public loc_757b7a
public loc_757ba6
public loc_757bb0
public loc_757bc2
public loc_757bd0
public loc_757bde
public loc_757be2
public loc_757c31
public loc_757c56
public loc_757c6b
public loc_757c79
public loc_757c8a
public loc_757c9f
public loc_757ca5
public loc_757cb2
public loc_757cbb
public loc_757cc8
public loc_757ce0
public loc_757d07
public loc_757d13
public loc_757d21
public loc_757d50
public loc_757d85
public loc_757d9d
public loc_757dbb
public loc_757dd4
public loc_757de5
public loc_757dfb
public loc_757e04
public loc_757e2b
public loc_757e33
public loc_757e87
public loc_757e97
public loc_757e9a
public loc_757ea0
public loc_757ec1
public loc_757ed5
public loc_757ed8
public loc_757f34
public loc_757f43
public loc_757f46
public loc_757f84
public loc_757fb7
public loc_757fdf
public loc_757fee
public loc_757ff1
public loc_758024
public loc_75803c
public loc_75804b
public loc_75804e
public loc_758081
public loc_7580c9
public loc_7580d6
public loc_7580e2
public loc_75810d
public loc_758126
public loc_758137
public loc_75813a
public loc_758171
public loc_758181
public loc_75819b
public loc_7581aa
public loc_7581ad
public loc_7581fe
public loc_75820c
public loc_758225
public loc_758232
.text segment byte public use32 'CODE'
_D3D9AtomicDefaultInstanceCallback:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0D4h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov ebx, dword ptr [eax + 018h]
push ebx
mov dword ptr [esp + 018h], ebx
mov ecx, dword ptr [ebx + 8]
mov dword ptr [esp + 028h], ecx
call near ptr _RpD3D9GeometryGetUsageFlags
mov edx, dword ptr [ebx + 01Ch]
mov edi, dword ptr [ebp + 0Ch]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ebp + 010h]
add esp, 4
mov dword ptr [esp + 034h], edx
test eax, eax
jne near ptr loc_757ce0
mov eax, dword ptr [ebx + 014h]
mov dword ptr [edi + 03Ch], eax
xor eax, eax
mov dword ptr [esp + 0Ch], eax
xor edx, edx
loc_757910:
lea esi, [eax + 1]
shl esi, 4
add esi, edi
mov ecx, dword ptr [esi]
cmp ecx, edx
je short loc_75795b
shl eax, 4
cmp byte ptr [eax + edi*1 + 01Eh], 0
je short loc_757942
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 8]
push edx
push ecx
mov ecx, dword ptr [edi + 03Ch]
imul ecx, eax
push ecx
push eax
call near ptr _RwD3D9DestroyVertexBuffer
add esp, 010h
jmp short loc_757957
loc_757942:
cmp dword ptr [esi + 4], edx
jne short loc_757959
mov al, byte ptr [esi + 0Fh]
test al, al
jne short loc_757959
push ecx
call near ptr _RwD3D9DynamicVertexBufferDestroy
add esp, 4
loc_757957:
xor edx, edx
loc_757959:
mov dword ptr [esi], edx
loc_75795b:
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edx
mov word ptr [esi + 0Ch], dx
mov byte ptr [esi + 0Eh], 0
mov byte ptr [esi + 0Fh], 0
mov eax, dword ptr [esp + 0Ch]
inc eax
cmp eax, 2
mov dword ptr [esp + 0Ch], eax
jb short loc_757910
mov ecx, dword ptr [ebx + 018h]
cmp ecx, 1
jg short loc_75798d
test dword ptr [esp + 020h], 0FFFh
je short loc_7579db
loc_75798d:
test dword ptr ds:[unk_c9bf1c], 010000h
je short loc_7579db
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 06Ch]
cmp eax, edx
je short loc_7579ac
cmp dword ptr [eax + 02Ch], 012Eh
je short loc_7579db
loc_7579ac:
cmp ecx, 1
jle short loc_7579bb
mov eax, dword ptr [esp + 020h]
or al, 6
mov dword ptr [esp + 020h], eax
loc_7579bb:
mov ecx, dword ptr [esp + 014h]
mov ebx, 2
push ecx
mov dword ptr [esp + 014h], 1
mov dword ptr [esp + 01Ch], ebx
call near ptr __rpD3D9AddDynamicGeometry
add esp, 4
jmp short loc_7579ec
loc_7579db:
mov ebx, 1
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 018h], ebx
loc_7579ec:
mov edx, dword ptr [esp + 020h]
test dl, 2
je short loc_7579f9
xor eax, eax
jmp short loc_7579fc
loc_7579f9:
lea eax, [ebx - 1]
loc_7579fc:
mov word ptr [esp + 040h], ax
mov esi, 1
shl eax, 4
mov cx, word ptr [eax + edi*1 + 018h]
lea eax, [eax + edi*1 + 010h]
mov word ptr [esp + 042h], cx
mov cl, byte ptr [esp + 024h]
mov byte ptr [esp + 044h], 2
mov byte ptr [esp + 045h], 0
mov byte ptr [esp + 046h], 0
mov byte ptr [esp + 047h], 0
test cl, 010h
mov dword ptr [eax + 8], 0Ch
mov word ptr [eax + 0Ch], 2
je short loc_757a9f
test dl, 4
je short loc_757a4a
xor eax, eax
jmp short loc_757a4d
loc_757a4a:
lea eax, [ebx - 1]
loc_757a4d:
mov word ptr [esp + 048h], ax
shl eax, 4
test byte ptr ds:[unk_c9bfec], 080h
mov si, word ptr [eax + edi*1 + 018h]
lea eax, [eax + edi*1 + 010h]
mov word ptr [esp + 04Ah], si
je short loc_757a79
mov byte ptr [esp + 04Ch], 0Eh
mov esi, dword ptr [eax + 8]
add esi, 4
jmp short loc_757a84
loc_757a79:
mov byte ptr [esp + 04Ch], 2
mov esi, dword ptr [eax + 8]
add esi, 0Ch
loc_757a84:
mov dword ptr [eax + 8], esi
mov byte ptr [esp + 04Dh], 0
mov byte ptr [esp + 04Eh], 3
mov byte ptr [esp + 04Fh], 0
or byte ptr [eax + 0Ch], 4
mov esi, 2
loc_757a9f:
test cl, 8
je short loc_757ae8
test dl, 8
je short loc_757aad
xor eax, eax
jmp short loc_757ab0
loc_757aad:
lea eax, [ebx - 1]
loc_757ab0:
mov word ptr [esp + esi*8 + 040h], ax
shl eax, 4
inc esi
mov cx, word ptr [eax + edi*1 + 018h]
lea eax, [eax + edi*1 + 010h]
mov word ptr [esp + esi*8 + 03Ah], cx
mov byte ptr [esp + esi*8 + 03Ch], 4
mov byte ptr [esp + esi*8 + 03Dh], 0
mov byte ptr [esp + esi*8 + 03Eh], 0Ah
mov byte ptr [esp + esi*8 + 03Fh], 0
mov ecx, dword ptr [eax + 8]
add ecx, 4
or byte ptr [eax + 0Ch], 8
mov dword ptr [eax + 8], ecx
loc_757ae8:
mov eax, dword ptr [esp + 034h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 0Ch], ecx
jbe short loc_757b5f
loc_757af6:
mov eax, 010h
shl eax, cl
db 085h,0C2h ; test edx, eax
je short loc_757b05
xor eax, eax
jmp short loc_757b08
loc_757b05:
lea eax, [ebx - 1]
loc_757b08:
mov word ptr [esp + esi*8 + 040h], ax
shl eax, 4
inc esi
mov dx, word ptr [eax + edi*1 + 018h]
lea eax, [eax + edi*1 + 010h]
mov word ptr [esp + esi*8 + 03Ah], dx
mov byte ptr [esp + esi*8 + 03Ch], 1
mov byte ptr [esp + esi*8 + 03Dh], 0
mov byte ptr [esp + esi*8 + 03Eh], 5
mov byte ptr [esp + esi*8 + 03Fh], cl
mov edx, dword ptr [eax + 8]
add edx, 8
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esp + 0Ch]
mov edx, 010h
shl edx, cl
or word ptr [eax + 0Ch], dx
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 020h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 0Ch], ecx
jb short loc_757af6
loc_757b5f:
test edx, 010000h
je short loc_757bc2
test eax, eax
jbe short loc_757bc2
test edx, 0FF2h
je short loc_757b77
xor eax, eax
jmp short loc_757b7a
loc_757b77:
lea eax, [ebx - 1]
loc_757b7a:
mov word ptr [esp + esi*8 + 040h], ax
shl eax, 4
mov cx, word ptr [eax + edi*1 + 018h]
lea eax, [eax + edi*1 + 018h]
mov word ptr [esp + esi*8 + 042h], cx
mov cl, byte ptr ds:[unk_c9bfec]
test cl, cl
jns short loc_757ba6
mov byte ptr [esp + esi*8 + 044h], 0Eh
mov ecx, dword ptr [eax]
add ecx, 4
jmp short loc_757bb0
loc_757ba6:
mov byte ptr [esp + esi*8 + 044h], 2
mov ecx, dword ptr [eax]
add ecx, 0Ch
loc_757bb0:
mov dword ptr [eax], ecx
mov byte ptr [esp + esi*8 + 045h], 0
mov byte ptr [esp + esi*8 + 046h], 6
mov byte ptr [esp + esi*8 + 047h], 0
inc esi
loc_757bc2:
cmp ebx, 1
jbe short loc_757be2
mov edx, ebx
shl edx, 4
lea eax, [edx + edi*1 + 8]
loc_757bd0:
cmp dword ptr [eax], 0
jne short loc_757bde
dec ebx
sub eax, 010h
cmp ebx, 1
ja short loc_757bd0
loc_757bde:
mov dword ptr [esp + 018h], ebx
loc_757be2:
push offset _D3D9VertexElementSortCB
push 8
lea eax, [esp + 048h]
push esi
push eax
call near ptr _qsort
lea ecx, [edi + 034h]
lea edx, [esp + 050h]
push ecx
push edx
mov word ptr [esp + esi*8 + 058h], 0FFh
mov word ptr [esp + esi*8 + 05Ah], 0
mov byte ptr [esp + esi*8 + 05Ch], 011h
mov byte ptr [esp + esi*8 + 05Dh], 0
mov byte ptr [esp + esi*8 + 05Eh], 0
mov byte ptr [esp + esi*8 + 05Fh], 0
call near ptr _RwD3D9CreateVertexDeclaration
add esp, 018h
xor esi, esi
test ebx, ebx
mov dword ptr [esp + 0Ch], esi
jbe short loc_757c8a
loc_757c31:
mov ecx, dword ptr [edi + 03Ch]
lea eax, [esi + 1]
shl eax, 4
add eax, edi
mov edx, dword ptr [eax + 8]
imul ecx, edx
cmp dword ptr [esp + 010h], 0
je short loc_757c56
test esi, esi
je short loc_757c6b
test byte ptr ds:[unk_c9bfd4], 1
je short loc_757c6b
loc_757c56:
lea esi, [eax + 4]
mov byte ptr [eax + 0Eh], 1
push esi
push eax
push ecx
push edx
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
jmp short loc_757c79
loc_757c6b:
push eax
push ecx
mov byte ptr [eax + 0Eh], 0
call near ptr _RwD3D9DynamicVertexBufferCreate
add esp, 8
loc_757c79:
test eax, eax
je short loc_757cb2
mov esi, dword ptr [esp + 0Ch]
inc esi
cmp esi, ebx
mov dword ptr [esp + 0Ch], esi
jb short loc_757c31
loc_757c8a:
cmp ebx, 1
jbe short loc_757cbb
test byte ptr ds:[unk_c9bfd4], 1
je short loc_757c9f
mov dword ptr [edi + 030h], 1
loc_757c9f:
mov ecx, dword ptr [edi + 4]
lea eax, [edi + 054h]
loc_757ca5:
mov edx, dword ptr [eax - 010h]
mov dword ptr [eax], edx
add eax, 024h
dec ecx
jne short loc_757ca5
jmp short loc_757d21
loc_757cb2:
xor eax, eax
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_757cbb:
mov esi, dword ptr [edi + 4]
mov dword ptr [edi + 030h], 0
lea ecx, [edi + 054h]
loc_757cc8:
mov eax, dword ptr [edi + 014h]
xor edx, edx
div dword ptr [edi + 018h]
mov edx, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edx
dec esi
mov dword ptr [ecx - 024h], eax
jne short loc_757cc8
jmp short loc_757d21
loc_757ce0:
mov eax, dword ptr [edi + 034h]
lea edx, [esp + 0Ch]
push edx
lea edx, [esp + 044h]
mov ecx, dword ptr [eax]
push edx
push eax
call dword ptr [ecx + 010h]
mov al, byte ptr [esp + 044h]
mov dl, 011h
xor ebx, ebx
db 03Ah,0C2h ; cmp al, dl
mov dword ptr [esp + 018h], ebx
je short loc_757d21
lea ecx, [esp + 040h]
loc_757d07:
xor eax, eax
mov ax, word ptr [ecx]
cmp eax, ebx
jb short loc_757d13
lea ebx, [eax + 1]
loc_757d13:
mov al, byte ptr [ecx + 0Ch]
add ecx, 8
db 03Ah,0C2h ; cmp al, dl
jne short loc_757d07
mov dword ptr [esp + 018h], ebx
loc_757d21:
xor eax, eax
mov dword ptr [esp + 0Ch], 2
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_757d85
xor ecx, ecx
mov dword ptr [esp + 01Ch], 0FFFh
test ebx, ebx
mov dword ptr [esp + 0Ch], ecx
jbe near ptr loc_757e04
loc_757d50:
lea eax, [ecx + 1]
lea ecx, [esp + ecx*4 + 028h]
shl eax, 4
add eax, edi
push 0800h
push ecx
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax]
imul ecx, dword ptr [edi + 03Ch]
mov eax, dword ptr [eax + 4]
mov esi, dword ptr [edx]
push ecx
push eax
push edx
call dword ptr [esi + 02Ch]
mov ecx, dword ptr [esp + 0Ch]
inc ecx
cmp ecx, ebx
mov dword ptr [esp + 0Ch], ecx
jb short loc_757d50
jmp short loc_757e04
loc_757d85:
mov ecx, dword ptr [esp + 014h]
xor eax, eax
xor edx, edx
mov ax, word ptr [ecx + 0Ch]
mov dword ptr [esp + 0Ch], edx
test ebx, ebx
mov dword ptr [esp + 01Ch], eax
jbe short loc_757e04
loc_757d9d:
mov esi, dword ptr [esp + 01Ch]
lea eax, [edx + 1]
shl eax, 4
add eax, edi
cmp esi, 0FFFh
je short loc_757dbb
xor ecx, ecx
mov cx, word ptr [eax + 0Ch]
db 085h,0CEh ; test esi, ecx
je short loc_757dfb
loc_757dbb:
mov ecx, dword ptr [eax + 8]
mov bl, byte ptr [eax + 0Eh]
imul ecx, dword ptr [edi + 03Ch]
test bl, bl
lea edx, [esp + edx*4 + 028h]
je short loc_757dd4
push 0800h
jmp short loc_757de5
loc_757dd4:
xor ebx, ebx
push 02800h
mov bx, word ptr [eax + 0Ch]
or esi, ebx
mov dword ptr [esp + 020h], esi
loc_757de5:
mov esi, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push edx
push ecx
mov ebx, dword ptr [esi]
push eax
push esi
call dword ptr [ebx + 02Ch]
mov edx, dword ptr [esp + 0Ch]
mov ebx, dword ptr [esp + 018h]
loc_757dfb:
inc edx
cmp edx, ebx
mov dword ptr [esp + 0Ch], edx
jb short loc_757d9d
loc_757e04:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 018h]
cmp eax, 1
je near ptr loc_757e9a
mov esi, dword ptr [ebp + 8]
movsx edx, word ptr [esi + 050h]
movsx ecx, word ptr [esi + 052h]
cmp edx, eax
mov dword ptr [esp + 030h], edx
jge short loc_757e2b
cmp ecx, eax
jl short loc_757e33
loc_757e2b:
xor ecx, ecx
xor edx, edx
mov dword ptr [esp + 030h], edx
loc_757e33:
fld dword ptr [esi + 05Ch]
fmul dword ptr [esi + 058h]
cmp edx, ecx
fstp dword ptr [esp + 010h]
je short loc_757ea0
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_757ea0
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 014h]
lea ebx, [ecx*8]
lea esi, [eax*8]
sub ebx, ecx
sub esi, eax
mov eax, dword ptr [edx + 05Ch]
shl esi, 2
shl ebx, 2
mov edx, dword ptr [eax + esi*1 + 014h]
mov eax, dword ptr [ebx + eax*1 + 014h]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 03Ch], eax
xor eax, eax
loc_757e87:
mov cl, byte ptr [esp + eax*8 + 046h]
test cl, cl
jne short loc_757e97
mov cl, byte ptr [esp + eax*8 + 047h]
test cl, cl
je short loc_757ed8
loc_757e97:
inc eax
jmp short loc_757e87
loc_757e9a:
xor edx, edx
mov dword ptr [esp + 030h], edx
loc_757ea0:
test byte ptr [esp + 01Ch], 2
je near ptr loc_757fb7
mov ecx, dword ptr [esp + 014h]
lea eax, [edx*8]
sub eax, edx
mov edx, dword ptr [ecx + 05Ch]
mov edx, dword ptr [edx + eax*4 + 014h]
xor eax, eax
loc_757ec1:
mov cl, byte ptr [esp + eax*8 + 046h]
test cl, cl
jne short loc_757ed5
mov cl, byte ptr [esp + eax*8 + 047h]
test cl, cl
je near ptr loc_757f84
loc_757ed5:
inc eax
jmp short loc_757ec1
loc_757ed8:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 040h]
mov edx, ecx
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [edi + 03Ch]
push edx
mov edx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [esp + 048h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 056h]
add edx, dword ptr [esp + ecx*4 + 03Ch]
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 058h]
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3dMorph
mov al, byte ptr [esp + 040h]
add esp, 01Ch
test al, 010h
je near ptr loc_758024
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 05Ch]
mov esi, dword ptr [eax + esi*1 + 018h]
mov ebx, dword ptr [ebx + eax*1 + 018h]
xor eax, eax
loc_757f34:
cmp byte ptr [esp + eax*8 + 046h], 3
jne short loc_757f43
mov cl, byte ptr [esp + eax*8 + 047h]
test cl, cl
je short loc_757f46
loc_757f43:
inc eax
jmp short loc_757f34
loc_757f46:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 040h]
mov edx, ecx
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [edi + 03Ch]
push edx
mov edx, dword ptr [esp + 018h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 04Eh]
push ebx
mov ebx, dword ptr [esp + ecx*4 + 038h]
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 054h]
add edx, ebx
push esi
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3dMorph
add esp, 01Ch
jmp near ptr loc_758024
loc_757f84:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 040h]
mov esi, ecx
shl esi, 4
mov ebx, dword ptr [esp + ecx*4 + 028h]
xor ecx, ecx
mov esi, dword ptr [esi + edi*1 + 018h]
mov cl, byte ptr [esp + eax*8 + 044h]
push esi
mov esi, dword ptr [edi + 03Ch]
push esi
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 04Eh]
add edx, ebx
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3d
add esp, 014h
loc_757fb7:
test byte ptr [esp + 024h], 010h
je short loc_758024
test byte ptr [esp + 01Ch], 4
je short loc_758024
mov eax, dword ptr [esp + 030h]
lea edx, [eax*8]
sub edx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 05Ch]
xor eax, eax
mov edx, dword ptr [ecx + edx*4 + 018h]
loc_757fdf:
cmp byte ptr [esp + eax*8 + 046h], 3
jne short loc_757fee
mov cl, byte ptr [esp + eax*8 + 047h]
test cl, cl
je short loc_757ff1
loc_757fee:
inc eax
jmp short loc_757fdf
loc_757ff1:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 040h]
mov esi, ecx
shl esi, 4
mov ebx, dword ptr [esp + ecx*4 + 028h]
xor ecx, ecx
mov esi, dword ptr [esi + edi*1 + 018h]
mov cl, byte ptr [esp + eax*8 + 044h]
push esi
mov esi, dword ptr [edi + 03Ch]
push esi
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 04Eh]
add edx, ebx
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3d
add esp, 014h
loc_758024:
test byte ptr [esp + 024h], 8
je near ptr loc_7580c9
test byte ptr [esp + 01Ch], 8
je near ptr loc_7580e2
xor eax, eax
loc_75803c:
cmp byte ptr [esp + eax*8 + 046h], 0Ah
jne short loc_75804b
mov cl, byte ptr [esp + eax*8 + 047h]
test cl, cl
je short loc_75804e
loc_75804b:
inc eax
jmp short loc_75803c
loc_75804e:
mov edx, dword ptr [esp + 014h]
lea esi, [edi + 044h]
mov ecx, dword ptr [edx + 030h]
xor edx, edx
mov dx, word ptr [esp + eax*8 + 040h]
mov dword ptr [esp + 038h], ecx
lea ecx, [esp + eax*8 + 040h]
shl edx, 4
mov dword ptr [esp + 03Ch], ecx
mov ecx, dword ptr [edi + 4]
mov ebx, dword ptr [edx + edi*1 + 018h]
lea edx, [esp + eax*8 + 042h]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 024h], edx
loc_758081:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 038h]
push ebx
push ecx
lea ecx, [edx + eax*4]
imul eax, ebx
push ecx
mov ecx, dword ptr [esp + 048h]
xor edx, edx
mov dx, word ptr [ecx]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + edx*4 + 034h]
add edx, eax
xor eax, eax
mov ax, word ptr [ecx]
add edx, eax
push edx
call near ptr __rpD3D9VertexDeclarationInstColor
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 020h]
add esp, 010h
add esi, 024h
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_758081
jmp short loc_7580e2
loc_7580c9:
mov eax, dword ptr [ebp + 010h]
test eax, eax
jne short loc_7580e2
mov ecx, dword ptr [edi + 4]
lea eax, [edi + 04Ch]
loc_7580d6:
mov dword ptr [eax], 0
add eax, 024h
dec ecx
jne short loc_7580d6
loc_7580e2:
mov eax, dword ptr [esp + 034h]
test eax, eax
je near ptr loc_758181
test dword ptr [esp + 01Ch], 0FF0h
je near ptr loc_758181
xor esi, esi
test eax, eax
jbe short loc_758181
mov edx, dword ptr [esp + 014h]
add edx, 034h
mov dword ptr [esp + 010h], edx
loc_75810d:
mov edx, 010h
mov ecx, esi
shl edx, cl
mov ecx, dword ptr [esp + 01Ch]
db 085h,0D1h ; test ecx, edx
je short loc_758171
mov edx, dword ptr [esp + 010h]
xor eax, eax
mov edx, dword ptr [edx]
loc_758126:
cmp byte ptr [esp + eax*8 + 046h], 5
jne short loc_758137
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 047h]
cmp ecx, esi
je short loc_75813a
loc_758137:
inc eax
jmp short loc_758126
loc_75813a:
xor ecx, ecx
mov cx, word ptr [esp + eax*8 + 040h]
mov ebx, ecx
shl ebx, 4
mov ebx, dword ptr [ebx + edi*1 + 018h]
push ebx
mov ebx, dword ptr [edi + 03Ch]
push ebx
mov ebx, dword ptr [esp + ecx*4 + 030h]
push edx
xor edx, edx
mov dx, word ptr [esp + eax*8 + 04Eh]
xor ecx, ecx
mov cl, byte ptr [esp + eax*8 + 050h]
add edx, ebx
push edx
push ecx
call near ptr __rpD3D9VertexDeclarationInstV2d
mov eax, dword ptr [esp + 048h]
add esp, 014h
loc_758171:
mov edx, dword ptr [esp + 010h]
inc esi
add edx, 4
cmp esi, eax
mov dword ptr [esp + 010h], edx
jb short loc_75810d
loc_758181:
test dword ptr [esp + 020h], 010000h
je short loc_7581fe
test eax, eax
jbe short loc_7581fe
test dword ptr [esp + 01Ch], 0FF2h
je short loc_7581fe
xor ecx, ecx
loc_75819b:
cmp byte ptr [esp + ecx*8 + 046h], 6
jne short loc_7581aa
mov al, byte ptr [esp + ecx*8 + 047h]
test al, al
je short loc_7581ad
loc_7581aa:
inc ecx
jmp short loc_75819b
loc_7581ad:
xor eax, eax
mov esi, dword ptr [esp + 014h]
mov ax, word ptr [esp + ecx*8 + 040h]
mov edx, eax
shl edx, 4
mov edx, dword ptr [edx + edi*1 + 018h]
push edx
mov edx, dword ptr [esp + 038h]
push edi
mov edx, dword ptr [esi + edx*4 + 030h]
push edx
mov edx, dword ptr [esp + 03Ch]
lea ebx, [edx*8]
sub ebx, edx
mov edx, dword ptr [esi + 05Ch]
mov edx, dword ptr [edx + ebx*4 + 014h]
mov ebx, dword ptr [esp + eax*4 + 034h]
push edx
xor edx, edx
mov dx, word ptr [esp + ecx*8 + 052h]
xor eax, eax
mov al, byte ptr [esp + ecx*8 + 054h]
add edx, ebx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstTangent
add esp, 018h
loc_7581fe:
mov ecx, dword ptr [esp + 018h]
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 0Ch], eax
jbe short loc_758232
loc_75820c:
mov ecx, dword ptr [esp + eax*4 + 028h]
test ecx, ecx
je short loc_758225
inc eax
shl eax, 4
mov eax, dword ptr [eax + edi*1]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
mov eax, dword ptr [esp + 0Ch]
loc_758225:
mov ecx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 0Ch], eax
jb short loc_75820c
loc_758232:
pop edi
pop esi
mov eax, 1
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h
.text ends
end
