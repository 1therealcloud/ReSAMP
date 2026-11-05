.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e88a0
public loc_7e88d2
public loc_7e88ef
public loc_7e890f
public loc_7e8917
public loc_7e8990
public loc_7e89a4
public loc_7e89ba
public loc_7e8a45
public loc_7e8a59
public loc_7e8a64
public loc_7e8adb
public loc_7e8aee
public loc_7e8b54
public loc_7e8b65
public loc_7e8be5
public loc_7e8bf8
public loc_7e8c5e
public loc_7e8c6f
public loc_7e8cd9
public loc_7e8cec
public loc_7e8d4f
public loc_7e8d5b
public loc_7e8d61
public loc_7e8d7b
public loc_7e8d8b
public loc_7e8d95
public loc_7e8db0
.text segment byte public use32 'CODE'
sub_7e88a0:
sub esp, 8
mov eax, dword ptr [esp + 010h]
push ebx
xor ebx, ebx
push esi
mov bx, word ptr [eax + 2]
xor esi, esi
test ebx, ebx
push edi
mov dword ptr [esp + 0Ch], 0FFFFFFFFh
mov ecx, 7
mov edx, 4
jne short loc_7e88d2
mov ecx, 08Ah
mov edx, 3
loc_7e88d2:
mov edi, dword ptr [esp + 020h]
test edi, edi
jl near ptr loc_7e8db0
add eax, 6
inc edi
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 010h], edi
push ebp
loc_7e88ef:
mov edi, dword ptr [esp + 024h]
mov ebp, ebx
xor ebx, ebx
inc esi
mov bx, word ptr [edi]
cmp esi, ecx
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], esi
jge short loc_7e890f
cmp ebp, ebx
je near ptr loc_7e8d95
loc_7e890f:
cmp esi, edx
jge near ptr loc_7e89ba
loc_7e8917:
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
mov di, word ptr [eax + ebp*4 + 0A76h]
mov edx, 010h
sub edx, edi
cmp ecx, edx
jle short loc_7e8990
xor esi, esi
mov si, word ptr [eax + ebp*4 + 0A74h]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
mov esi, dword ptr [esp + 020h]
jmp short loc_7e89a4
loc_7e8990:
mov dx, word ptr [eax + ebp*4 + 0A74h]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e89a4:
dec esi
mov dword ptr [eax + 016B4h], ecx
mov dword ptr [esp + 020h], esi
jne near ptr loc_7e8917
jmp near ptr loc_7e8d61
loc_7e89ba:
test ebp, ebp
je near ptr loc_7e8b65
cmp ebp, dword ptr [esp + 010h]
je near ptr loc_7e8a64
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
mov di, word ptr [eax + ebp*4 + 0A76h]
mov edx, 010h
sub edx, edi
cmp ecx, edx
jle short loc_7e8a45
xor esi, esi
mov si, word ptr [eax + ebp*4 + 0A74h]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
mov esi, dword ptr [esp + 020h]
jmp short loc_7e8a59
loc_7e8a45:
mov dx, word ptr [eax + ebp*4 + 0A74h]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e8a59:
dec esi
mov dword ptr [eax + 016B4h], ecx
mov dword ptr [esp + 020h], esi
loc_7e8a64:
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
mov di, word ptr [eax + 0AB6h]
mov edx, 010h
sub edx, edi
cmp ecx, edx
jle short loc_7e8adb
xor esi, esi
mov si, word ptr [eax + 0AB4h]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
mov esi, dword ptr [esp + 020h]
jmp short loc_7e8aee
loc_7e8adb:
mov dx, word ptr [eax + 0AB4h]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e8aee:
add esi, -3
cmp ecx, 0Eh
mov dword ptr [eax + 016B4h], ecx
jle short loc_7e8b54
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
add edx, -0Eh
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp near ptr loc_7e8d61
loc_7e8b54:
shl esi, cl
or word ptr [eax + 016B0h], si
add ecx, 2
jmp near ptr loc_7e8d5b
loc_7e8b65:
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
cmp esi, 0Ah
mov edx, 010h
jg near ptr loc_7e8c6f
mov di, word ptr [eax + 0ABAh]
sub edx, edi
cmp ecx, edx
jle short loc_7e8be5
xor esi, esi
mov si, word ptr [eax + 0AB8h]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
mov esi, dword ptr [esp + 020h]
jmp short loc_7e8bf8
loc_7e8be5:
mov dx, word ptr [eax + 0AB8h]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e8bf8:
add esi, -3
cmp ecx, 0Dh
mov dword ptr [eax + 016B4h], ecx
jle short loc_7e8c5e
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
add edx, -0Dh
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp near ptr loc_7e8d61
loc_7e8c5e:
shl esi, cl
or word ptr [eax + 016B0h], si
add ecx, 3
jmp near ptr loc_7e8d5b
loc_7e8c6f:
mov di, word ptr [eax + 0ABEh]
sub edx, edi
cmp ecx, edx
jle short loc_7e8cd9
xor esi, esi
mov si, word ptr [eax + 0ABCh]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
mov esi, dword ptr [esp + 020h]
jmp short loc_7e8cec
loc_7e8cd9:
mov dx, word ptr [eax + 0ABCh]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e8cec:
add esi, -0Bh
cmp ecx, 9
mov dword ptr [eax + 016B4h], ecx
jle short loc_7e8d4f
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
add edx, -9
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp short loc_7e8d61
loc_7e8d4f:
shl esi, cl
or word ptr [eax + 016B0h], si
add ecx, 7
loc_7e8d5b:
mov dword ptr [eax + 016B4h], ecx
loc_7e8d61:
mov ebx, dword ptr [esp + 01Ch]
xor esi, esi
test ebx, ebx
mov dword ptr [esp + 010h], ebp
jne short loc_7e8d7b
mov ecx, 08Ah
mov edx, 3
jmp short loc_7e8d95
loc_7e8d7b:
cmp ebp, ebx
jne short loc_7e8d8b
mov ecx, 6
mov edx, 3
jmp short loc_7e8d95
loc_7e8d8b:
mov ecx, 7
mov edx, 4
loc_7e8d95:
mov ebp, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 014h]
add ebp, 4
dec edi
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 014h], edi
jne near ptr loc_7e88ef
pop ebp
loc_7e8db0:
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
