.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d8520
public loc_7d8556
public loc_7d855a
public loc_7d8571
public loc_7d8593
public loc_7d85ae
public loc_7d85e4
public loc_7d85f0
public loc_7d85f1
public loc_7d85f9
public loc_7d8620
public loc_7d8658
public loc_7d8694
public loc_7d86a4
public loc_7d86a7
public loc_7d86bb
public loc_7d86cb
public loc_7d8701
public loc_7d870d
public loc_7d8710
public loc_7d8718
public loc_7d873f
public loc_7d8777
public loc_7d87a7
public loc_7d87b7
public loc_7d87ba
public loc_7d87ce
public loc_7d87de
public loc_7d8814
public loc_7d8820
public loc_7d8823
public loc_7d882b
public loc_7d8849
public loc_7d885b
public loc_7d8863
public loc_7d886e
public loc_7d8882
public loc_7d8891
public loc_7d889a
public loc_7d88b4
public loc_7d88e2
public loc_7d8903
public loc_7d890e
public loc_7d8922
public loc_7d8941
public loc_7d894c
public loc_7d897f
public loc_7d89b3
public loc_7d89d1
public loc_7d89de
public loc_7d89f5
public loc_7d8a26
public loc_7d8a31
public loc_7d8a5c
public loc_7d8ad0
public loc_7d8b3e
public loc_7d8b58
public loc_7d8b6f
public loc_7d8bd0
public loc_7d8bdb
public loc_7d8c29
public loc_7d8c43
public loc_7d8c53
public loc_7d8c90
public loc_7d8ca4
public loc_7d8cbc
public loc_7d8cc9
public loc_7d8cd8
public loc_7d8d07
public loc_7d8d13
public loc_7d8d56
public loc_7d8d86
public loc_7d8d98
public loc_7d8e05
public loc_7d8e0e
public loc_7d8e28
public loc_7d8e4b
public loc_7d8e68
public loc_7d8e77
public loc_7d8ebf
public loc_7d8ec2
public loc_7d8edc
public loc_7d8f2e
public loc_7d8f59
public loc_7d8f73
public loc_7d9041
public loc_7d905b
public loc_7d9079
public loc_7d9095
public loc_7d90ad
public loc_7d9131
public loc_7d9133
public loc_7d914d
public loc_7d9191
public loc_7d920a
public loc_7d9237
public loc_7d938d
public loc_7d939f
public loc_7d93b9
public loc_7d93d9
public loc_7d9406
public loc_7d9433
public loc_7d9512
public loc_7d9527
public loc_7d955e
public loc_7d9564
public loc_7d9580
public loc_7d9598
.text segment byte public use32 'CODE'
sub_7d8520:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
db 0Fh,084h,025h,010h,00h,00h ; je 0x7d955e
mov al, byte ptr [eax + 8]
test al, 4
je short loc_7d8556
cmp al, 3
db 0Fh,084h,016h,010h,00h,00h ; je 0x7d955e
mov esi, dword ptr [esp + 018h]
test esi, esi
db 0Fh,084h,0Ah,010h,00h,00h ; je 0x7d955e
jmp short loc_7d855a
loc_7d8556:
mov esi, dword ptr [esp + 018h]
loc_7d855a:
and eax, 0FFh
push ebp
cmp eax, 6
push edi
db 0Fh,087h,0BDh,0Fh,00h,00h ; ja 0x7d9527
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d9564]
dd offset loc_7d9564
loc_7d8571:
mov edx, dword ptr [esp + 018h]
xor eax, eax
mov al, byte ptr [edx + 9]
dec eax
cmp eax, 0Fh
db 0Fh,087h,0A3h,0Fh,00h,00h ; ja 0x7d9527
xor ecx, ecx
db 08Ah,088h ; mov cl, byte ptr [eax + 0x7d9598]
dd offset loc_7d9598
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7d9580]
dd offset loc_7d9580
loc_7d8593:
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 01Ch]
test eax, eax
mov edx, 7
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 024h]
mov ebp, eax
loc_7d85ae:
mov bl, byte ptr [esi]
mov cl, dl
mov al, bl
shr al, cl
xor cx, cx
and al, 1
mov cl, al
mov eax, dword ptr [esp + 020h]
cmp cx, word ptr [eax + 8]
jne short loc_7d85e4
mov ecx, 7
mov eax, 07F7Fh
sub ecx, edx
sar eax, cl
mov ecx, edx
and al, bl
mov byte ptr [esi], al
mov bl, byte ptr [edi + 8]
shl bl, cl
or bl, al
mov byte ptr [esi], bl
loc_7d85e4:
test edx, edx
jne short loc_7d85f0
mov edx, 7
inc esi
jmp short loc_7d85f1
loc_7d85f0:
dec edx
loc_7d85f1:
dec ebp
jne short loc_7d85ae
jmp near ptr loc_7d9527
loc_7d85f9:
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 01Ch]
mov edx, 6
test edi, edi
je near ptr loc_7d86bb
test eax, eax
jbe near ptr loc_7d9527
mov ecx, eax
mov dword ptr [esp + 01Ch], ecx
loc_7d8620:
mov bl, byte ptr [esi]
mov cl, dl
mov al, bl
mov ebp, dword ptr [esp + 020h]
shr al, cl
xor cx, cx
and al, 3
mov cl, al
cmp cx, word ptr [ebp + 8]
jne short loc_7d8658
mov ecx, 6
mov eax, 03F3Fh
sub ecx, edx
sar eax, cl
mov ecx, dword ptr [esp + 024h]
and al, bl
mov byte ptr [esi], al
mov bl, byte ptr [ecx + 8]
mov ecx, edx
shl bl, cl
jmp short loc_7d8694
loc_7d8658:
mov byte ptr [esp + 02Ch], al
mov ebx, 03F3Fh
mov eax, dword ptr [esp + 02Ch]
and eax, 0FFh
lea ecx, [eax*4]
or ecx, eax
shl ecx, 2
or ecx, eax
shl ecx, 2
or ecx, eax
mov al, byte ptr [ecx + edi*1]
mov ecx, 6
sub ecx, edx
sar ebx, cl
mov cl, byte ptr [esi]
shr al, 6
and bl, cl
mov ecx, edx
shl al, cl
loc_7d8694:
or bl, al
test edx, edx
mov byte ptr [esi], bl
jne short loc_7d86a4
mov edx, 6
inc esi
jmp short loc_7d86a7
loc_7d86a4:
sub edx, 2
loc_7d86a7:
mov eax, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d8620
jmp near ptr loc_7d9527
loc_7d86bb:
test eax, eax
jbe near ptr loc_7d9527
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 024h]
loc_7d86cb:
mov bl, byte ptr [esi]
mov cl, dl
mov al, bl
shr al, cl
xor cx, cx
and al, 3
mov cl, al
mov eax, dword ptr [esp + 020h]
cmp cx, word ptr [eax + 8]
jne short loc_7d8701
mov ecx, 6
mov eax, 03F3Fh
sub ecx, edx
sar eax, cl
mov ecx, edx
and al, bl
mov byte ptr [esi], al
mov bl, byte ptr [edi + 8]
shl bl, cl
or bl, al
mov byte ptr [esi], bl
loc_7d8701:
test edx, edx
jne short loc_7d870d
mov edx, 6
inc esi
jmp short loc_7d8710
loc_7d870d:
sub edx, 2
loc_7d8710:
dec ebp
jne short loc_7d86cb
jmp near ptr loc_7d9527
loc_7d8718:
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 01Ch]
mov edx, 4
test edi, edi
je near ptr loc_7d87ce
test eax, eax
jbe near ptr loc_7d9527
mov ecx, eax
mov dword ptr [esp + 01Ch], ecx
loc_7d873f:
mov bl, byte ptr [esi]
mov cl, dl
mov al, bl
mov ebp, dword ptr [esp + 020h]
shr al, cl
xor cx, cx
and al, 0Fh
mov cl, al
cmp cx, word ptr [ebp + 8]
jne short loc_7d8777
mov ecx, 4
mov eax, 0F0Fh
sub ecx, edx
sar eax, cl
mov ecx, dword ptr [esp + 024h]
and al, bl
mov byte ptr [esi], al
mov bl, byte ptr [ecx + 8]
mov ecx, edx
shl bl, cl
jmp short loc_7d87a7
loc_7d8777:
mov byte ptr [esp + 02Ch], al
mov ebx, 0F0Fh
mov eax, dword ptr [esp + 02Ch]
and eax, 0FFh
mov ecx, eax
shl ecx, 4
or ecx, eax
mov al, byte ptr [ecx + edi*1]
mov ecx, 4
sub ecx, edx
sar ebx, cl
mov cl, byte ptr [esi]
shr al, 4
and bl, cl
mov ecx, edx
shl al, cl
loc_7d87a7:
or bl, al
test edx, edx
mov byte ptr [esi], bl
jne short loc_7d87b7
mov edx, 4
inc esi
jmp short loc_7d87ba
loc_7d87b7:
sub edx, 4
loc_7d87ba:
mov eax, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d873f
jmp near ptr loc_7d9527
loc_7d87ce:
test eax, eax
jbe near ptr loc_7d9527
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 024h]
loc_7d87de:
mov bl, byte ptr [esi]
mov cl, dl
mov al, bl
shr al, cl
xor cx, cx
and al, 0Fh
mov cl, al
mov eax, dword ptr [esp + 020h]
cmp cx, word ptr [eax + 8]
jne short loc_7d8814
mov ecx, 4
mov eax, 0F0Fh
sub ecx, edx
sar eax, cl
mov ecx, edx
and al, bl
mov byte ptr [esi], al
mov bl, byte ptr [edi + 8]
shl bl, cl
or bl, al
mov byte ptr [esi], bl
loc_7d8814:
test edx, edx
jne short loc_7d8820
mov edx, 4
inc esi
jmp short loc_7d8823
loc_7d8820:
sub edx, 4
loc_7d8823:
dec ebp
jne short loc_7d87de
jmp near ptr loc_7d9527
loc_7d882b:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
je short loc_7d886e
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
test eax, eax
jbe near ptr loc_7d9527
mov ebp, dword ptr [esp + 024h]
mov edi, eax
loc_7d8849:
mov al, byte ptr [ecx]
xor bx, bx
mov bl, al
cmp bx, word ptr [esi + 8]
jne short loc_7d885b
mov al, byte ptr [ebp + 8]
jmp short loc_7d8863
loc_7d885b:
and eax, 0FFh
mov al, byte ptr [eax + edx*1]
loc_7d8863:
mov byte ptr [ecx], al
inc ecx
dec edi
jne short loc_7d8849
jmp near ptr loc_7d9527
loc_7d886e:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
test ecx, ecx
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 024h]
loc_7d8882:
movzx dx, byte ptr [eax]
cmp dx, word ptr [esi + 8]
jne short loc_7d8891
mov dl, byte ptr [edi + 8]
mov byte ptr [eax], dl
loc_7d8891:
inc eax
dec ecx
jne short loc_7d8882
jmp near ptr loc_7d9527
loc_7d889a:
mov edi, dword ptr [esp + 038h]
test edi, edi
je short loc_7d890e
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
test eax, eax
jbe near ptr loc_7d9527
mov esi, eax
loc_7d88b4:
mov bl, byte ptr [edx]
mov al, byte ptr [edx + 1]
xor cx, cx
mov cl, bl
movzx bp, al
shl ecx, 8
add ecx, ebp
mov ebp, dword ptr [esp + 020h]
cmp cx, word ptr [ebp + 8]
jne short loc_7d88e2
mov eax, dword ptr [esp + 024h]
mov cl, byte ptr [eax + 9]
mov byte ptr [edx], cl
mov al, byte ptr [eax + 8]
mov byte ptr [edx + 1], al
jmp short loc_7d8903
loc_7d88e2:
mov cl, byte ptr [esp + 044h]
and eax, 0FFh
shr eax, cl
and ebx, 0FFh
mov ecx, dword ptr [edi + eax*4]
xor eax, eax
mov bx, word ptr [ecx + ebx*2]
mov al, bh
mov byte ptr [edx + 1], bl
mov byte ptr [edx], al
loc_7d8903:
add edx, 2
dec esi
jne short loc_7d88b4
jmp near ptr loc_7d9527
loc_7d890e:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
test ecx, ecx
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 024h]
loc_7d8922:
movzx dx, byte ptr [eax]
movzx bx, byte ptr [eax + 1]
shl edx, 8
add edx, ebx
cmp dx, word ptr [esi + 8]
jne short loc_7d8941
mov dl, byte ptr [edi + 9]
mov byte ptr [eax], dl
mov dl, byte ptr [edi + 8]
mov byte ptr [eax + 1], dl
loc_7d8941:
add eax, 2
dec ecx
jne short loc_7d8922
jmp near ptr loc_7d9527
loc_7d894c:
mov eax, dword ptr [esp + 018h]
mov cl, byte ptr [eax + 9]
mov eax, dword ptr [esp + 010h]
cmp cl, 8
jne near ptr loc_7d8a31
mov edx, dword ptr [esp + 02Ch]
test edx, edx
je short loc_7d89de
test eax, eax
jbe near ptr loc_7d9527
mov ecx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 024h]
lea eax, [ecx + 2]
loc_7d897f:
mov cl, byte ptr [eax - 2]
xor bx, bx
mov bl, cl
cmp bx, word ptr [esi + 2]
jne short loc_7d89b3
movzx bx, byte ptr [eax - 1]
cmp bx, word ptr [esi + 4]
jne short loc_7d89b3
movzx bx, byte ptr [eax]
cmp bx, word ptr [esi + 6]
jne short loc_7d89b3
mov cl, byte ptr [edi + 2]
mov byte ptr [eax - 2], cl
mov cl, byte ptr [edi + 4]
mov byte ptr [eax - 1], cl
mov cl, byte ptr [edi + 6]
jmp short loc_7d89d1
loc_7d89b3:
and ecx, 0FFh
mov cl, byte ptr [ecx + edx*1]
mov byte ptr [eax - 2], cl
xor ecx, ecx
mov cl, byte ptr [eax - 1]
mov cl, byte ptr [ecx + edx*1]
mov byte ptr [eax - 1], cl
xor ecx, ecx
mov cl, byte ptr [eax]
mov cl, byte ptr [ecx + edx*1]
loc_7d89d1:
mov byte ptr [eax], cl
add eax, 3
dec ebp
jne short loc_7d897f
jmp near ptr loc_7d9527
loc_7d89de:
test eax, eax
jbe near ptr loc_7d9527
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 024h]
lea eax, [edx + 2]
loc_7d89f5:
movzx dx, byte ptr [eax - 2]
cmp dx, word ptr [esi + 2]
jne short loc_7d8a26
movzx dx, byte ptr [eax - 1]
cmp dx, word ptr [esi + 4]
jne short loc_7d8a26
movzx dx, byte ptr [eax]
cmp dx, word ptr [esi + 6]
jne short loc_7d8a26
mov dl, byte ptr [ecx + 2]
mov byte ptr [eax - 2], dl
mov dl, byte ptr [ecx + 4]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [ecx + 6]
mov byte ptr [eax], dl
loc_7d8a26:
add eax, 3
dec edi
jne short loc_7d89f5
jmp near ptr loc_7d9527
loc_7d8a31:
mov edi, dword ptr [esp + 038h]
test edi, edi
je near ptr loc_7d8b58
test eax, eax
jbe near ptr loc_7d9527
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 024h]
add eax, 2
mov dword ptr [esp + 01Ch], ecx
loc_7d8a5c:
mov cl, byte ptr [eax - 2]
mov bl, byte ptr [eax - 1]
mov byte ptr [esp + 02Ch], cl
movzx cx, cl
movzx si, bl
shl ecx, 8
add ecx, esi
mov esi, dword ptr [esp + 020h]
cmp cx, word ptr [esi + 2]
jne short loc_7d8ad0
movzx cx, byte ptr [eax]
movzx si, byte ptr [eax + 1]
shl ecx, 8
add ecx, esi
mov esi, dword ptr [esp + 020h]
cmp cx, word ptr [esi + 4]
jne short loc_7d8ad0
movzx cx, byte ptr [eax + 2]
movzx si, byte ptr [eax + 3]
shl ecx, 8
add ecx, esi
mov esi, dword ptr [esp + 020h]
cmp cx, word ptr [esi + 6]
jne short loc_7d8ad0
mov cl, byte ptr [edx + 3]
mov byte ptr [eax - 2], cl
mov cl, byte ptr [edx + 2]
mov byte ptr [eax - 1], cl
mov cl, byte ptr [edx + 5]
mov byte ptr [eax], cl
mov cl, byte ptr [edx + 4]
mov byte ptr [eax + 1], cl
mov cl, byte ptr [edx + 7]
mov byte ptr [eax + 2], cl
mov cl, byte ptr [edx + 6]
jmp short loc_7d8b3e
loc_7d8ad0:
mov edx, ebp
mov esi, dword ptr [esp + 02Ch]
and edx, 0FFh
and ebx, 0FFh
mov cl, dl
and esi, 0FFh
shr ebx, cl
mov ecx, dword ptr [edi + ebx*4]
xor ebx, ebx
mov cx, word ptr [ecx + esi*2]
mov bl, ch
mov byte ptr [eax - 1], cl
xor ecx, ecx
mov byte ptr [eax - 2], bl
mov cl, byte ptr [eax + 1]
xor ebx, ebx
mov esi, ecx
mov cl, dl
shr esi, cl
xor ecx, ecx
mov cl, byte ptr [eax]
mov esi, dword ptr [edi + esi*4]
mov cx, word ptr [esi + ecx*2]
mov bl, ch
mov byte ptr [eax + 1], cl
xor ecx, ecx
mov byte ptr [eax], bl
mov cl, byte ptr [eax + 3]
mov esi, ecx
mov cl, dl
shr esi, cl
xor edx, edx
mov dl, byte ptr [eax + 2]
mov ecx, dword ptr [edi + esi*4]
mov cx, word ptr [ecx + edx*2]
xor edx, edx
mov dl, ch
mov byte ptr [eax + 2], dl
mov edx, dword ptr [esp + 024h]
loc_7d8b3e:
mov byte ptr [eax + 3], cl
mov ecx, dword ptr [esp + 01Ch]
add eax, 6
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_7d8a5c
jmp near ptr loc_7d9527
loc_7d8b58:
test eax, eax
jbe near ptr loc_7d9527
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 024h]
add eax, 2
loc_7d8b6f:
movzx dx, byte ptr [eax - 2]
movzx bx, byte ptr [eax - 1]
shl edx, 8
add edx, ebx
cmp dx, word ptr [esi + 2]
jne short loc_7d8bd0
movzx dx, byte ptr [eax]
movzx bx, byte ptr [eax + 1]
shl edx, 8
add edx, ebx
cmp dx, word ptr [esi + 4]
jne short loc_7d8bd0
movzx dx, byte ptr [eax + 2]
movzx bx, byte ptr [eax + 3]
shl edx, 8
add edx, ebx
cmp dx, word ptr [esi + 6]
jne short loc_7d8bd0
mov dl, byte ptr [ecx + 3]
mov byte ptr [eax - 2], dl
mov dl, byte ptr [ecx + 2]
mov byte ptr [eax - 1], dl
mov dl, byte ptr [ecx + 5]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 4]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [ecx + 7]
mov byte ptr [eax + 2], dl
mov dl, byte ptr [ecx + 6]
mov byte ptr [eax + 3], dl
loc_7d8bd0:
add eax, 6
dec edi
jne short loc_7d8b6f
jmp near ptr loc_7d9527
loc_7d8bdb:
mov eax, dword ptr [esp + 018h]
cmp byte ptr [eax + 9], 8
jne near ptr loc_7d8d13
mov ebp, dword ptr [esp + 034h]
test ebp, ebp
je near ptr loc_7d8ca4
mov eax, dword ptr [esp + 030h]
test eax, eax
je near ptr loc_7d8ca4
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je near ptr loc_7d8ca4
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
test eax, eax
mov esi, ecx
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 028h]
mov edx, eax
mov dword ptr [esp + 01Ch], edx
loc_7d8c29:
movzx ax, byte ptr [ecx + 1]
cmp ax, 0FFh
jne short loc_7d8c43
mov edx, dword ptr [esp + 02Ch]
xor eax, eax
mov al, byte ptr [ecx]
mov al, byte ptr [eax + edx*1]
mov byte ptr [esi], al
jmp short loc_7d8c90
loc_7d8c43:
test ax, ax
jne short loc_7d8c53
mov edx, dword ptr [esp + 024h]
mov al, byte ptr [edx + 8]
mov byte ptr [esi], al
jmp short loc_7d8c90
loc_7d8c53:
xor ebx, ebx
mov edx, 0FFh
mov bl, byte ptr [ecx]
sub edx, eax
imul dx, word ptr [edi + 8]
movzx bx, byte ptr [ebx + ebp*1]
imul ebx, eax
lea eax, [edx + ebx*1 + 080h]
and eax, 0FFFFh
mov edx, eax
shr edx, 8
add edx, eax
mov eax, dword ptr [esp + 030h]
sar edx, 8
and edx, 0FFh
mov dl, byte ptr [edx + eax*1]
mov byte ptr [esi], dl
loc_7d8c90:
mov eax, dword ptr [esp + 01Ch]
add ecx, 2
inc esi
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_7d8c29
jmp near ptr loc_7d9527
loc_7d8ca4:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
test eax, eax
mov esi, ecx
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 028h]
mov ebp, eax
loc_7d8cbc:
mov al, byte ptr [ecx + 1]
cmp al, 0FFh
jne short loc_7d8cc9
mov al, byte ptr [ecx]
mov byte ptr [esi], al
jmp short loc_7d8d07
loc_7d8cc9:
test al, al
jne short loc_7d8cd8
mov edx, dword ptr [esp + 024h]
mov al, byte ptr [edx + 8]
mov byte ptr [esi], al
jmp short loc_7d8d07
loc_7d8cd8:
movzx bx, byte ptr [ecx]
movzx ax, al
mov edx, 0FFh
imul ebx, eax
sub edx, eax
imul dx, word ptr [edi + 8]
lea eax, [edx + ebx*1 + 080h]
and eax, 0FFFFh
mov edx, eax
shr edx, 8
add edx, eax
sar edx, 8
mov byte ptr [esi], dl
loc_7d8d07:
add ecx, 2
inc esi
dec ebp
jne short loc_7d8cbc
jmp near ptr loc_7d9527
loc_7d8d13:
mov eax, dword ptr [esp + 038h]
test eax, eax
je near ptr loc_7d8e28
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je near ptr loc_7d8e28
mov eax, dword ptr [esp + 040h]
test eax, eax
je near ptr loc_7d8e28
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
test eax, eax
mov esi, edx
jbe near ptr loc_7d9527
mov bl, byte ptr [esp + 044h]
mov edi, dword ptr [esp + 024h]
inc edx
mov dword ptr [esp + 01Ch], eax
loc_7d8d56:
movzx ax, byte ptr [edx + 1]
movzx cx, byte ptr [edx + 2]
shl eax, 8
add eax, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_7d8d86
mov ebp, dword ptr [esp + 038h]
xor eax, eax
mov al, byte ptr [edx]
mov cl, bl
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [edx - 1]
mov eax, dword ptr [ebp + eax*4]
mov ax, word ptr [eax + ecx*2]
jmp short loc_7d8e05
loc_7d8d86:
test ax, ax
jne short loc_7d8d98
mov al, byte ptr [edi + 9]
mov byte ptr [esi], al
mov cl, byte ptr [edi + 8]
mov byte ptr [esi + 1], cl
jmp short loc_7d8e0e
loc_7d8d98:
xor ecx, ecx
mov ebp, dword ptr [esp + 040h]
mov cl, byte ptr [edx]
and eax, 0FFFFh
mov edi, ecx
mov cl, bl
shr edi, cl
xor ecx, ecx
mov cl, byte ptr [edx - 1]
mov edi, dword ptr [ebp + edi*4]
xor ebp, ebp
mov bp, word ptr [edi + ecx*2]
mov edi, dword ptr [esp + 028h]
xor ecx, ecx
imul ebp, eax
mov cx, word ptr [edi + 8]
mov edi, 0FFFFh
sub edi, eax
imul ecx, edi
lea ecx, [ecx + ebp*1 + 08000h]
mov eax, ecx
shr eax, 010h
add eax, ecx
mov cl, bl
shr eax, 010h
and eax, 0FFFFh
mov edi, eax
and edi, 0FFh
shr edi, cl
mov ecx, dword ptr [esp + 03Ch]
shr eax, 8
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [esp + 024h]
mov ax, word ptr [ecx + eax*2]
loc_7d8e05:
xor ecx, ecx
mov byte ptr [esi + 1], al
mov cl, ah
mov byte ptr [esi], cl
loc_7d8e0e:
mov eax, dword ptr [esp + 01Ch]
add edx, 4
add esi, 2
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d8d56
jmp near ptr loc_7d9527
loc_7d8e28:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
test eax, eax
mov esi, ecx
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 028h]
mov edx, eax
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 024h]
add ecx, 3
loc_7d8e4b:
movzx ax, byte ptr [ecx - 1]
movzx bx, byte ptr [ecx]
shl eax, 8
add eax, ebx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_7d8e68
mov ax, word ptr [ecx - 3]
mov word ptr [esi], ax
jmp short loc_7d8ec2
loc_7d8e68:
test ax, ax
jne short loc_7d8e77
mov al, byte ptr [edx + 9]
mov byte ptr [esi], al
mov al, byte ptr [edx + 8]
jmp short loc_7d8ebf
loc_7d8e77:
movzx dx, byte ptr [ecx - 3]
movzx bx, byte ptr [ecx - 2]
shl edx, 8
add edx, ebx
and eax, 0FFFFh
xor ebx, ebx
mov ebp, 0FFFFh
mov bx, word ptr [edi + 8]
and edx, 0FFFFh
sub ebp, eax
imul edx, eax
imul ebx, ebp
lea edx, [edx + ebx*1 + 08000h]
mov eax, edx
shr eax, 010h
add eax, edx
shr eax, 010h
xor edx, edx
mov dl, ah
mov byte ptr [esi], dl
mov edx, dword ptr [esp + 024h]
loc_7d8ebf:
mov byte ptr [esi + 1], al
loc_7d8ec2:
mov eax, dword ptr [esp + 01Ch]
add ecx, 4
add esi, 2
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d8e4b
jmp near ptr loc_7d9527
loc_7d8edc:
mov eax, dword ptr [esp + 018h]
cmp byte ptr [eax + 9], 8
jne near ptr loc_7d914d
mov edx, dword ptr [esp + 034h]
test edx, edx
je near ptr loc_7d905b
mov eax, dword ptr [esp + 030h]
test eax, eax
je near ptr loc_7d905b
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je near ptr loc_7d905b
mov eax, dword ptr [esp + 010h]
test eax, eax
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
lea esi, [edi + 2]
inc edi
loc_7d8f2e:
mov al, byte ptr [edi + 2]
cmp al, 0FFh
jne short loc_7d8f59
xor eax, eax
mov al, byte ptr [edi - 1]
mov al, byte ptr [eax + ecx*1]
mov byte ptr [esi - 2], al
xor eax, eax
mov al, byte ptr [edi]
mov al, byte ptr [eax + ecx*1]
mov byte ptr [esi - 1], al
xor eax, eax
mov al, byte ptr [edi + 1]
mov al, byte ptr [eax + ecx*1]
mov byte ptr [esi], al
jmp near ptr loc_7d9041
loc_7d8f59:
test al, al
jne short loc_7d8f73
mov al, byte ptr [ebx + 2]
mov byte ptr [esi - 2], al
mov al, byte ptr [ebx + 4]
mov byte ptr [esi - 1], al
mov al, byte ptr [ebx + 6]
mov byte ptr [esi], al
jmp near ptr loc_7d9041
loc_7d8f73:
xor ebx, ebx
mov ecx, 0FFh
mov bl, byte ptr [edi - 1]
movzx ax, al
movzx dx, byte ptr [ebx + edx*1]
mov bx, word ptr [ebp + 2]
sub ecx, eax
imul edx, eax
imul bx, cx
lea edx, [edx + ebx*1 + 080h]
and edx, 0FFFFh
mov ebx, edx
shr ebx, 8
add ebx, edx
mov edx, dword ptr [esp + 030h]
sar ebx, 8
and ebx, 0FFh
mov dl, byte ptr [ebx + edx*1]
mov ebx, dword ptr [esp + 034h]
mov byte ptr [esi - 2], dl
xor edx, edx
mov dl, byte ptr [edi]
movzx dx, byte ptr [edx + ebx*1]
mov bx, word ptr [ebp + 4]
imul edx, eax
imul bx, cx
lea edx, [edx + ebx*1 + 080h]
and edx, 0FFFFh
mov ebx, edx
shr ebx, 8
add ebx, edx
mov edx, dword ptr [esp + 030h]
sar ebx, 8
and ebx, 0FFh
mov dl, byte ptr [ebx + edx*1]
mov byte ptr [esi - 1], dl
xor edx, edx
mov dl, byte ptr [edi + 1]
mov ebx, edx
mov edx, dword ptr [esp + 034h]
movzx bx, byte ptr [ebx + edx*1]
imul ebx, eax
mov ax, word ptr [ebp + 6]
imul ax, cx
lea eax, [ebx + eax*1 + 080h]
mov ebx, dword ptr [esp + 024h]
and eax, 0FFFFh
mov ecx, eax
shr ecx, 8
add ecx, eax
mov eax, dword ptr [esp + 030h]
sar ecx, 8
and ecx, 0FFh
mov cl, byte ptr [ecx + eax*1]
mov byte ptr [esi], cl
mov ecx, dword ptr [esp + 02Ch]
loc_7d9041:
mov eax, dword ptr [esp + 01Ch]
add edi, 4
add esi, 3
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d8f2e
jmp near ptr loc_7d9527
loc_7d905b:
mov eax, dword ptr [esp + 010h]
test eax, eax
jbe near ptr loc_7d9527
mov edi, dword ptr [esp + 01Ch]
mov edx, eax
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 024h]
lea esi, [edi + 2]
inc edi
loc_7d9079:
mov al, byte ptr [edi + 2]
cmp al, 0FFh
jne short loc_7d9095
mov al, byte ptr [edi - 1]
mov byte ptr [esi - 2], al
mov cl, byte ptr [edi]
mov byte ptr [esi - 1], cl
mov al, byte ptr [edi + 1]
mov byte ptr [esi], al
jmp near ptr loc_7d9133
loc_7d9095:
test al, al
jne short loc_7d90ad
mov cl, byte ptr [edx + 2]
mov byte ptr [esi - 2], cl
mov al, byte ptr [edx + 4]
mov byte ptr [esi - 1], al
mov cl, byte ptr [edx + 6]
jmp near ptr loc_7d9131
loc_7d90ad:
movzx bx, byte ptr [edi - 1]
mov bp, word ptr [edx + 2]
mov ecx, 0FFh
movzx ax, al
sub ecx, eax
imul ebx, eax
imul bp, cx
lea ebp, [ebx + ebp*1 + 080h]
and ebp, 0FFFFh
mov ebx, ebp
shr ebx, 8
add ebx, ebp
sar ebx, 8
mov byte ptr [esi - 2], bl
mov bx, word ptr [edx + 4]
movzx bp, byte ptr [edi]
imul bx, cx
imul ebp, eax
lea ebp, [ebx + ebp*1 + 080h]
and ebp, 0FFFFh
mov ebx, ebp
shr ebx, 8
add ebx, ebp
sar ebx, 8
mov byte ptr [esi - 1], bl
movzx bx, byte ptr [edi + 1]
imul ebx, eax
mov ax, word ptr [edx + 6]
imul ax, cx
lea eax, [ebx + eax*1 + 080h]
and eax, 0FFFFh
mov ecx, eax
shr ecx, 8
add ecx, eax
sar ecx, 8
loc_7d9131:
mov byte ptr [esi], cl
loc_7d9133:
mov eax, dword ptr [esp + 01Ch]
add edi, 4
add esi, 3
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7d9079
jmp near ptr loc_7d9527
loc_7d914d:
mov eax, dword ptr [esp + 038h]
test eax, eax
je near ptr loc_7d93b9
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je near ptr loc_7d93b9
mov eax, dword ptr [esp + 040h]
test eax, eax
je near ptr loc_7d93b9
mov eax, dword ptr [esp + 010h]
test eax, eax
jbe near ptr loc_7d9527
mov esi, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 044h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 024h]
lea edx, [esi + 2]
inc esi
loc_7d9191:
movzx di, byte ptr [esi + 5]
movzx cx, byte ptr [esi + 6]
shl edi, 8
add edi, ecx
db 066h,081h,0FFh,0FFh,0FFh ; cmp di, 0xffff
jne short loc_7d920a
xor ecx, ecx
mov eax, ebp
mov cl, byte ptr [esi]
mov edi, dword ptr [esp + 038h]
and eax, 0FFh
mov ebx, ecx
mov cl, al
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [esi - 1]
mov ebx, dword ptr [edi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [edx - 1], cl
xor ecx, ecx
mov byte ptr [edx - 2], bl
mov cl, byte ptr [esi + 2]
mov ebx, ecx
mov cl, al
shr ebx, cl
xor ecx, ecx
mov cl, byte ptr [esi + 1]
mov ebx, dword ptr [edi + ebx*4]
mov cx, word ptr [ebx + ecx*2]
xor ebx, ebx
mov bl, ch
mov byte ptr [edx + 1], cl
xor ecx, ecx
mov byte ptr [edx], bl
mov cl, byte ptr [esi + 4]
mov ebx, ecx
mov cl, al
shr ebx, cl
xor eax, eax
mov al, byte ptr [esi + 3]
mov ecx, dword ptr [edi + ebx*4]
jmp near ptr loc_7d938d
loc_7d920a:
test di, di
jne short loc_7d9237
mov cl, byte ptr [eax + 3]
mov byte ptr [edx - 2], cl
mov cl, byte ptr [eax + 2]
mov byte ptr [edx - 1], cl
mov cl, byte ptr [eax + 5]
mov byte ptr [edx], cl
mov cl, byte ptr [eax + 4]
mov byte ptr [edx + 1], cl
mov cl, byte ptr [eax + 7]
mov byte ptr [edx + 2], cl
mov cl, byte ptr [eax + 6]
mov byte ptr [edx + 3], cl
jmp near ptr loc_7d939f
loc_7d9237:
and edi, 0FFFFh
mov eax, 0FFFFh
sub eax, edi
mov ebx, ebp
mov dword ptr [esp + 01Ch], eax
mov ebp, dword ptr [esp + 040h]
and ebx, 0FFh
xor eax, eax
mov al, byte ptr [esi]
mov cl, bl
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [esi - 1]
mov eax, dword ptr [ebp + eax*4]
xor ebp, ebp
mov bp, word ptr [eax + ecx*2]
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
imul ebp, edi
mov cx, word ptr [eax + 2]
imul ecx, dword ptr [esp + 01Ch]
lea ecx, [ecx + ebp*1 + 08000h]
mov eax, ecx
shr eax, 010h
add eax, ecx
mov ecx, dword ptr [esp + 044h]
shr eax, 010h
and eax, 0FFFFh
and ecx, 0FFFFh
mov ebp, eax
mov dword ptr [esp + 020h], ecx
and ebp, 0FFh
shr ebp, cl
mov ecx, dword ptr [esp + 03Ch]
shr eax, 8
mov ecx, dword ptr [ecx + ebp*4]
mov ebp, dword ptr [esp + 040h]
mov ax, word ptr [ecx + eax*2]
xor ecx, ecx
mov cl, ah
mov byte ptr [edx - 1], al
xor eax, eax
mov byte ptr [edx - 2], cl
mov al, byte ptr [esi + 2]
mov cl, bl
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [esi + 1]
mov eax, dword ptr [ebp + eax*4]
xor ebp, ebp
mov bp, word ptr [eax + ecx*2]
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
imul ebp, edi
mov cx, word ptr [eax + 4]
imul ecx, dword ptr [esp + 01Ch]
lea ecx, [ecx + ebp*1 + 08000h]
mov eax, ecx
shr eax, 010h
add eax, ecx
shr eax, 010h
and eax, 0FFFFh
mov ecx, eax
and ecx, 0FFh
mov ebp, ecx
mov ecx, dword ptr [esp + 020h]
shr ebp, cl
shr eax, 8
mov ecx, ebp
mov ebp, dword ptr [esp + 03Ch]
mov ecx, dword ptr [ebp + ecx*4]
mov ax, word ptr [ecx + eax*2]
xor ecx, ecx
mov cl, ah
mov byte ptr [edx + 1], al
xor eax, eax
mov byte ptr [edx], cl
mov al, byte ptr [esi + 4]
mov cl, bl
mov ebx, dword ptr [esp + 040h]
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [esi + 3]
mov eax, dword ptr [ebx + eax*4]
xor ebx, ebx
mov bx, word ptr [eax + ecx*2]
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
imul ebx, edi
mov cx, word ptr [eax + 6]
imul ecx, dword ptr [esp + 01Ch]
lea ecx, [ebx + ecx*1 + 08000h]
mov eax, ecx
shr eax, 010h
add eax, ecx
mov ecx, dword ptr [esp + 020h]
shr eax, 010h
and eax, 0FFFFh
mov edi, eax
and edi, 0FFh
shr edi, cl
shr eax, 8
mov ecx, dword ptr [ebp + edi*4]
mov ebp, dword ptr [esp + 044h]
loc_7d938d:
mov ax, word ptr [ecx + eax*2]
xor ecx, ecx
mov cl, ah
mov byte ptr [edx + 3], al
mov eax, dword ptr [esp + 024h]
mov byte ptr [edx + 2], cl
loc_7d939f:
mov ecx, dword ptr [esp + 02Ch]
add esi, 8
add edx, 6
dec ecx
mov dword ptr [esp + 02Ch], ecx
jne near ptr loc_7d9191
jmp near ptr loc_7d9527
loc_7d93b9:
mov eax, dword ptr [esp + 010h]
test eax, eax
jbe near ptr loc_7d9527
mov ebp, dword ptr [esp + 01Ch]
mov edx, eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], edx
lea edi, [ebp + 2]
add ebp, 7
loc_7d93d9:
movzx cx, byte ptr [ebp - 1]
movzx dx, byte ptr [ebp]
shl ecx, 8
add ecx, edx
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
jne short loc_7d9406
lea ecx, [ebp - 7]
lea edx, [edi - 2]
mov esi, dword ptr [ecx]
mov dword ptr [edx], esi
mov cx, word ptr [ecx + 4]
mov word ptr [edx + 4], cx
jmp near ptr loc_7d9512
loc_7d9406:
test cx, cx
jne short loc_7d9433
mov dl, byte ptr [eax + 3]
mov byte ptr [edi - 2], dl
mov cl, byte ptr [eax + 2]
mov byte ptr [edi - 1], cl
mov dl, byte ptr [eax + 5]
mov byte ptr [edi], dl
mov cl, byte ptr [eax + 4]
mov byte ptr [edi + 1], cl
mov dl, byte ptr [eax + 7]
mov byte ptr [edi + 2], dl
mov cl, byte ptr [eax + 6]
mov byte ptr [edi + 3], cl
jmp near ptr loc_7d9512
loc_7d9433:
movzx ax, byte ptr [ebp - 5]
movzx dx, byte ptr [ebp - 4]
movzx si, byte ptr [ebp - 3]
shl eax, 8
add eax, edx
and ecx, 0FFFFh
movzx dx, byte ptr [ebp - 2]
movzx bx, byte ptr [ebp - 7]
shl esi, 8
add esi, edx
mov edx, 0FFFFh
sub edx, ecx
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 020h], edx
and eax, 0FFFFh
movzx dx, byte ptr [ebp - 6]
shl ebx, 8
add ebx, edx
mov edx, dword ptr [esp + 024h]
and ebx, 0FFFFh
and esi, 0FFFFh
imul ebx, ecx
xor ecx, ecx
mov cx, word ptr [edx + 2]
mov edx, dword ptr [esp + 020h]
imul ecx, edx
lea ebx, [ebx + ecx*1 + 08000h]
mov ecx, ebx
shr ecx, 010h
add ecx, ebx
xor ebx, ebx
shr ecx, 010h
mov bl, ch
mov byte ptr [edi - 1], cl
mov byte ptr [edi - 2], bl
mov ebx, dword ptr [esp + 024h]
xor ecx, ecx
mov cx, word ptr [ebx + 4]
mov ebx, dword ptr [esp + 02Ch]
imul ecx, edx
imul eax, ebx
lea eax, [ecx + eax*1 + 08000h]
imul esi, ebx
mov ecx, eax
shr ecx, 010h
add ecx, eax
xor eax, eax
shr ecx, 010h
mov al, ch
mov byte ptr [edi + 1], cl
mov byte ptr [edi], al
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
mov cx, word ptr [eax + 6]
imul ecx, edx
lea esi, [ecx + esi*1 + 08000h]
mov eax, esi
shr eax, 010h
add eax, esi
shr eax, 010h
xor ecx, ecx
mov byte ptr [edi + 3], al
mov cl, ah
mov eax, dword ptr [esp + 024h]
mov byte ptr [edi + 2], cl
loc_7d9512:
mov ecx, dword ptr [esp + 01Ch]
add ebp, 8
add edi, 6
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_7d93d9
loc_7d9527:
mov ecx, dword ptr [esp + 018h]
pop edi
pop ebp
mov al, byte ptr [ecx + 8]
test al, 4
je short loc_7d955e
mov bl, byte ptr [ecx + 0Ah]
and al, 0FBh
dec bl
mov byte ptr [ecx + 8], al
mov al, byte ptr [ecx + 9]
mov dl, bl
imul dl
mov byte ptr [ecx + 0Bh], al
and eax, 0FFh
imul eax, dword ptr [esp + 8]
add eax, 7
mov byte ptr [ecx + 0Ah], bl
shr eax, 3
mov dword ptr [ecx + 4], eax
loc_7d955e:
pop esi
pop ebx
pop ecx
ret
mov edi, edi
loc_7d9564:
dd offset loc_7d8571
dd offset loc_7d9527
dd offset loc_7d894c
dd offset loc_7d9527
dd offset loc_7d8bdb
dd offset loc_7d9527
dd offset loc_7d8edc
loc_7d9580:
dd offset loc_7d8593
dd offset loc_7d85f9
dd offset loc_7d8718
dd offset loc_7d882b
dd offset loc_7d889a
dd offset loc_7d9527
loc_7d9598:
db 00h,01h,05h,02h,05h,05h,05h,03h,05h,05h,05h,05h,05h,05h,05h,04h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
