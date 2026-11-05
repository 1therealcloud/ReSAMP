.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d57b0
public loc_7d57e6
public loc_7d57f4
public loc_7d5826
public loc_7d582e
public loc_7d583f
public loc_7d584f
public loc_7d586b
public loc_7d5897
public loc_7d58b8
public loc_7d58c8
public loc_7d58e2
public loc_7d58eb
public loc_7d5917
public loc_7d593a
public loc_7d594a
public loc_7d5953
public loc_7d59b1
public loc_7d59b5
public loc_7d59c9
public loc_7d59d7
public loc_7d5a5d
public loc_7d5a9c
public loc_7d5aa8
public loc_7d5ac6
public loc_7d5ad7
public loc_7d5ae6
public loc_7d5b09
public loc_7d5b16
public loc_7d5b43
public loc_7d5b63
public loc_7d5b7d
public loc_7d5bef
public loc_7d5c07
public loc_7d5c1d
public loc_7d5c2f
public loc_7d5c4d
public loc_7d5c82
public loc_7d5c88
public loc_7d5cbc
public loc_7d5ce0
public loc_7d5cfb
public loc_7d5d04
public loc_7d5d2c
public loc_7d5d4c
public loc_7d5d5d
public loc_7d5d5f
public loc_7d5d6a
public loc_7d5d80
public loc_7d5dd8
public loc_7d5dde
public loc_7d5dee
public loc_7d5e5e
public loc_7d5e91
public loc_7d5e95
public loc_7d5eb5
public loc_7d5ebd
public loc_7d5ed1
public loc_7d5ee2
public loc_7d5ee6
public loc_7d5ef9
public loc_7d5f22
public loc_7d5f7f
public loc_7d5f91
.text segment byte public use32 'CODE'
sub_7d57b0:
sub esp, 024h
mov eax, dword ptr [esp + 03Ch]
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
push esi
mov ecx, dword ptr [ebx + 070h]
mov esi, dword ptr [esp + 03Ch]
or ecx, 040h
push edi
test eax, eax
mov dword ptr [ebx + 070h], ecx
jne short loc_7d57f4
push esi
push ebx
call near ptr sub_7debd0
mov dword ptr [ebx + 01A4h], eax
add esp, 8
xor eax, eax
test esi, esi
jle short loc_7d57f4
loc_7d57e6:
mov ecx, dword ptr [ebx + 01A4h]
mov byte ptr [eax + ecx*1], al
inc eax
cmp eax, esi
jl short loc_7d57e6
loc_7d57f4:
mov edi, dword ptr [esp + 044h]
mov ebp, dword ptr [esp + 03Ch]
cmp esi, edi
jle near ptr loc_7d5dde
mov eax, dword ptr [esp + 048h]
push esi
test eax, eax
push ebx
je near ptr loc_7d5ae6
call near ptr sub_7debd0
mov ecx, eax
add esp, 8
xor eax, eax
mov dword ptr [esp + 014h], ecx
test esi, esi
jle short loc_7d582e
loc_7d5826:
mov byte ptr [eax + ecx*1], al
inc eax
cmp eax, esi
jl short loc_7d5826
loc_7d582e:
lea edx, [esi - 1]
cmp edx, edi
mov dword ptr [esp + 010h], edx
jl near ptr loc_7d58c8
jmp short loc_7d584f
loc_7d583f:
mov esi, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 014h]
loc_7d584f:
test edx, edx
mov dword ptr [esp + 01Ch], 1
jle short loc_7d58c8
mov esi, dword ptr [esp + 048h]
or edx, 0FFFFFFFFh
sub edx, ecx
lea eax, [ecx + 1]
mov dword ptr [esp + 024h], edx
loc_7d586b:
mov dl, byte ptr [eax - 1]
mov cl, byte ptr [eax]
mov ebx, edx
mov ebp, ecx
and ebx, 0FFh
and ebp, 0FFh
mov bx, word ptr [esi + ebx*2]
cmp bx, word ptr [esi + ebp*2]
jae short loc_7d5897
mov byte ptr [eax - 1], cl
mov byte ptr [eax], dl
mov dword ptr [esp + 01Ch], 0
loc_7d5897:
mov edx, dword ptr [esp + 024h]
inc eax
lea ecx, [edx + eax*1]
mov edx, dword ptr [esp + 010h]
cmp ecx, edx
jl short loc_7d586b
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_7d58b8
dec edx
cmp edx, edi
mov dword ptr [esp + 010h], edx
jge short loc_7d583f
loc_7d58b8:
mov esi, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 014h]
loc_7d58c8:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je short loc_7d593a
xor eax, eax
test edi, edi
mov dword ptr [esp + 010h], eax
jle near ptr loc_7d5ad7
mov dword ptr [esp + 040h], ebp
loc_7d58e2:
xor edx, edx
mov dl, byte ptr [eax + ecx*1]
cmp edx, edi
jl short loc_7d5917
loc_7d58eb:
dec esi
xor eax, eax
mov al, byte ptr [esi + ecx*1]
cmp eax, edi
jge short loc_7d58eb
mov eax, dword ptr [esp + 040h]
lea edx, [ebp + esi*2]
mov dword ptr [esp + 044h], esi
add esi, edx
mov dx, word ptr [esi]
mov word ptr [eax], dx
mov dl, byte ptr [esi + 2]
mov esi, dword ptr [esp + 044h]
mov byte ptr [eax + 2], dl
mov eax, dword ptr [esp + 010h]
loc_7d5917:
mov edx, dword ptr [esp + 040h]
inc eax
add edx, 3
cmp eax, edi
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 040h], edx
jl short loc_7d58e2
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
jmp near ptr loc_7d5dd8
loc_7d593a:
xor edx, edx
mov eax, esi
test edi, edi
jle near ptr loc_7d59c9
mov dword ptr [esp + 010h], ebp
loc_7d594a:
xor ebx, ebx
mov bl, byte ptr [edx + ecx*1]
cmp ebx, edi
jl short loc_7d59b1
loc_7d5953:
dec eax
xor ebx, ebx
mov bl, byte ptr [eax + ecx*1]
cmp ebx, edi
jge short loc_7d5953
lea ecx, [ebp + eax*2]
add ecx, eax
mov esi, ecx
mov bx, word ptr [esi]
mov word ptr [esp + 048h], bx
mov bl, byte ptr [esi + 2]
mov esi, dword ptr [esp + 010h]
mov byte ptr [esp + 04Ah], bl
mov bx, word ptr [esi]
mov word ptr [ecx], bx
mov bl, byte ptr [esi + 2]
mov byte ptr [ecx + 2], bl
mov bl, byte ptr [esp + 04Ah]
mov ecx, esi
mov si, word ptr [esp + 048h]
mov word ptr [ecx], si
mov esi, dword ptr [esp + 040h]
mov byte ptr [ecx + 2], bl
mov ebx, dword ptr [esp + 038h]
mov ecx, dword ptr [ebx + 01A4h]
mov byte ptr [eax + ecx*1], dl
mov ecx, dword ptr [ebx + 01A4h]
mov byte ptr [edx + ecx*1], al
jmp short loc_7d59b5
loc_7d59b1:
mov ebx, dword ptr [esp + 038h]
loc_7d59b5:
mov ecx, dword ptr [esp + 010h]
inc edx
add ecx, 3
cmp edx, edi
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 014h]
jl short loc_7d594a
loc_7d59c9:
xor eax, eax
test esi, esi
mov dword ptr [esp + 010h], eax
jle near ptr loc_7d5ad7
loc_7d59d7:
mov edx, dword ptr [ebx + 01A4h]
add eax, edx
xor edx, edx
mov dword ptr [esp + 01Ch], eax
mov dl, byte ptr [eax]
mov eax, edx
cmp eax, edi
jl near ptr loc_7d5ac6
lea ecx, [ebp + eax*2]
xor ebx, ebx
add eax, ecx
xor edx, edx
xor ecx, ecx
mov dword ptr [esp + 048h], 0
mov bl, byte ptr [eax + 2]
mov dl, byte ptr [eax + 1]
mov cl, byte ptr [eax]
xor eax, eax
mov al, byte ptr [ebp + 1]
mov esi, edx
mov edx, eax
mov eax, esi
sub eax, edx
mov dword ptr [esp + 020h], esi
cdq
mov esi, eax
xor eax, eax
mov al, byte ptr [ebp + 2]
xor esi, edx
sub esi, edx
mov edx, eax
mov eax, ebx
mov dword ptr [esp + 024h], ecx
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add esi, eax
xor eax, eax
mov al, byte ptr [ebp]
mov ebp, 1
mov edx, eax
mov eax, ecx
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add esi, eax
cmp edi, ebp
jle short loc_7d5aa8
mov eax, dword ptr [esp + 03Ch]
lea edi, [eax + 4]
loc_7d5a5d:
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
mov cl, byte ptr [edi - 1]
sub eax, ecx
cdq
mov ecx, eax
mov eax, ebx
xor ecx, edx
sub ecx, edx
xor edx, edx
mov dl, byte ptr [edi + 1]
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add ecx, eax
xor eax, eax
mov al, byte ptr [edi]
mov edx, eax
mov eax, dword ptr [esp + 020h]
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add ecx, eax
cmp ecx, esi
jge short loc_7d5a9c
mov esi, ecx
mov dword ptr [esp + 048h], ebp
loc_7d5a9c:
mov eax, dword ptr [esp + 044h]
inc ebp
add edi, 3
cmp ebp, eax
jl short loc_7d5a5d
loc_7d5aa8:
mov eax, dword ptr [esp + 01Ch]
mov cl, byte ptr [esp + 048h]
mov edi, dword ptr [esp + 044h]
mov ebp, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 038h]
mov esi, dword ptr [esp + 040h]
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 014h]
loc_7d5ac6:
mov eax, dword ptr [esp + 010h]
inc eax
cmp eax, esi
mov dword ptr [esp + 010h], eax
jl near ptr loc_7d59d7
loc_7d5ad7:
push ecx
push ebx
call near ptr sub_7dec70
add esp, 8
jmp near ptr loc_7d5dd8
loc_7d5ae6:
call near ptr sub_7debd0
mov ebp, eax
push esi
push ebx
mov dword ptr [esp + 030h], ebp
call near ptr sub_7debd0
add esp, 010h
xor ecx, ecx
test esi, esi
mov dword ptr [esp + 024h], eax
jle short loc_7d5b16
mov edi, ebp
sub edi, eax
loc_7d5b09:
lea edx, [ecx + eax*1]
mov byte ptr [edx + edi*1], cl
mov byte ptr [edx], cl
inc ecx
cmp ecx, esi
jl short loc_7d5b09
loc_7d5b16:
mov edx, dword ptr [esp + 038h]
push 0C04h
push edx
call near ptr sub_7debd0
mov ebx, dword ptr [esp + 048h]
add esp, 8
mov edi, eax
mov ecx, 0301h
xor eax, eax
mov dword ptr [esp + 010h], edi
rep stosd
mov dword ptr [esp + 014h], 060h
loc_7d5b43:
lea eax, [ebx - 1]
mov dword ptr [esp + 048h], 0
test eax, eax
jle near ptr loc_7d5c1d
mov eax, dword ptr [esp + 03Ch]
add eax, 2
mov dword ptr [esp + 01Ch], eax
mov ecx, eax
loc_7d5b63:
mov edx, dword ptr [esp + 048h]
lea eax, [edx + 1]
cmp eax, ebx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 018h], eax
jge near ptr loc_7d5c07
lea edi, [ecx + 2]
loc_7d5b7d:
xor eax, eax
mov al, byte ptr [edi - 1]
mov edx, eax
xor eax, eax
mov al, byte ptr [ecx - 2]
sub eax, edx
cdq
mov esi, eax
xor eax, eax
mov al, byte ptr [edi + 1]
xor esi, edx
sub esi, edx
mov edx, eax
xor eax, eax
mov al, byte ptr [ecx]
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add esi, eax
xor eax, eax
mov al, byte ptr [edi]
mov edx, eax
xor eax, eax
mov al, byte ptr [ecx - 1]
sub eax, edx
cdq
xor eax, edx
sub eax, edx
add esi, eax
mov eax, dword ptr [esp + 014h]
cmp esi, eax
jg short loc_7d5bef
mov eax, dword ptr [esp + 038h]
push 8
push eax
call near ptr sub_7debd0
mov ecx, dword ptr [esp + 018h]
add esp, 8
mov edx, dword ptr [ecx + esi*4]
mov dword ptr [eax], edx
mov dl, byte ptr [esp + 048h]
mov byte ptr [eax + 4], dl
mov dl, byte ptr [esp + 018h]
mov byte ptr [eax + 5], dl
mov dword ptr [ecx + esi*4], eax
mov ecx, dword ptr [esp + 01Ch]
loc_7d5bef:
mov eax, dword ptr [esp + 018h]
add edi, 3
inc eax
cmp eax, ebx
mov dword ptr [esp + 018h], eax
jl near ptr loc_7d5b7d
mov eax, dword ptr [esp + 028h]
loc_7d5c07:
lea edx, [ebx - 1]
add ecx, 3
cmp eax, edx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 01Ch], ecx
jl near ptr loc_7d5b63
loc_7d5c1d:
mov eax, dword ptr [esp + 014h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 048h], ecx
jl near ptr loc_7d5d5d
loc_7d5c2f:
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je near ptr loc_7d5d4c
mov ecx, dword ptr [esp + 03Ch]
mov edx, ebx
mov dword ptr [esp + 018h], eax
lea ecx, [ecx + ebx*2]
add edx, ecx
loc_7d5c4d:
xor ecx, ecx
mov cl, byte ptr [eax + 4]
mov edi, ecx
xor ecx, ecx
mov cl, byte ptr [edi + ebp*1]
cmp ecx, ebx
jge near ptr loc_7d5d2c
xor ecx, ecx
mov cl, byte ptr [eax + 5]
mov esi, ecx
xor ecx, ecx
mov cl, byte ptr [esi + ebp*1]
cmp ecx, ebx
jge near ptr loc_7d5d2c
test bl, 1
je short loc_7d5c82
mov ecx, edi
mov dword ptr [esp + 01Ch], esi
jmp short loc_7d5c88
loc_7d5c82:
mov ecx, esi
mov dword ptr [esp + 01Ch], edi
loc_7d5c88:
mov esi, dword ptr [esp + 03Ch]
xor eax, eax
mov al, byte ptr [ecx + ebp*1]
sub edx, 3
mov dword ptr [esp + 028h], edx
dec ebx
lea esi, [esi + eax*2]
add eax, esi
mov si, word ptr [edx]
mov word ptr [eax], si
mov dl, byte ptr [edx + 2]
mov byte ptr [eax + 2], dl
mov eax, dword ptr [esp + 04Ch]
test eax, eax
jne short loc_7d5d04
mov eax, dword ptr [esp + 040h]
xor esi, esi
test eax, eax
jle short loc_7d5d04
loc_7d5cbc:
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [eax + 01A4h]
lea eax, [edx + esi*1]
mov dl, byte ptr [edx + esi*1]
cmp dl, byte ptr [ecx + ebp*1]
jne short loc_7d5ce0
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 020h]
mov ebp, edi
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax], dl
loc_7d5ce0:
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [eax + 01A4h]
xor eax, eax
mov al, byte ptr [edx + esi*1]
lea edi, [edx + esi*1]
cmp eax, ebx
jne short loc_7d5cfb
mov dl, byte ptr [ecx + ebp*1]
mov byte ptr [edi], dl
loc_7d5cfb:
mov eax, dword ptr [esp + 040h]
inc esi
cmp esi, eax
jl short loc_7d5cbc
loc_7d5d04:
mov esi, dword ptr [esp + 024h]
mov dl, byte ptr [ecx + ebp*1]
xor eax, eax
mov al, byte ptr [ebx + esi*1]
mov byte ptr [eax + ebp*1], dl
mov dl, byte ptr [ebx + esi*1]
xor eax, eax
mov al, byte ptr [ecx + ebp*1]
mov byte ptr [eax + esi*1], dl
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 028h]
mov byte ptr [ecx + ebp*1], bl
mov byte ptr [ebx + esi*1], cl
loc_7d5d2c:
cmp ebx, dword ptr [esp + 044h]
jle short loc_7d5d5d
mov eax, dword ptr [eax]
test eax, eax
mov dword ptr [esp + 018h], eax
jne near ptr loc_7d5c4d
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
cmp ebx, eax
jle short loc_7d5d5d
loc_7d5d4c:
mov eax, dword ptr [esp + 014h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 048h], ecx
jle near ptr loc_7d5c2f
loc_7d5d5d:
xor edi, edi
loc_7d5d5f:
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax + edi*4]
test eax, eax
je short loc_7d5d80
loc_7d5d6a:
mov ecx, dword ptr [esp + 038h]
mov esi, dword ptr [eax]
push eax
push ecx
call near ptr sub_7dec70
add esp, 8
mov eax, esi
test esi, esi
jne short loc_7d5d6a
loc_7d5d80:
mov edx, dword ptr [esp + 010h]
inc edi
cmp edi, 0301h
mov dword ptr [edx + edi*4 - 4], 0
jl short loc_7d5d5f
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 044h]
add ecx, 060h
cmp ebx, eax
mov dword ptr [esp + 014h], ecx
jg near ptr loc_7d5b43
mov esi, dword ptr [esp + 038h]
mov eax, edx
push eax
push esi
call near ptr sub_7dec70
mov ecx, dword ptr [esp + 02Ch]
push ecx
push esi
call near ptr sub_7dec70
push ebp
push esi
call near ptr sub_7dec70
mov edi, dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 054h]
add esp, 018h
mov ebx, esi
loc_7d5dd8:
mov esi, edi
mov dword ptr [esp + 040h], esi
loc_7d5dde:
mov eax, dword ptr [ebx + 0114h]
test eax, eax
jne short loc_7d5dee
mov dword ptr [ebx + 0114h], ebp
loc_7d5dee:
mov eax, dword ptr [esp + 04Ch]
mov word ptr [ebx + 0118h], si
test eax, eax
je near ptr loc_7d5f91
mov esi, dword ptr [esp + 038h]
push 08000h
push esi
call near ptr sub_7debd0
mov edi, eax
mov ecx, 02000h
xor eax, eax
mov dword ptr [esi + 01A0h], edi
push 08000h
push esi
rep stosd
call near ptr sub_7debd0
mov edi, eax
mov ecx, 02000h
or eax, 0FFFFFFFFh
mov dword ptr [esp + 028h], edi
rep stosd
mov eax, dword ptr [esp + 050h]
add esp, 010h
test eax, eax
mov dword ptr [esp + 044h], 0
jle near ptr loc_7d5f7f
mov edx, dword ptr [esp + 03Ch]
lea esi, [edx + 2]
mov dword ptr [esp + 01Ch], esi
loc_7d5e5e:
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [esi - 1]
mov dl, byte ptr [esi]
xor eax, eax
xor edi, edi
mov al, byte ptr [esi - 2]
mov dword ptr [esp + 024h], edi
shr ecx, 3
shr edx, 3
mov ebx, ecx
shr eax, 3
neg edx
neg ebx
neg eax
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 020h], eax
jmp short loc_7d5e95
loc_7d5e91:
mov ebx, dword ptr [esp + 028h]
loc_7d5e95:
cdq
mov ecx, eax
mov eax, ebx
xor ecx, edx
mov dword ptr [esp + 048h], eax
sub ecx, edx
shl edi, 0Ah
xor esi, esi
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 04Ch], esi
jmp short loc_7d5ebd
loc_7d5eb5:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
loc_7d5ebd:
cdq
xor eax, edx
mov ebx, ecx
sub eax, edx
cmp ecx, eax
lea edx, [eax + ecx*1]
mov dword ptr [esp + 030h], edx
jg short loc_7d5ed1
mov ebx, eax
loc_7d5ed1:
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [esp + 03Ch], ebx
shl esi, 5
or esi, edi
xor edi, edi
jmp short loc_7d5ee6
loc_7d5ee2:
mov ebx, dword ptr [esp + 03Ch]
loc_7d5ee6:
mov eax, ebp
mov ecx, edi
cdq
xor eax, edx
or ecx, esi
sub eax, edx
mov edx, ebx
cmp ebx, eax
jg short loc_7d5ef9
mov edx, eax
loc_7d5ef9:
add eax, edx
mov edx, dword ptr [esp + 030h]
add eax, edx
mov edx, dword ptr [esp + 018h]
xor ebx, ebx
mov bl, byte ptr [ecx + edx*1]
cmp eax, ebx
jge short loc_7d5f22
mov byte ptr [ecx + edx*1], al
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [eax + 01A0h]
mov al, byte ptr [esp + 044h]
mov byte ptr [ecx + edx*1], al
loc_7d5f22:
inc edi
inc ebp
cmp edi, 020h
jl short loc_7d5ee2
mov esi, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 048h]
inc esi
inc eax
cmp esi, 020h
mov dword ptr [esp + 04Ch], esi
mov dword ptr [esp + 048h], eax
jl near ptr loc_7d5eb5
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
inc edi
inc eax
cmp edi, 020h
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 020h], eax
jl near ptr loc_7d5e91
mov eax, dword ptr [esp + 044h]
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 040h]
inc eax
add esi, 3
cmp eax, ecx
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_7d5e5e
loc_7d5f7f:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 038h]
push ecx
push edx
call near ptr sub_7dec70
add esp, 8
loc_7d5f91:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
