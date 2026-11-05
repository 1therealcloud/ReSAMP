.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern sub_4cfe60:near
extern sub_4d0000:near
extern sub_4d08d0:near
extern sub_4d1610:near
extern unk_b4ea0c:byte
public sub_4d1db0
public loc_4d1e56
public loc_4d1e76
public loc_4d1e80
public loc_4d1e85
public loc_4d1ee0
public loc_4d1ef0
public loc_4d1fed
public loc_4d202c
public loc_4d20a0
public loc_4d20f3
.text segment byte public use32 'CODE'
sub_4d1db0:
sub esp, 064h
push ebx
push ebp
push esi
mov esi, eax
mov eax, dword ptr [esp + 074h]
mov ebp, dword ptr [eax + 010h]
mov eax, dword ptr [esi]
xor bl, bl
test eax, eax
push edi
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
je short loc_4d1e80
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 4]
loc_4d1e56:
mov edx, dword ptr [eax + 010h]
test edx, edx
je short loc_4d1e76
mov eax, dword ptr [eax + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 4
test dl, 1
je short loc_4d1e76
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d1e76:
mov eax, dword ptr [ecx + 4]
add ecx, 4
test eax, eax
jne short loc_4d1e56
loc_4d1e80:
add esi, 4
mov edi, esi
loc_4d1e85:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4d1ee0
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je short loc_4d1ee0
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 6
test al, 1
je short loc_4d1ee0
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 014h]
lea edx, [esp + 028h]
fstp dword ptr [esp]
push edx
call near ptr sub_4cfe60
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 044h]
loc_4d1ee0:
mov eax, dword ptr [edi + 4]
add edi, 4
test eax, eax
jne short loc_4d1e85
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4d1ef0:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je near ptr loc_4d1fed
fld dword ptr ds:[fOne]
lea eax, [esp + 064h]
fsub dword ptr [esp + 010h]
lea edx, [esp + 024h]
fstp dword ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
push edi
push eax
push edx
call near ptr sub_4d08d0
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 054h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 010h]
mov dl, byte ptr [edx + 4]
fstp dword ptr [esp + 054h]
shr dl, 1
test dl, 1
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 05Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 060h]
je near ptr loc_4d1fed
fld dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 014h]
fadd dword ptr [esp + 018h]
mov dl, byte ptr [edx + 02Eh]
shr dl, 6
test dl, 1
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
je short loc_4d1fed
fld dword ptr [esp + 024h]
or bl, al
test al, al
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
je short loc_4d1fed
push edi
lea eax, [esp + 028h]
push eax
call near ptr sub_4d0000
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
loc_4d1fed:
add dword ptr [esi], 018h
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne near ptr loc_4d1ef0
mov ecx, dword ptr [esp + 078h]
test byte ptr [ecx], 2
jne short loc_4d202c
lea ecx, [esp + 054h]
call near ptr sub_4d1610
mov edx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [ebp], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp + 0Ch], edx
loc_4d202c:
mov edx, dword ptr [esp + 078h]
test byte ptr [edx], 4
jne near ptr loc_4d20f3
test bl, bl
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 03Ch]
mov ecx, dword ptr ds:[unk_b4ea0c]
mov esi, dword ptr [ecx + 0Ch]
lea eax, [ebp + 010h]
fstp dword ptr [esp + 054h]
mov edi, dword ptr [esp + 054h]
fld dword ptr [esp + 034h]
mov dword ptr [esi], edi
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 038h]
mov edi, dword ptr [esp + 058h]
fsub dword ptr [esp + 044h]
mov dword ptr [esi + 4], edi
fstp dword ptr [esp + 05Ch]
mov edi, dword ptr [esp + 05Ch]
mov dword ptr [esi + 8], edi
je short loc_4d20a0
mov ecx, dword ptr [ecx + 0Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esp + 04Ch]
fadd dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 050h]
fadd dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
loc_4d20a0:
fld dword ptr [esp + 018h]
mov ecx, eax
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
mov esi, dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov dword ptr [ecx], esi
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
mov dword ptr [ecx + 4], esi
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
mov esi, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], esi
fld dword ptr [edx + 4]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [edx + 8]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [edx + 0Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_4d20f3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 064h
ret
db 090h,090h,090h,090h,090h
.text ends
end
