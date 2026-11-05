.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZNK11CQuaternion3GetEP11RwMatrixTag:near
extern fOne:byte
extern sub_4cfc50:near
extern sub_4cfd90:near
extern sub_4d06c0:near
extern sub_4d1610:near
extern unk_b4ea0c:byte
public sub_4d2100
public loc_4d2198
public loc_4d21b6
public loc_4d21c0
public loc_4d21d0
public loc_4d2239
public loc_4d2243
public loc_4d2250
public loc_4d2323
public loc_4d2361
public loc_4d2363
public loc_4d2376
public loc_4d23c8
public loc_4d2411
public loc_4d2440
.text segment byte public use32 'CODE'
sub_4d2100:
sub esp, 068h
push ebx
push ebp
push esi
mov esi, eax
mov eax, dword ptr [esp + 078h]
mov ebp, dword ptr [eax + 010h]
mov eax, dword ptr [esi]
xor ebx, ebx
add ebp, 010h
cmp eax, ebx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
mov byte ptr [esp + 0Fh], bl
je short loc_4d21c0
mov eax, dword ptr [esi + 4]
cmp eax, ebx
lea ecx, [esi + 4]
je short loc_4d21c0
loc_4d2198:
cmp dword ptr [eax + 010h], ebx
je short loc_4d21b6
mov eax, dword ptr [eax + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 4
test dl, 1
je short loc_4d21b6
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d21b6:
mov eax, dword ptr [ecx + 4]
add ecx, 4
cmp eax, ebx
jne short loc_4d2198
loc_4d21c0:
add esi, 4
push edi
mov edi, esi
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_4d2243
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4d21d0:
mov eax, dword ptr [ecx + 010h]
cmp eax, ebx
je short loc_4d2239
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je short loc_4d2239
mov edx, dword ptr [ecx + 014h]
xor eax, eax
mov ax, word ptr [edx + 02Eh]
mov edx, eax
shr edx, 0Dh
test dl, 1
jne short loc_4d2239
shr al, 6
test al, 1
je short loc_4d2239
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 018h]
lea eax, [esp + 02Ch]
fstp dword ptr [esp]
push eax
call near ptr sub_4cfc50
fld dword ptr [esp + 044h]
mov ecx, dword ptr [edi]
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 7
fstp dword ptr [esp + 044h]
test al, 1
je short loc_4d2239
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 040h]
loc_4d2239:
mov ecx, dword ptr [edi + 4]
add edi, 4
cmp ecx, ebx
jne short loc_4d21d0
loc_4d2243:
cmp dword ptr [esi], ebx
je near ptr loc_4d2376
jmp short loc_4d2250
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d2250:
mov ecx, dword ptr [esi]
cmp dword ptr [ecx + 010h], ebx
je near ptr loc_4d2363
fld dword ptr ds:[fOne]
lea edx, [esp + 068h]
fsub dword ptr [esp + 014h]
lea eax, [esp + 028h]
fstp dword ptr [esp + 018h]
mov edi, dword ptr [esp + 018h]
push edi
push edx
push eax
call near ptr sub_4d06c0
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 058h]
mov ecx, dword ptr [esi]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 05Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 064h]
fstp dword ptr [esp + 064h]
mov edx, dword ptr [ecx + 010h]
mov dl, byte ptr [edx + 4]
shr dl, 1
test dl, 1
je near ptr loc_4d2363
mov edx, dword ptr [ecx + 014h]
movzx edx, word ptr [edx + 02Eh]
mov ebx, edx
shr ebx, 0Dh
test bl, 1
jne near ptr loc_4d2361
fld dword ptr [esp + 01Ch]
mov bl, dl
fadd dword ptr [esp + 028h]
shr bl, 6
test bl, 1
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
je short loc_4d2361
fld dword ptr [esp + 038h]
shr dl, 7
test dl, 1
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
je short loc_4d2323
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
loc_4d2323:
or byte ptr [esp + 013h], al
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_4d2363
push edi
lea eax, [esp + 02Ch]
push eax
call near ptr sub_4cfd90
fld dword ptr [esp + 050h]
mov ecx, dword ptr [esi]
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 7
fstp dword ptr [esp + 050h]
test al, 1
je short loc_4d2363
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 04Ch]
jmp short loc_4d2363
loc_4d2361:
xor ebx, ebx
loc_4d2363:
add ecx, 018h
mov dword ptr [esi], ecx
mov eax, dword ptr [esi + 4]
add esi, 4
cmp eax, ebx
jne near ptr loc_4d2250
loc_4d2376:
mov ecx, dword ptr [esp + 07Ch]
test byte ptr [ecx], 2
pop edi
jne short loc_4d23c8
mov ecx, dword ptr [ebp + 0Ch]
or ecx, 020003h
mov eax, 03F800000h
mov dword ptr [ebp + 0Ch], ecx
lea ecx, [esp + 054h]
mov dword ptr [ebp + 028h], eax
mov dword ptr [ebp + 014h], eax
mov dword ptr [ebp], eax
mov dword ptr [ebp + 010h], ebx
mov dword ptr [ebp + 8], ebx
mov dword ptr [ebp + 4], ebx
mov dword ptr [ebp + 024h], ebx
mov dword ptr [ebp + 020h], ebx
mov dword ptr [ebp + 018h], ebx
mov dword ptr [ebp + 038h], ebx
mov dword ptr [ebp + 034h], ebx
mov dword ptr [ebp + 030h], ebx
call near ptr sub_4d1610
push ebp
lea ecx, [esp + 058h]
call near ptr _ZNK11CQuaternion3GetEP11RwMatrixTag
loc_4d23c8:
mov edx, dword ptr [esp + 078h]
test byte ptr [edx], 4
jne short loc_4d2440
fld dword ptr [esp + 030h]
mov eax, dword ptr ds:[unk_b4ea0c]
fsub dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 0Ch]
fstp dword ptr [ecx]
mov cl, byte ptr [esp + 0Fh]
db 03Ah,0CBh ; cmp cl, bl
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 040h]
mov edx, dword ptr [eax + 0Ch]
fstp dword ptr [edx + 4]
je short loc_4d2411
mov ecx, dword ptr [eax + 0Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
mov eax, dword ptr [eax + 0Ch]
fld dword ptr [esp + 04Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
loc_4d2411:
fld dword ptr [esp + 018h]
lea eax, [ebp + 030h]
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
fsub dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
loc_4d2440:
push ebp
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 068h
ret
.text ends
end
