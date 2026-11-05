.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7de900:near
public sub_7ddd10
public loc_7ddd8f
public loc_7ddda5
public loc_7dddac
public loc_7dddb3
public loc_7dddd8
public loc_7dde03
public loc_7dde0c
public loc_7dde2e
public loc_7dde39
public loc_7dde45
public loc_7dde60
public loc_7dde69
public loc_7dde73
public loc_7dde7f
public loc_7dde89
public loc_7ddec7
public loc_7ddef2
public loc_7ddefb
public loc_7ddf27
public loc_7ddf63
public loc_7ddf8d
public loc_7ddf96
public loc_7ddfbb
public loc_7ddfca
public loc_7ddff2
public loc_7de006
public loc_7de00d
public loc_7de01c
public loc_7de029
public loc_7de03f
public loc_7de046
public loc_7de065
public loc_7de095
public loc_7de0ba
public loc_7de0c3
public loc_7de0e5
public loc_7de0f2
public loc_7de106
public loc_7de133
public loc_7de145
public loc_7de14f
public loc_7de18f
public loc_7de1ba
public loc_7de1bf
public loc_7de1eb
public loc_7de1fa
public loc_7de21f
public loc_7de238
public loc_7de23f
public loc_7de25a
public loc_7de284
public loc_7de2a9
public loc_7de2b2
public loc_7de2d4
public loc_7de2e1
public loc_7de2f5
public loc_7de329
public loc_7de345
public loc_7de353
public loc_7de378
public loc_7de382
public loc_7de3c3
public loc_7de3ee
public loc_7de3f3
public loc_7de41f
public loc_7de42e
public loc_7de45d
public loc_7de47a
public loc_7de481
public loc_7de496
public loc_7de4a2
public loc_7de4ce
public loc_7de4d5
public loc_7de4f8
public loc_7de52a
public loc_7de54f
public loc_7de558
public loc_7de57d
public loc_7de58c
public loc_7de5a6
public loc_7de5de
public loc_7de5f7
public loc_7de613
public loc_7de642
public loc_7de646
public loc_7de64e
public loc_7de656
public loc_7de668
public loc_7de670
public loc_7de68c
public loc_7de6a1
public loc_7de6b0
public loc_7de6e7
public loc_7de703
public loc_7de70a
public loc_7de727
public loc_7de73f
public loc_7de74b
public loc_7de77d
public loc_7de781
public loc_7de789
public loc_7de791
public loc_7de7a1
public loc_7de7ab
public loc_7de7cb
public loc_7de7d2
public loc_7de7fb
public loc_7de7ff
public loc_7de827
public loc_7de852
public loc_7de857
public loc_7de87c
public loc_7de88b
public loc_7de88f
public loc_7de89f
public loc_7de8c4
public loc_7de8da
public loc_7de8e9
.text segment byte public use32 'CODE'
sub_7ddd10:
sub esp, 030h
mov eax, dword ptr [esp + 038h]
push ebx
mov ebx, dword ptr [esp + 038h]
xor edx, edx
push ebp
mov ebp, dword ptr [eax + 4]
mov dl, byte ptr [ebx + 01ADh]
mov cl, byte ptr [ebx + 0125h]
mov dword ptr [esp + 0Ch], edx
xor edx, edx
mov dl, byte ptr [eax + 0Bh]
push esi
mov eax, edx
mov esi, dword ptr [ebx + 0ECh]
add eax, 7
push edi
cdq
and edx, 7
mov byte ptr [esp + 013h], cl
add eax, edx
mov dword ptr [esp + 018h], ebp
mov edi, eax
mov eax, dword ptr [ebx + 0E8h]
sar edi, 3
test cl, 8
mov dword ptr [esp + 02Ch], edi
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 01Ch], 07FFFFFFFh
je near ptr loc_7dde45
cmp cl, 8
je near ptr loc_7dde45
xor eax, eax
xor esi, esi
test ebp, ebp
jbe short loc_7dddb3
loc_7ddd8f:
mov ecx, dword ptr [esp + 024h]
xor edx, edx
mov dl, byte ptr [ecx + esi*1 + 1]
cmp edx, 080h
jge short loc_7ddda5
mov ecx, edx
jmp short loc_7dddac
loc_7ddda5:
mov ecx, 0100h
sub ecx, edx
loc_7dddac:
add eax, ecx
inc esi
cmp esi, ebp
jb short loc_7ddd8f
loc_7dddb3:
cmp byte ptr [ebx + 01ACh], 2
jne short loc_7dde39
mov edx, eax
xor ecx, ecx
shr eax, 0Ah
and eax, 03FFFC0h
and edx, 0FFFFh
mov esi, eax
mov eax, dword ptr [esp + 014h]
test eax, eax
jle short loc_7dde0c
loc_7dddd8:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [eax + ecx*1], 0
jne short loc_7dde03
mov ebp, dword ptr [ebx + 01B4h]
xor eax, eax
mov ax, word ptr [ebp + ecx*2]
mov ebp, eax
imul eax, esi
imul ebp, edx
shr ebp, 8
shr eax, 8
mov edx, ebp
mov esi, eax
loc_7dde03:
mov eax, dword ptr [esp + 014h]
inc ecx
cmp ecx, eax
jl short loc_7dddd8
loc_7dde0c:
mov ecx, dword ptr [ebx + 01BCh]
xor eax, eax
mov ax, word ptr [ecx]
mov ecx, eax
imul ecx, esi
shr ecx, 3
cmp ecx, 03FFFC0h
jbe short loc_7dde2e
mov eax, 07FFFFFFFh
jmp short loc_7dde39
loc_7dde2e:
imul eax, edx
shr eax, 3
shl ecx, 0Ah
add eax, ecx
loc_7dde39:
mov cl, byte ptr [esp + 013h]
mov esi, dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
loc_7dde45:
cmp cl, 010h
jne near ptr loc_7ddf27
mov eax, dword ptr [ebx + 0F0h]
xor ebp, ebp
inc esi
inc eax
test edi, edi
mov ecx, esi
jbe short loc_7dde69
mov ebp, edi
loc_7dde60:
mov dl, byte ptr [ecx]
inc ecx
mov byte ptr [eax], dl
inc eax
dec edi
jne short loc_7dde60
loc_7dde69:
mov edi, dword ptr [esp + 018h]
cmp ebp, edi
jae short loc_7dde7f
sub edi, ebp
loc_7dde73:
mov dl, byte ptr [ecx]
sub dl, byte ptr [esi]
inc ecx
inc esi
mov byte ptr [eax], dl
inc eax
dec edi
jne short loc_7dde73
loc_7dde7f:
mov eax, dword ptr [ebx + 0F0h]
mov dword ptr [esp + 020h], eax
loc_7dde89:
test byte ptr [esp + 013h], 020h
je near ptr loc_7de2f5
mov al, byte ptr [ebx + 01ACh]
mov ecx, dword ptr [esp + 01Ch]
xor edi, edi
cmp al, 2
mov dword ptr [esp + 048h], ecx
jne near ptr loc_7de1fa
mov eax, dword ptr [esp + 014h]
mov esi, ecx
shr ecx, 0Ah
and esi, 0FFFFh
and ecx, 03FFFC0h
xor edx, edx
test eax, eax
jle short loc_7ddefb
loc_7ddec7:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [edx + eax*1], 2
jne short loc_7ddef2
mov ebp, dword ptr [ebx + 01B8h]
xor eax, eax
mov ax, word ptr [ebp + edx*2]
mov ebp, eax
imul eax, ecx
imul ebp, esi
shr ebp, 8
shr eax, 8
mov esi, ebp
mov ecx, eax
loc_7ddef2:
mov eax, dword ptr [esp + 014h]
inc edx
cmp edx, eax
jl short loc_7ddec7
loc_7ddefb:
mov eax, dword ptr [ebx + 01C0h]
xor edx, edx
mov dx, word ptr [eax + 4]
mov eax, edx
imul eax, ecx
shr eax, 3
cmp eax, 03FFFC0h
jbe near ptr loc_7de1eb
mov dword ptr [esp + 048h], 07FFFFFFFh
jmp near ptr loc_7de1fa
loc_7ddf27:
test cl, 010h
je near ptr loc_7de106
mov al, byte ptr [ebx + 01ACh]
mov ecx, dword ptr [esp + 01Ch]
xor ebp, ebp
cmp al, 2
mov dword ptr [esp + 034h], ecx
jne near ptr loc_7ddfca
mov eax, dword ptr [esp + 014h]
mov esi, ecx
shr ecx, 0Ah
and esi, 0FFFFh
and ecx, 03FFFC0h
xor edx, edx
test eax, eax
jle short loc_7ddf96
loc_7ddf63:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [eax + edx*1], 1
jne short loc_7ddf8d
mov edi, dword ptr [ebx + 01B8h]
xor eax, eax
mov ax, word ptr [edi + edx*2]
mov edi, eax
imul eax, ecx
imul edi, esi
shr edi, 8
shr eax, 8
mov esi, edi
mov ecx, eax
loc_7ddf8d:
mov eax, dword ptr [esp + 014h]
inc edx
cmp edx, eax
jl short loc_7ddf63
loc_7ddf96:
mov eax, dword ptr [ebx + 01C0h]
xor edx, edx
mov dx, word ptr [eax + 2]
mov eax, edx
imul eax, ecx
shr eax, 3
cmp eax, 03FFFC0h
jbe short loc_7ddfbb
mov dword ptr [esp + 034h], 07FFFFFFFh
jmp short loc_7ddfca
loc_7ddfbb:
imul edx, esi
shr edx, 3
shl eax, 0Ah
add edx, eax
mov dword ptr [esp + 034h], edx
loc_7ddfca:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], 0
lea edx, [ecx + 1]
mov ecx, dword ptr [ebx + 0F0h]
inc ecx
mov esi, edx
test eax, eax
jbe short loc_7de01c
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 030h], eax
loc_7ddff2:
mov al, byte ptr [esi]
mov byte ptr [ecx], al
and eax, 0FFh
cmp eax, 080h
jge short loc_7de006
mov edi, eax
jmp short loc_7de00d
loc_7de006:
mov edi, 0100h
sub edi, eax
loc_7de00d:
mov eax, dword ptr [esp + 038h]
add ebp, edi
inc esi
inc ecx
dec eax
mov dword ptr [esp + 038h], eax
jne short loc_7ddff2
loc_7de01c:
mov eax, dword ptr [esp + 048h]
mov edi, dword ptr [esp + 030h]
cmp edi, dword ptr [eax + 4]
jae short loc_7de065
loc_7de029:
mov al, byte ptr [esi]
sub al, byte ptr [edx]
mov byte ptr [ecx], al
and eax, 0FFh
cmp eax, 080h
jge short loc_7de03f
mov edi, eax
jmp short loc_7de046
loc_7de03f:
mov edi, 0100h
sub edi, eax
loc_7de046:
mov eax, dword ptr [esp + 034h]
add ebp, edi
cmp ebp, eax
ja short loc_7de065
mov eax, dword ptr [esp + 030h]
mov edi, dword ptr [esp + 048h]
inc eax
inc esi
inc edx
inc ecx
cmp eax, dword ptr [edi + 4]
mov dword ptr [esp + 030h], eax
jb short loc_7de029
loc_7de065:
cmp byte ptr [ebx + 01ACh], 2
jne near ptr loc_7de0f2
mov eax, dword ptr [esp + 014h]
mov edx, ebp
shr ebp, 0Ah
and edx, 0FFFFh
and ebp, 03FFFC0h
xor ecx, ecx
mov esi, ebp
test eax, eax
jle short loc_7de0c3
mov edi, dword ptr [ebx + 01B0h]
loc_7de095:
cmp byte ptr [ecx + edi*1], 1
jne short loc_7de0ba
mov ebp, dword ptr [ebx + 01B8h]
xor eax, eax
mov ax, word ptr [ebp + ecx*2]
mov ebp, eax
imul eax, esi
imul ebp, edx
shr ebp, 8
shr eax, 8
mov edx, ebp
mov esi, eax
loc_7de0ba:
mov eax, dword ptr [esp + 014h]
inc ecx
cmp ecx, eax
jl short loc_7de095
loc_7de0c3:
mov eax, dword ptr [ebx + 01C0h]
xor ecx, ecx
mov cx, word ptr [eax + 2]
mov eax, ecx
imul eax, esi
shr eax, 3
cmp eax, 03FFFC0h
jbe short loc_7de0e5
mov ebp, 07FFFFFFFh
jmp short loc_7de0f2
loc_7de0e5:
imul ecx, edx
shr ecx, 3
shl eax, 0Ah
add ecx, eax
mov ebp, ecx
loc_7de0f2:
cmp ebp, dword ptr [esp + 01Ch]
jae short loc_7de106
mov ecx, dword ptr [ebx + 0F0h]
mov dword ptr [esp + 01Ch], ebp
mov dword ptr [esp + 020h], ecx
loc_7de106:
cmp byte ptr [esp + 013h], 020h
jne near ptr loc_7dde89
mov eax, dword ptr [ebx + 0F4h]
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
xor esi, esi
inc eax
lea edi, [edx + 1]
test ecx, ecx
jbe short loc_7de145
mov ecx, edi
sub ecx, edx
mov edx, dword ptr [esp + 028h]
add ecx, edx
loc_7de133:
mov dl, byte ptr [esi + edi*1]
sub dl, byte ptr [ecx]
inc esi
inc ecx
mov byte ptr [eax], dl
mov edx, dword ptr [esp + 018h]
inc eax
cmp esi, edx
jb short loc_7de133
loc_7de145:
mov eax, dword ptr [ebx + 0F4h]
mov dword ptr [esp + 020h], eax
loc_7de14f:
test byte ptr [esp + 013h], 040h
je near ptr loc_7de5a6
mov al, byte ptr [ebx + 01ACh]
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
cmp al, 2
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 034h], ecx
jne near ptr loc_7de42e
mov edi, dword ptr [esp + 014h]
mov esi, ecx
shr ecx, 0Ah
and esi, 0FFFFh
and ecx, 03FFFC0h
cmp edi, edx
jle short loc_7de1bf
loc_7de18f:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [edx + eax*1], 3
jne short loc_7de1ba
mov ebp, dword ptr [ebx + 01B8h]
xor eax, eax
mov ax, word ptr [ebp + edx*2]
mov ebp, eax
imul eax, ecx
imul ebp, esi
shr ebp, 8
shr eax, 8
mov esi, ebp
mov ecx, eax
loc_7de1ba:
inc edx
cmp edx, edi
jl short loc_7de18f
loc_7de1bf:
mov eax, dword ptr [ebx + 01C0h]
xor edx, edx
mov dx, word ptr [eax + 6]
mov eax, edx
imul eax, ecx
shr eax, 3
cmp eax, 03FFFC0h
jbe near ptr loc_7de41f
mov dword ptr [esp + 034h], 07FFFFFFFh
jmp near ptr loc_7de42e
loc_7de1eb:
imul edx, esi
shr edx, 3
shl eax, 0Ah
add edx, eax
mov dword ptr [esp + 048h], edx
loc_7de1fa:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ebx + 0F4h]
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 018h]
inc ecx
inc edx
inc eax
mov dword ptr [esp + 038h], 0
test esi, esi
jbe short loc_7de25a
mov ebp, eax
sub ebp, ecx
loc_7de21f:
mov al, byte ptr [ecx]
sub al, byte ptr [ecx + ebp*1]
mov byte ptr [edx], al
and eax, 0FFh
inc edx
inc ecx
cmp eax, 080h
jge short loc_7de238
mov esi, eax
jmp short loc_7de23f
loc_7de238:
mov esi, 0100h
sub esi, eax
loc_7de23f:
mov eax, dword ptr [esp + 048h]
add edi, esi
cmp edi, eax
ja short loc_7de25a
mov eax, dword ptr [esp + 038h]
mov esi, dword ptr [esp + 018h]
inc eax
cmp eax, esi
mov dword ptr [esp + 038h], eax
jb short loc_7de21f
loc_7de25a:
cmp byte ptr [ebx + 01ACh], 2
jne short loc_7de2e1
mov eax, dword ptr [esp + 014h]
mov edx, edi
shr edi, 0Ah
and edx, 0FFFFh
and edi, 03FFFC0h
xor ecx, ecx
test eax, eax
jle short loc_7de2b2
mov esi, dword ptr [ebx + 01B0h]
loc_7de284:
cmp byte ptr [ecx + esi*1], 2
jne short loc_7de2a9
mov ebp, dword ptr [ebx + 01B4h]
xor eax, eax
mov ax, word ptr [ebp + ecx*2]
mov ebp, eax
imul eax, edi
imul ebp, edx
shr ebp, 8
shr eax, 8
mov edx, ebp
mov edi, eax
loc_7de2a9:
mov eax, dword ptr [esp + 014h]
inc ecx
cmp ecx, eax
jl short loc_7de284
loc_7de2b2:
mov eax, dword ptr [ebx + 01BCh]
xor ecx, ecx
mov cx, word ptr [eax + 4]
mov eax, ecx
imul eax, edi
shr eax, 3
cmp eax, 03FFFC0h
jbe short loc_7de2d4
mov edi, 07FFFFFFFh
jmp short loc_7de2e1
loc_7de2d4:
imul ecx, edx
shr ecx, 3
shl eax, 0Ah
add ecx, eax
mov edi, ecx
loc_7de2e1:
cmp edi, dword ptr [esp + 01Ch]
jae short loc_7de2f5
mov ecx, dword ptr [ebx + 0F4h]
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], ecx
loc_7de2f5:
cmp byte ptr [esp + 013h], 040h
jne near ptr loc_7de14f
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [ebx + 0F8h]
xor eax, eax
inc ecx
lea ebp, [edx + 1]
mov edx, dword ptr [esp + 028h]
mov edi, ebp
lea esi, [edx + 1]
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jbe short loc_7de345
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], edx
loc_7de329:
mov al, byte ptr [esi]
mov dl, byte ptr [edi]
shr al, 1
sub dl, al
mov eax, dword ptr [esp + 044h]
mov byte ptr [ecx], dl
inc ecx
inc esi
inc edi
dec eax
mov dword ptr [esp + 044h], eax
jne short loc_7de329
mov eax, dword ptr [esp + 048h]
loc_7de345:
mov edx, dword ptr [esp + 018h]
cmp eax, edx
jae short loc_7de378
sub edx, eax
mov dword ptr [esp + 044h], edx
loc_7de353:
xor eax, eax
xor edx, edx
mov al, byte ptr [esi]
mov dl, byte ptr [ebp]
add eax, edx
cdq
sub eax, edx
mov dl, byte ptr [edi]
sar eax, 1
sub dl, al
mov eax, dword ptr [esp + 044h]
mov byte ptr [ecx], dl
inc ecx
inc ebp
inc esi
inc edi
dec eax
mov dword ptr [esp + 044h], eax
jne short loc_7de353
loc_7de378:
mov eax, dword ptr [ebx + 0F8h]
mov dword ptr [esp + 020h], eax
loc_7de382:
mov al, byte ptr [esp + 013h]
test al, al
jns near ptr loc_7de89f
mov al, byte ptr [ebx + 01ACh]
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
cmp al, 2
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 038h], ecx
jne near ptr loc_7de6b0
mov edi, dword ptr [esp + 014h]
mov esi, ecx
shr ecx, 0Ah
and esi, 0FFFFh
and ecx, 03FFFC0h
cmp edi, edx
jle short loc_7de3f3
loc_7de3c3:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [edx + eax*1], 4
jne short loc_7de3ee
mov ebp, dword ptr [ebx + 01B8h]
xor eax, eax
mov ax, word ptr [ebp + edx*2]
mov ebp, eax
imul eax, ecx
imul ebp, esi
shr ebp, 8
shr eax, 8
mov esi, ebp
mov ecx, eax
loc_7de3ee:
inc edx
cmp edx, edi
jl short loc_7de3c3
loc_7de3f3:
mov eax, dword ptr [ebx + 01C0h]
xor edx, edx
mov dx, word ptr [eax + 8]
mov eax, edx
imul eax, ecx
shr eax, 3
cmp eax, 03FFFC0h
jbe near ptr loc_7de6a1
mov dword ptr [esp + 038h], 07FFFFFFFh
jmp near ptr loc_7de6b0
loc_7de41f:
imul edx, esi
shr edx, 3
shl eax, 0Ah
add edx, eax
mov dword ptr [esp + 034h], edx
loc_7de42e:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], 0
lea ebp, [ecx + 1]
mov ecx, dword ptr [ebx + 0F8h]
inc ecx
mov edi, ebp
test eax, eax
lea esi, [edx + 1]
jbe short loc_7de496
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 030h], eax
loc_7de45d:
mov dl, byte ptr [esi]
mov al, byte ptr [edi]
shr dl, 1
sub al, dl
mov byte ptr [ecx], al
and eax, 0FFh
inc ecx
inc esi
inc edi
cmp eax, 080h
jge short loc_7de47a
mov edx, eax
jmp short loc_7de481
loc_7de47a:
mov edx, 0100h
sub edx, eax
loc_7de481:
mov eax, dword ptr [esp + 048h]
add eax, edx
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esp + 038h]
dec eax
mov dword ptr [esp + 038h], eax
jne short loc_7de45d
loc_7de496:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 030h]
cmp edx, eax
jae short loc_7de4f8
loc_7de4a2:
xor eax, eax
xor edx, edx
mov al, byte ptr [ebp]
mov dl, byte ptr [esi]
add eax, edx
cdq
sub eax, edx
mov edx, eax
mov al, byte ptr [edi]
sar edx, 1
sub al, dl
mov byte ptr [ecx], al
and eax, 0FFh
inc ecx
inc ebp
inc esi
inc edi
cmp eax, 080h
jge short loc_7de4ce
mov edx, eax
jmp short loc_7de4d5
loc_7de4ce:
mov edx, 0100h
sub edx, eax
loc_7de4d5:
mov eax, dword ptr [esp + 048h]
add eax, edx
mov edx, dword ptr [esp + 034h]
cmp eax, edx
mov dword ptr [esp + 048h], eax
ja short loc_7de4f8
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 018h]
inc eax
cmp eax, edx
mov dword ptr [esp + 030h], eax
jb short loc_7de4a2
loc_7de4f8:
cmp byte ptr [ebx + 01ACh], 2
jne near ptr loc_7de58c
mov esi, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 014h]
mov edx, esi
xor ecx, ecx
shr esi, 0Ah
and edx, 0FFFFh
and esi, 03FFFC0h
test eax, eax
jle short loc_7de558
mov edi, dword ptr [ebx + 01B0h]
loc_7de52a:
cmp byte ptr [ecx + edi*1], 0
jne short loc_7de54f
mov ebp, dword ptr [ebx + 01B4h]
xor eax, eax
mov ax, word ptr [ebp + ecx*2]
mov ebp, eax
imul eax, esi
imul ebp, edx
shr ebp, 8
shr eax, 8
mov edx, ebp
mov esi, eax
loc_7de54f:
mov eax, dword ptr [esp + 014h]
inc ecx
cmp ecx, eax
jl short loc_7de52a
loc_7de558:
mov eax, dword ptr [ebx + 01BCh]
xor ecx, ecx
mov cx, word ptr [eax + 6]
mov eax, ecx
imul eax, esi
shr eax, 3
cmp eax, 03FFFC0h
jbe short loc_7de57d
mov dword ptr [esp + 048h], 07FFFFFFFh
jmp short loc_7de58c
loc_7de57d:
imul ecx, edx
shr ecx, 3
shl eax, 0Ah
add ecx, eax
mov dword ptr [esp + 048h], ecx
loc_7de58c:
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 01Ch]
cmp eax, ecx
jae short loc_7de5a6
mov ecx, dword ptr [ebx + 0F8h]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
loc_7de5a6:
cmp byte ptr [esp + 013h], 080h
jne near ptr loc_7de382
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 044h]
xor ebp, ebp
mov ebx, dword ptr [ecx + 0FCh]
lea eax, [edx + 1]
mov edx, dword ptr [esp + 028h]
inc ebx
mov dword ptr [esp + 048h], eax
lea ecx, [edx + 1]
mov edx, dword ptr [esp + 02Ch]
test edx, edx
mov esi, ecx
jbe short loc_7de5f7
mov edi, edx
mov ebp, edx
loc_7de5de:
mov edx, dword ptr [esp + 048h]
mov dl, byte ptr [edx]
sub dl, byte ptr [esi]
inc ebx
inc esi
mov byte ptr [ebx - 1], dl
mov edx, dword ptr [esp + 048h]
inc edx
dec edi
mov dword ptr [esp + 048h], edx
jne short loc_7de5de
loc_7de5f7:
mov edx, dword ptr [esp + 018h]
mov edi, eax
cmp ebp, edx
jae near ptr loc_7de68c
sub ecx, eax
mov eax, edx
sub eax, ebp
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 030h], eax
loc_7de613:
mov ecx, dword ptr [esp + 034h]
xor edx, edx
xor eax, eax
mov dl, byte ptr [edi + ecx*1]
mov al, byte ptr [esi]
xor ecx, ecx
mov ebp, eax
mov cl, byte ptr [edi]
inc esi
mov dword ptr [esp + 02Ch], ecx
sub eax, edx
inc edi
sub ecx, edx
test eax, eax
mov dword ptr [esp + 028h], ebp
jge short loc_7de642
mov ebp, eax
neg ebp
mov dword ptr [esp + 038h], ebp
jmp short loc_7de646
loc_7de642:
mov dword ptr [esp + 038h], eax
loc_7de646:
test ecx, ecx
mov ebp, ecx
jge short loc_7de64e
neg ebp
loc_7de64e:
add eax, ecx
test eax, eax
jge short loc_7de656
neg eax
loc_7de656:
mov ecx, dword ptr [esp + 038h]
cmp ecx, ebp
jg short loc_7de668
cmp ecx, eax
jg short loc_7de668
mov edx, dword ptr [esp + 02Ch]
jmp short loc_7de670
loc_7de668:
cmp ebp, eax
jg short loc_7de670
mov edx, dword ptr [esp + 028h]
loc_7de670:
mov ebp, dword ptr [esp + 048h]
mov al, byte ptr [ebp]
sub al, dl
mov byte ptr [ebx], al
mov eax, dword ptr [esp + 030h]
inc ebx
inc ebp
dec eax
mov dword ptr [esp + 048h], ebp
mov dword ptr [esp + 030h], eax
jne short loc_7de613
loc_7de68c:
mov ecx, dword ptr [esp + 044h]
mov ebx, ecx
mov edx, dword ptr [ecx + 0FCh]
mov dword ptr [esp + 020h], edx
jmp near ptr loc_7de89f
loc_7de6a1:
imul edx, esi
shr edx, 3
shl eax, 0Ah
add edx, eax
mov dword ptr [esp + 038h], edx
loc_7de6b0:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov edi, dword ptr [ebx + 0FCh]
mov eax, dword ptr [esp + 02Ch]
lea ebp, [ecx + 1]
inc edi
lea esi, [edx + 1]
mov dword ptr [esp + 048h], 0
test eax, eax
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 030h], ebp
mov edx, esi
jbe short loc_7de727
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 048h], eax
loc_7de6e7:
mov al, byte ptr [ebp]
mov cl, byte ptr [edx]
sub al, cl
mov byte ptr [edi], al
and eax, 0FFh
inc edi
inc edx
inc ebp
cmp eax, 080h
jge short loc_7de703
mov ecx, eax
jmp short loc_7de70a
loc_7de703:
mov ecx, 0100h
sub ecx, eax
loc_7de70a:
mov eax, dword ptr [esp + 044h]
add eax, ecx
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [esp + 034h]
dec eax
mov dword ptr [esp + 034h], eax
jne short loc_7de6e7
mov dword ptr [esp + 030h], ebp
mov ebp, dword ptr [esp + 024h]
loc_7de727:
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 018h]
cmp eax, ecx
jae near ptr loc_7de7fb
sub esi, ebp
mov dword ptr [esp + 034h], esi
jmp short loc_7de74b
loc_7de73f:
mov esi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 024h]
loc_7de74b:
xor eax, eax
xor ecx, ecx
mov al, byte ptr [edx]
mov cl, byte ptr [esi + ebp*1]
inc edx
mov esi, ecx
mov dword ptr [esp + 028h], edx
xor edx, edx
mov dl, byte ptr [ebp]
mov dword ptr [esp + 03Ch], eax
mov ecx, edx
sub eax, esi
inc ebp
sub ecx, esi
test eax, eax
mov dword ptr [esp + 024h], ebp
jge short loc_7de77d
mov ebp, eax
neg ebp
mov dword ptr [esp + 02Ch], ebp
jmp short loc_7de781
loc_7de77d:
mov dword ptr [esp + 02Ch], eax
loc_7de781:
test ecx, ecx
mov ebp, ecx
jge short loc_7de789
neg ebp
loc_7de789:
add eax, ecx
test eax, eax
jge short loc_7de791
neg eax
loc_7de791:
mov ecx, dword ptr [esp + 02Ch]
cmp ecx, ebp
jg short loc_7de7a1
cmp ecx, eax
jg short loc_7de7a1
mov ecx, edx
jmp short loc_7de7ab
loc_7de7a1:
mov ecx, dword ptr [esp + 03Ch]
cmp ebp, eax
jle short loc_7de7ab
mov ecx, esi
loc_7de7ab:
mov edx, dword ptr [esp + 030h]
mov al, byte ptr [edx]
sub al, cl
mov byte ptr [edi], al
and eax, 0FFh
inc edi
inc edx
cmp eax, 080h
mov dword ptr [esp + 030h], edx
jge short loc_7de7cb
mov ecx, eax
jmp short loc_7de7d2
loc_7de7cb:
mov ecx, 0100h
sub ecx, eax
loc_7de7d2:
mov esi, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 038h]
add esi, ecx
cmp esi, eax
mov dword ptr [esp + 044h], esi
ja short loc_7de7ff
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 048h], eax
jb near ptr loc_7de73f
jmp short loc_7de7ff
loc_7de7fb:
mov esi, dword ptr [esp + 044h]
loc_7de7ff:
cmp byte ptr [ebx + 01ACh], 2
jne near ptr loc_7de88f
mov edi, dword ptr [esp + 014h]
mov edx, esi
shr esi, 0Ah
and edx, 0FFFFh
and esi, 03FFFC0h
xor ecx, ecx
test edi, edi
jle short loc_7de857
loc_7de827:
mov eax, dword ptr [ebx + 01B0h]
cmp byte ptr [ecx + eax*1], 4
jne short loc_7de852
mov ebp, dword ptr [ebx + 01B4h]
xor eax, eax
mov ax, word ptr [ebp + ecx*2]
mov ebp, eax
imul eax, esi
imul ebp, edx
shr ebp, 8
shr eax, 8
mov edx, ebp
mov esi, eax
loc_7de852:
inc ecx
cmp ecx, edi
jl short loc_7de827
loc_7de857:
mov eax, dword ptr [ebx + 01BCh]
xor ecx, ecx
mov cx, word ptr [eax + 8]
mov eax, ecx
imul eax, esi
shr eax, 3
cmp eax, 03FFFC0h
jbe short loc_7de87c
mov dword ptr [esp + 044h], 07FFFFFFFh
jmp short loc_7de88b
loc_7de87c:
imul ecx, edx
shr ecx, 3
shl eax, 0Ah
add ecx, eax
mov dword ptr [esp + 044h], ecx
loc_7de88b:
mov esi, dword ptr [esp + 044h]
loc_7de88f:
cmp esi, dword ptr [esp + 01Ch]
jae short loc_7de89f
mov ecx, dword ptr [ebx + 0FCh]
mov dword ptr [esp + 020h], ecx
loc_7de89f:
mov edx, dword ptr [esp + 020h]
push edx
push ebx
call near ptr sub_7de900
mov al, byte ptr [ebx + 01ADh]
add esp, 8
test al, al
jbe short loc_7de8e9
mov ecx, dword ptr [esp + 014h]
mov eax, 1
cmp ecx, eax
jle short loc_7de8da
loc_7de8c4:
mov ecx, dword ptr [ebx + 01B0h]
add ecx, eax
inc eax
mov dl, byte ptr [ecx - 1]
mov byte ptr [ecx], dl
mov ecx, dword ptr [esp + 014h]
cmp eax, ecx
jl short loc_7de8c4
loc_7de8da:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 01B0h]
mov dl, byte ptr [edx]
mov byte ptr [eax + ecx*1], dl
loc_7de8e9:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
