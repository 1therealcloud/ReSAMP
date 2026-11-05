.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d7d40
public loc_7d7dd3
public loc_7d7e16
public loc_7d7e5e
public loc_7d7e77
public loc_7d7e8d
public loc_7d7eb8
public loc_7d7ef3
public loc_7d7f04
public loc_7d7f3a
public loc_7d7f73
public loc_7d8033
public loc_7d8059
public loc_7d806d
public loc_7d809c
public loc_7d80ab
public loc_7d80ec
public loc_7d80f0
public loc_7d8138
public loc_7d8170
public loc_7d817a
public loc_7d81d8
public loc_7d81ec
public loc_7d820a
public loc_7d8214
public loc_7d8257
public loc_7d8289
public loc_7d82be
public loc_7d8378
public loc_7d83a9
public loc_7d83bd
public loc_7d83e8
public loc_7d83f7
public loc_7d843c
public loc_7d847a
.text segment byte public use32 'CODE'
sub_7d7d40:
sub esp, 024h
push esi
mov esi, dword ptr [esp + 030h]
push edi
xor ecx, ecx
mov al, byte ptr [esi + 8]
mov edi, dword ptr [esi]
test al, 2
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 8], ecx
je near ptr loc_7d847a
mov edx, dword ptr [esp + 030h]
push ebx
push ebp
xor ebp, ebp
mov cx, word ptr [edx + 01DAh]
mov bp, word ptr [edx + 01DCh]
xor ebx, ebx
cmp al, 2
mov bx, word ptr [edx + 01DEh]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [esp + 01Ch], ebx
jne near ptr loc_7d80ec
cmp byte ptr [esi + 9], 8
jne near ptr loc_7d7f04
mov eax, dword ptr [edx + 0168h]
test eax, eax
je near ptr loc_7d7e77
mov eax, dword ptr [edx + 016Ch]
test eax, eax
je near ptr loc_7d7e77
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 040h]
test eax, eax
mov edi, esi
mov dword ptr [esp + 018h], esi
jbe near ptr loc_7d80f0
mov dword ptr [esp + 028h], eax
loc_7d7dd3:
mov esi, dword ptr [edx + 016Ch]
xor ecx, ecx
mov cl, byte ptr [edi]
inc edi
mov al, byte ptr [ecx + esi*1]
xor ecx, ecx
mov cl, byte ptr [edi]
inc edi
mov byte ptr [esp + 030h], al
mov cl, byte ptr [ecx + esi*1]
mov byte ptr [esp + 024h], cl
xor ecx, ecx
mov cl, byte ptr [edi]
inc edi
mov cl, byte ptr [ecx + esi*1]
mov byte ptr [esp + 020h], cl
mov cl, byte ptr [esp + 024h]
db 03Ah,0C1h ; cmp al, cl
jne short loc_7d7e16
cmp al, byte ptr [esp + 020h]
jne short loc_7d7e16
mov esi, dword ptr [esp + 018h]
mov al, byte ptr [edi - 1]
mov byte ptr [esi], al
jmp short loc_7d7e5e
loc_7d7e16:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 024h]
or ecx, 1
and eax, 0FFh
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 020h]
and ecx, 0FFh
imul eax, ebp
imul ecx, ebx
add ecx, eax
mov eax, dword ptr [esp + 030h]
and eax, 0FFh
mov esi, dword ptr [esp + 018h]
imul eax, dword ptr [esp + 038h]
add ecx, eax
mov eax, dword ptr [edx + 0168h]
shr ecx, 0Fh
mov cl, byte ptr [ecx + eax*1]
mov byte ptr [esi], cl
loc_7d7e5e:
mov eax, dword ptr [esp + 028h]
inc esi
dec eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 028h], eax
jne near ptr loc_7d7dd3
jmp near ptr loc_7d80ec
loc_7d7e77:
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 040h]
test eax, eax
mov edi, esi
jbe near ptr loc_7d80ec
mov dword ptr [esp + 020h], eax
loc_7d7e8d:
mov al, byte ptr [esi]
mov cl, byte ptr [esi + 1]
inc esi
mov byte ptr [esp + 024h], cl
inc esi
mov byte ptr [esp + 030h], al
mov cl, byte ptr [esi]
inc esi
mov byte ptr [esp + 028h], cl
mov cl, byte ptr [esp + 024h]
db 03Ah,0C1h ; cmp al, cl
jne short loc_7d7eb8
cmp al, byte ptr [esp + 028h]
jne short loc_7d7eb8
mov al, byte ptr [esi - 1]
mov byte ptr [edi], al
jmp short loc_7d7ef3
loc_7d7eb8:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 024h]
or ecx, 1
and eax, 0FFh
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 028h]
and ecx, 0FFh
imul eax, ebp
imul ecx, ebx
add ecx, eax
mov eax, dword ptr [esp + 030h]
and eax, 0FFh
imul eax, dword ptr [esp + 038h]
add ecx, eax
shr ecx, 0Fh
mov byte ptr [edi], cl
loc_7d7ef3:
mov eax, dword ptr [esp + 020h]
inc edi
dec eax
mov dword ptr [esp + 020h], eax
jne short loc_7d7e8d
jmp near ptr loc_7d80ec
loc_7d7f04:
mov eax, dword ptr [edx + 0178h]
test eax, eax
je near ptr loc_7d8059
mov eax, dword ptr [edx + 0174h]
test eax, eax
je near ptr loc_7d8059
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 040h]
test eax, eax
mov dword ptr [esp + 024h], edi
jbe near ptr loc_7d80ec
mov ecx, eax
mov dword ptr [esp + 020h], ecx
loc_7d7f3a:
xor eax, eax
xor ecx, ecx
mov ah, byte ptr [edi]
mov ch, byte ptr [edi + 2]
mov al, byte ptr [edi + 1]
mov cl, byte ptr [edi + 3]
add edi, 2
mov dword ptr [esp + 028h], ecx
add edi, 2
xor ecx, ecx
mov ch, byte ptr [edi]
mov cl, byte ptr [edi + 1]
add edi, 2
cmp ax, word ptr [esp + 028h]
mov esi, ecx
mov dword ptr [esp + 030h], edi
jne short loc_7d7f73
cmp ax, si
je near ptr loc_7d8033
loc_7d7f73:
and eax, 0FFFFh
mov ebx, dword ptr [edx + 0178h]
xor ecx, ecx
mov ebp, eax
mov cx, word ptr [edx + 0158h]
and ebp, 0FFh
mov edi, dword ptr [esp + 028h]
and esi, 0FFFFh
shr ebp, cl
shr eax, 8
and edi, 0FFFFh
mov ebx, dword ptr [ebx + ebp*4]
xor ebp, ebp
mov bp, word ptr [ebx + eax*2]
mov ebx, dword ptr [edx + 0178h]
mov eax, ebp
mov ebp, edi
and ebp, 0FFh
imul eax, dword ptr [esp + 038h]
shr ebp, cl
shr edi, 8
mov ebx, dword ptr [ebx + ebp*4]
xor ebp, ebp
mov bp, word ptr [ebx + edi*2]
mov ebx, esi
mov edi, ebp
mov ebp, dword ptr [esp + 02Ch]
imul edi, ebp
and ebx, 0FFh
add eax, edi
mov edi, dword ptr [edx + 0178h]
shr ebx, cl
shr esi, 8
mov edi, dword ptr [edi + ebx*4]
xor ebx, ebx
mov bx, word ptr [edi + esi*2]
mov edi, dword ptr [esp + 030h]
mov esi, ebx
mov ebx, dword ptr [esp + 01Ch]
imul esi, ebx
add eax, esi
shr eax, 0Fh
and eax, 0FFFFh
mov esi, eax
and esi, 0FFh
shr esi, cl
mov ecx, dword ptr [edx + 0174h]
shr eax, 8
mov ecx, dword ptr [ecx + esi*4]
mov ax, word ptr [ecx + eax*2]
mov ecx, dword ptr [esp + 010h]
or ecx, 1
mov dword ptr [esp + 010h], ecx
loc_7d8033:
mov esi, dword ptr [esp + 024h]
xor ecx, ecx
mov cl, ah
mov byte ptr [esi], cl
inc esi
mov byte ptr [esi], al
mov eax, dword ptr [esp + 020h]
inc esi
dec eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 020h], eax
jne near ptr loc_7d7f3a
jmp near ptr loc_7d80ec
loc_7d8059:
mov esi, dword ptr [esp + 040h]
test edi, edi
mov dword ptr [esp + 028h], esi
jbe near ptr loc_7d80ec
mov dword ptr [esp + 024h], edi
loc_7d806d:
xor eax, eax
xor ecx, ecx
mov ah, byte ptr [esi]
mov ch, byte ptr [esi + 2]
mov al, byte ptr [esi + 1]
mov cl, byte ptr [esi + 3]
add esi, 2
mov edi, eax
add esi, 2
xor eax, eax
mov ah, byte ptr [esi]
mov al, byte ptr [esi + 1]
add esi, 2
cmp di, cx
mov dword ptr [esp + 030h], esi
jne short loc_7d809c
cmp di, ax
je short loc_7d80ab
loc_7d809c:
mov esi, dword ptr [esp + 010h]
or esi, 1
mov dword ptr [esp + 010h], esi
mov esi, dword ptr [esp + 030h]
loc_7d80ab:
and eax, 0FFFFh
and ecx, 0FFFFh
imul eax, ebx
imul ecx, ebp
and edi, 0FFFFh
add eax, ecx
imul edi, dword ptr [esp + 038h]
add eax, edi
mov edi, dword ptr [esp + 028h]
shr eax, 0Fh
xor ecx, ecx
inc edi
mov cl, ah
mov byte ptr [edi - 1], cl
mov byte ptr [edi], al
mov eax, dword ptr [esp + 024h]
inc edi
dec eax
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 024h], eax
jne short loc_7d806d
loc_7d80ec:
mov esi, dword ptr [esp + 040h]
loc_7d80f0:
mov eax, dword ptr [esp + 03Ch]
cmp byte ptr [eax + 8], 6
jne near ptr loc_7d843c
cmp byte ptr [eax + 9], 8
jne near ptr loc_7d8257
mov eax, dword ptr [edx + 0168h]
test eax, eax
je near ptr loc_7d81d8
mov eax, dword ptr [edx + 016Ch]
test eax, eax
je near ptr loc_7d81d8
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 024h], esi
test eax, eax
jbe near ptr loc_7d843c
mov dword ptr [esp + 020h], eax
loc_7d8138:
mov edi, dword ptr [edx + 016Ch]
xor eax, eax
mov al, byte ptr [esi]
inc esi
xor ecx, ecx
mov cl, byte ptr [esi]
inc esi
mov al, byte ptr [eax + edi*1]
mov cl, byte ptr [ecx + edi*1]
mov byte ptr [esp + 030h], al
mov byte ptr [esp + 028h], cl
xor ecx, ecx
mov cl, byte ptr [esi]
inc esi
mov cl, byte ptr [ecx + edi*1]
mov byte ptr [esp + 040h], cl
mov cl, byte ptr [esp + 028h]
db 03Ah,0C1h ; cmp al, cl
jne short loc_7d8170
cmp al, byte ptr [esp + 040h]
je short loc_7d817a
loc_7d8170:
mov eax, dword ptr [esp + 010h]
or al, 1
mov dword ptr [esp + 010h], eax
loc_7d817a:
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 028h]
and eax, 0FFh
and ecx, 0FFh
imul eax, ebx
imul ecx, ebp
add eax, ecx
mov ecx, dword ptr [esp + 030h]
and ecx, 0FFh
mov edi, dword ptr [esp + 024h]
imul ecx, dword ptr [esp + 038h]
add eax, ecx
mov ecx, dword ptr [edx + 0168h]
shr eax, 0Fh
inc edi
mov al, byte ptr [eax + ecx*1]
mov byte ptr [edi - 1], al
mov cl, byte ptr [esi]
mov eax, dword ptr [esp + 020h]
mov byte ptr [edi], cl
inc edi
inc esi
dec eax
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 020h], eax
jne near ptr loc_7d8138
jmp near ptr loc_7d843c
loc_7d81d8:
mov eax, dword ptr [esp + 014h]
mov edi, esi
test eax, eax
jbe near ptr loc_7d843c
mov edx, eax
mov dword ptr [esp + 040h], edx
loc_7d81ec:
mov al, byte ptr [esi]
mov cl, byte ptr [esi + 1]
inc esi
mov byte ptr [esp + 030h], al
inc esi
mov byte ptr [esp + 038h], cl
mov dl, byte ptr [esi]
inc esi
db 03Ah,0C1h ; cmp al, cl
mov byte ptr [esp + 02Ch], dl
jne short loc_7d820a
db 03Ah,0C2h ; cmp al, dl
je short loc_7d8214
loc_7d820a:
mov eax, dword ptr [esp + 010h]
or al, 1
mov dword ptr [esp + 010h], eax
loc_7d8214:
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
and eax, 0FFh
and ecx, 0FFh
and edx, 0FFh
add eax, ecx
imul edx, ebx
imul eax, ebp
add eax, edx
shr eax, 8
mov byte ptr [edi], al
mov al, byte ptr [esi]
inc edi
mov byte ptr [edi], al
mov eax, dword ptr [esp + 040h]
inc edi
inc esi
dec eax
mov dword ptr [esp + 040h], eax
jne short loc_7d81ec
jmp near ptr loc_7d843c
loc_7d8257:
mov eax, dword ptr [edx + 0178h]
test eax, eax
je near ptr loc_7d83a9
mov eax, dword ptr [edx + 0174h]
test eax, eax
je near ptr loc_7d83a9
mov eax, dword ptr [esp + 014h]
mov ebp, esi
test eax, eax
mov dword ptr [esp + 040h], esi
jbe near ptr loc_7d843c
mov dword ptr [esp + 028h], eax
loc_7d8289:
xor eax, eax
xor ecx, ecx
mov ah, byte ptr [ebp]
mov ch, byte ptr [ebp + 2]
mov al, byte ptr [ebp + 1]
mov cl, byte ptr [ebp + 3]
add ebp, 2
xor ebx, ebx
add ebp, 2
mov edi, ecx
mov bh, byte ptr [ebp]
mov bl, byte ptr [ebp + 1]
add ebp, 2
cmp ax, di
mov dword ptr [esp + 030h], ebp
jne short loc_7d82be
cmp ax, bx
je near ptr loc_7d8378
loc_7d82be:
and eax, 0FFFFh
xor ecx, ecx
mov cx, word ptr [edx + 0158h]
mov ebp, eax
and ebp, 0FFh
mov esi, ebx
mov ebx, dword ptr [edx + 0178h]
and edi, 0FFFFh
shr ebp, cl
shr eax, 8
and esi, 0FFFFh
mov ebx, dword ptr [ebx + ebp*4]
xor ebp, ebp
mov bp, word ptr [ebx + eax*2]
mov ebx, dword ptr [edx + 0178h]
mov eax, ebp
mov ebp, edi
and ebp, 0FFh
imul eax, dword ptr [esp + 038h]
shr ebp, cl
shr edi, 8
mov ebx, dword ptr [ebx + ebp*4]
xor ebp, ebp
mov bp, word ptr [ebx + edi*2]
mov edi, dword ptr [edx + 0178h]
mov ebx, esi
imul ebp, dword ptr [esp + 02Ch]
and ebx, 0FFh
add eax, ebp
shr ebx, cl
shr esi, 8
mov ebp, dword ptr [esp + 030h]
mov edi, dword ptr [edi + ebx*4]
xor ebx, ebx
mov bx, word ptr [edi + esi*2]
imul ebx, dword ptr [esp + 01Ch]
add eax, ebx
shr eax, 0Fh
and eax, 0FFFFh
mov esi, eax
and esi, 0FFh
shr esi, cl
mov ecx, dword ptr [edx + 0174h]
shr eax, 8
mov ecx, dword ptr [ecx + esi*4]
mov esi, dword ptr [esp + 040h]
mov ax, word ptr [ecx + eax*2]
mov ecx, dword ptr [esp + 010h]
or ecx, 1
mov dword ptr [esp + 010h], ecx
loc_7d8378:
xor ecx, ecx
inc esi
mov cl, ah
mov byte ptr [esi - 1], cl
mov byte ptr [esi], al
mov al, byte ptr [ebp]
inc esi
mov byte ptr [esi], al
mov cl, byte ptr [ebp + 1]
mov eax, dword ptr [esp + 028h]
inc esi
inc ebp
mov byte ptr [esi], cl
inc esi
inc ebp
dec eax
mov dword ptr [esp + 040h], esi
mov dword ptr [esp + 028h], eax
jne near ptr loc_7d8289
jmp near ptr loc_7d843c
loc_7d83a9:
mov eax, dword ptr [esp + 014h]
mov ecx, esi
test eax, eax
jbe near ptr loc_7d843c
mov edx, eax
mov dword ptr [esp + 040h], edx
loc_7d83bd:
xor edx, edx
xor eax, eax
mov dl, byte ptr [ecx + 1]
mov al, byte ptr [ecx + 3]
mov dh, byte ptr [ecx]
mov ah, byte ptr [ecx + 2]
add ecx, 2
mov edi, eax
add ecx, 2
xor eax, eax
mov al, byte ptr [ecx + 1]
mov ah, byte ptr [ecx]
add ecx, 2
cmp dx, di
jne short loc_7d83e8
cmp dx, ax
je short loc_7d83f7
loc_7d83e8:
mov ebx, dword ptr [esp + 010h]
or ebx, 1
mov dword ptr [esp + 010h], ebx
mov ebx, dword ptr [esp + 01Ch]
loc_7d83f7:
and eax, 0FFFFh
and edi, 0FFFFh
imul eax, ebx
imul edi, ebp
and edx, 0FFFFh
add eax, edi
imul edx, dword ptr [esp + 038h]
add eax, edx
xor edx, edx
shr eax, 0Fh
mov dl, ah
mov byte ptr [esi], dl
inc esi
mov byte ptr [esi], al
mov al, byte ptr [ecx]
inc esi
mov byte ptr [esi], al
mov dl, byte ptr [ecx + 1]
mov eax, dword ptr [esp + 040h]
inc esi
inc ecx
mov byte ptr [esi], dl
inc esi
inc ecx
dec eax
mov dword ptr [esp + 040h], eax
jne short loc_7d83bd
loc_7d843c:
mov edx, dword ptr [esp + 03Ch]
pop ebp
mov al, byte ptr [edx + 0Ah]
mov bl, byte ptr [edx + 8]
add al, 0FEh
and bl, 0FDh
mov byte ptr [edx + 0Ah], al
mov cl, al
mov al, byte ptr [edx + 9]
mov byte ptr [edx + 8], bl
imul cl
mov byte ptr [edx + 0Bh], al
and eax, 0FFh
imul eax, dword ptr [esp + 010h]
add eax, 7
pop ebx
shr eax, 3
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 8]
pop edi
pop esi
add esp, 024h
ret
loc_7d847a:
pop edi
mov eax, ecx
pop esi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
