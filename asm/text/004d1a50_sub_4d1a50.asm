.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern sub_4cfc50:near
extern sub_4cfd90:near
extern sub_4d06c0:near
extern sub_4d1610:near
extern unk_b4ea0c:byte
public sub_4d1a50
public loc_4d1af6
public loc_4d1b23
public loc_4d1b2d
public loc_4d1b32
public loc_4d1b8d
public loc_4d1b97
public loc_4d1c94
public loc_4d1cd3
public loc_4d1d47
public loc_4d1d9a
.text segment byte public use32 'CODE'
sub_4d1a50:
sub esp, 064h
push ebx
push ebp
push esi
push edi
mov edi, eax
mov eax, dword ptr [esp + 078h]
mov ebp, dword ptr [eax + 010h]
mov eax, dword ptr [edi]
xor bl, bl
test eax, eax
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
je short loc_4d1b2d
mov eax, dword ptr [edi + 4]
lea esi, [edi + 4]
loc_4d1af6:
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_4d1b23
mov eax, dword ptr [eax + 014h]
xor ecx, ecx
mov cx, word ptr [eax + 02Eh]
mov dl, cl
shr dl, 4
test dl, 1
je short loc_4d1b23
shr ecx, 0Ah
test cl, 1
jne short loc_4d1b23
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d1b23:
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne short loc_4d1af6
loc_4d1b2d:
lea esi, [edi + 4]
mov edi, esi
loc_4d1b32:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4d1b8d
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je short loc_4d1b8d
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 6
test al, 1
je short loc_4d1b8d
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 014h]
lea edx, [esp + 028h]
fstp dword ptr [esp]
push edx
call near ptr sub_4cfc50
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 044h]
loc_4d1b8d:
mov eax, dword ptr [edi + 4]
add edi, 4
test eax, eax
jne short loc_4d1b32
loc_4d1b97:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je near ptr loc_4d1c94
fld dword ptr ds:[fOne]
lea eax, [esp + 064h]
fsub dword ptr [esp + 010h]
lea edx, [esp + 024h]
fstp dword ptr [esp + 014h]
mov edi, dword ptr [esp + 014h]
push edi
push eax
push edx
call near ptr sub_4d06c0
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
je near ptr loc_4d1c94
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
je short loc_4d1c94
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
je short loc_4d1c94
push edi
lea eax, [esp + 028h]
push eax
call near ptr sub_4cfd90
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
loc_4d1c94:
add dword ptr [esi], 018h
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne near ptr loc_4d1b97
mov ecx, dword ptr [esp + 078h]
test byte ptr [ecx], 2
jne short loc_4d1cd3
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
loc_4d1cd3:
mov edx, dword ptr [esp + 078h]
test byte ptr [edx], 4
jne near ptr loc_4d1d9a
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
je short loc_4d1d47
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
loc_4d1d47:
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
loc_4d1d9a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
