.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIncorrectDataC:byte
extern aIncorrectHeade:byte
extern aInvalidWindowS:byte
extern aNeedDictionary:byte
extern aUnknownCompr_2:byte
extern sub_7e9430:near
extern sub_7e9570:near
public sub_7e1410
public loc_7e1452
public loc_7e1467
public loc_7e14b0
public loc_7e14d8
public loc_7e14de
public loc_7e1538
public loc_7e1550
public loc_7e157d
public loc_7e1583
public loc_7e15b7
public loc_7e15bd
public loc_7e15f2
public loc_7e162c
public loc_7e1666
public loc_7e16b9
public loc_7e16c6
public loc_7e16cd
public loc_7e16d4
public loc_7e16fe
public loc_7e170c
public loc_7e173b
public loc_7e1749
public loc_7e1774
public loc_7e1782
public loc_7e17bc
public loc_7e17d6
public loc_7e17e0
public loc_7e17e9
public loc_7e17f3
public loc_7e1800
.text segment byte public use32 'CODE'
sub_7e1410:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
db 0Fh,084h,0B6h,03h,00h,00h ; je 0x7e17d6
mov eax, dword ptr [esi + 01Ch]
test eax, eax
db 0Fh,084h,0ABh,03h,00h,00h ; je 0x7e17d6
cmp dword ptr [esi], 0
db 0Fh,084h,0A2h,03h,00h,00h ; je 0x7e17d6
mov edx, dword ptr [esp + 018h]
xor ebx, ebx
cmp edx, 4
mov edi, 0FFFFFFFBh
setne bl
dec ebx
mov ebp, 5
and ebx, 0FFFFFFFBh
mov dword ptr [esp + 018h], ebx
loc_7e1452:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax]
cmp ecx, 0Dh
db 0Fh,087h,076h,03h,00h,00h ; ja 0x7e17d6
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7e1800]
dd offset loc_7e1800
loc_7e1467:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je near ptr loc_7e16cd
dec ecx
xor edx, edx
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esi + 8]
inc ecx
mov edi, ebx
mov dword ptr [esi + 8], ecx
mov ecx, dword ptr [esi]
mov dl, byte ptr [ecx]
mov dword ptr [eax + 4], edx
mov eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi]
mov ecx, dword ptr [eax + 4]
and ecx, 0Fh
inc edx
cmp cl, 8
mov dword ptr [esi], edx
je short loc_7e14b0
mov dword ptr [eax], 0Dh
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], offset aUnknownCompr_2
mov dword ptr [edx + 4], ebp
db 0EBh,0A2h ; jmp 0x7e1452
loc_7e14b0:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 010h]
shr ecx, 4
add ecx, 8
cmp ecx, edx
jbe short loc_7e14d8
mov dword ptr [eax], 0Dh
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], offset aInvalidWindowS
mov dword ptr [edx + 4], ebp
db 0E9h,07Ah,0FFh,0FFh,0FFh ; jmp 0x7e1452
loc_7e14d8:
mov dword ptr [eax], 1
loc_7e14de:
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_7e16cd
dec eax
xor ecx, ecx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 8]
inc eax
mov edi, ebx
mov ebx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi]
xor edx, edx
mov ebp, 01Fh
mov cl, byte ptr [eax]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [ebx + 4]
shl eax, 8
add eax, ecx
div ebp
mov ebp, 5
test edx, edx
je short loc_7e1538
mov dword ptr [ebx], 0Dh
mov eax, dword ptr [esi + 01Ch]
mov ebx, dword ptr [esp + 018h]
mov dword ptr [esi + 018h], offset aIncorrectHeade
mov dword ptr [eax + 4], ebp
db 0E9h,01Ah,0FFh,0FFh,0FFh ; jmp 0x7e1452
loc_7e1538:
test cl, 020h
jne near ptr loc_7e16b9
mov dword ptr [ebx], 7
mov ebx, dword ptr [esp + 018h]
db 0E9h,02h,0FFh,0FFh,0FFh ; jmp 0x7e1452
loc_7e1550:
mov ecx, dword ptr [eax + 014h]
push edi
push esi
push ecx
call near ptr sub_7e9570
mov edi, eax
add esp, 0Ch
cmp edi, -3
jne short loc_7e157d
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [edx], 0Dh
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax + 4], 0
db 0E9h,0D5h,0FEh,0FFh,0FFh ; jmp 0x7e1452
loc_7e157d:
test edi, edi
jne short loc_7e1583
mov edi, ebx
loc_7e1583:
cmp edi, 1
jne near ptr loc_7e16cd
mov eax, dword ptr [esi + 01Ch]
mov edi, ebx
mov edx, dword ptr [eax + 014h]
lea ecx, [eax + 4]
push ecx
push esi
push edx
call near ptr sub_7e9430
mov eax, dword ptr [esi + 01Ch]
add esp, 0Ch
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_7e15b7
mov dword ptr [eax], 0Ch
db 0E9h,09Bh,0FEh,0FFh,0FFh ; jmp 0x7e1452
loc_7e15b7:
mov dword ptr [eax], 8
loc_7e15bd:
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_7e16cd
dec eax
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 8]
inc eax
xor ecx, ecx
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi]
mov edi, ebx
mov cl, byte ptr [eax]
shl ecx, 018h
mov dword ptr [edx + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax], 9
loc_7e15f2:
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_7e16cd
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
dec eax
inc edx
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 01Ch]
xor edx, edx
mov dl, byte ptr [ecx]
mov edi, ebx
mov ecx, dword ptr [eax + 8]
shl edx, 010h
add ecx, edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax], 0Ah
loc_7e162c:
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_7e16cd
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
dec eax
inc edx
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 01Ch]
xor edx, edx
mov dl, byte ptr [ecx]
mov edi, ebx
mov ecx, dword ptr [eax + 8]
shl edx, 8
add ecx, edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax], 0Bh
loc_7e1666:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_7e16cd
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
dec eax
inc edx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 8], edx
xor edx, edx
mov dl, byte ptr [ecx]
mov ecx, dword ptr [eax + 8]
add ecx, edx
mov edi, ebx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
cmp ecx, edx
je near ptr loc_7e17e0
mov dword ptr [eax], 0Dh
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], offset aIncorrectDataC
mov dword ptr [edx + 4], ebp
db 0E9h,099h,0FDh,0FFh,0FFh ; jmp 0x7e1452
loc_7e16b9:
mov eax, dword ptr [esi + 01Ch]
mov ebx, dword ptr [esp + 018h]
mov dword ptr [eax], 2
loc_7e16c6:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_7e16d4
loc_7e16cd:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e16d4:
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
dec eax
inc edx
mov dword ptr [esi + 8], edx
xor edx, edx
mov dword ptr [esi + 4], eax
mov dl, byte ptr [ecx]
mov eax, dword ptr [esi + 01Ch]
mov edi, ebx
shl edx, 018h
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 01Ch]
inc eax
mov dword ptr [esi], eax
mov dword ptr [ecx], 3
loc_7e16fe:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_7e170c
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e170c:
mov edx, dword ptr [esi]
dec eax
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 8]
inc eax
xor ecx, ecx
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi + 01Ch]
mov cl, byte ptr [edx]
mov edi, ebx
mov edx, dword ptr [eax + 8]
shl ecx, 010h
add edx, ecx
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esi]
mov edx, dword ptr [esi + 01Ch]
inc eax
mov dword ptr [esi], eax
mov dword ptr [edx], 4
loc_7e173b:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_7e1749
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e1749:
mov ecx, dword ptr [esi]
dec eax
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 8]
inc eax
xor edx, edx
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esi + 01Ch]
mov dl, byte ptr [ecx]
mov edi, ebx
mov ecx, dword ptr [eax + 8]
shl edx, 8
add ecx, edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax], ebp
loc_7e1774:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_7e1782
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7e1782:
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
dec eax
inc edx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 8], edx
xor edx, edx
mov dl, byte ptr [ecx]
mov ecx, dword ptr [eax + 8]
add ecx, edx
pop edi
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi]
inc eax
mov dword ptr [esi], eax
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax + 8]
mov dword ptr [esi + 030h], ecx
pop esi
mov dword ptr [eax], 6
pop ebp
mov eax, 2
pop ebx
ret
loc_7e17bc:
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [edx], 0Dh
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [esi + 018h], offset aNeedDictionary
mov dword ptr [eax + 4], 0
loc_7e17d6:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
loc_7e17e0:
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [ecx], 0Ch
loc_7e17e9:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_7e17f3:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFDh
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7e1800:
dd offset loc_7e1467
dd offset loc_7e14de
dd offset loc_7e16c6
dd offset loc_7e16fe
dd offset loc_7e173b
dd offset loc_7e1774
dd offset loc_7e17bc
dd offset loc_7e1550
dd offset loc_7e15bd
dd offset loc_7e15f2
dd offset loc_7e162c
dd offset loc_7e1666
dd offset loc_7e17e9
dd offset loc_7e17f3
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
