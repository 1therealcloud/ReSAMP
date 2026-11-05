.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZNK11CQuaternion3GetEP11RwMatrixTag:near
extern fOne:byte
extern sub_4cfe60:near
extern sub_4d0000:near
extern sub_4d08d0:near
extern sub_4d1610:near
extern unk_b4ea0c:byte
public sub_4d27f0
public loc_4d28a0
public loc_4d28be
public loc_4d28c8
public loc_4d28d0
public loc_4d292c
public loc_4d2940
public loc_4d2a46
public loc_4d2aab
public loc_4d2b20
public loc_4d2b76
.text segment byte public use32 'CODE'
sub_4d27f0:
sub esp, 074h
push ebx
push esi
mov esi, eax
mov eax, dword ptr [esp + 080h]
push edi
mov edi, dword ptr [eax + 010h]
mov eax, dword ptr [esi]
xor ebx, ebx
add edi, 010h
cmp eax, ebx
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
mov dword ptr [esp + 060h], 0
mov dword ptr [esp + 064h], 0
mov dword ptr [esp + 068h], 0
mov dword ptr [esp + 06Ch], 0
mov byte ptr [esp + 0Fh], bl
je short loc_4d28c8
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 4]
nop
loc_4d28a0:
cmp dword ptr [eax + 010h], ebx
je short loc_4d28be
mov eax, dword ptr [eax + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 4
test dl, 1
je short loc_4d28be
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d28be:
mov eax, dword ptr [ecx + 4]
add ecx, 4
cmp eax, ebx
jne short loc_4d28a0
loc_4d28c8:
add esi, 4
push ebp
mov ebp, esi
mov edi, edi
loc_4d28d0:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ecx + 010h]
cmp eax, ebx
je short loc_4d292c
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je short loc_4d292c
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 6
test al, 1
je short loc_4d292c
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 018h]
lea edx, [esp + 02Ch]
fstp dword ptr [esp]
push edx
call near ptr sub_4cfe60
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
loc_4d292c:
mov eax, dword ptr [ebp + 4]
add ebp, 4
cmp eax, ebx
jne short loc_4d28d0
jmp short loc_4d2940
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4d2940:
mov ecx, dword ptr [esi]
cmp dword ptr [ecx + 010h], ebx
je near ptr loc_4d2a46
fld dword ptr ds:[fOne]
lea eax, [esp + 074h]
fsub dword ptr [esp + 014h]
lea edx, [esp + 028h]
fstp dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 018h]
push ebp
push eax
push edx
call near ptr sub_4d08d0
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 064h]
mov ecx, dword ptr [esi]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 068h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 07Ch]
fadd dword ptr [esp + 06Ch]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 070h]
fstp dword ptr [esp + 070h]
mov edx, dword ptr [ecx + 010h]
mov dl, byte ptr [edx + 4]
shr dl, 1
test dl, 1
je near ptr loc_4d2a46
fld dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 014h]
fadd dword ptr [esp + 01Ch]
mov dl, byte ptr [edx + 02Eh]
shr dl, 6
test dl, 1
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
je short loc_4d2a46
fld dword ptr [esp + 028h]
mov dl, byte ptr [esp + 013h]
fadd dword ptr [esp + 034h]
or dl, al
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esp + 013h], dl
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
je short loc_4d2a46
push ebp
lea eax, [esp + 02Ch]
push eax
call near ptr sub_4d0000
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 054h]
fstp dword ptr [esp + 054h]
loc_4d2a46:
add dword ptr [esi], 018h
mov eax, dword ptr [esi + 4]
add esi, 4
cmp eax, ebx
jne near ptr loc_4d2940
mov ecx, dword ptr [esp + 088h]
test byte ptr [ecx], 2
pop ebp
jne short loc_4d2aab
mov ecx, dword ptr [edi + 0Ch]
or ecx, 020003h
mov eax, 03F800000h
mov dword ptr [edi + 0Ch], ecx
lea ecx, [esp + 060h]
mov dword ptr [edi + 028h], eax
mov dword ptr [edi + 014h], eax
mov dword ptr [edi], eax
mov dword ptr [edi + 010h], ebx
mov dword ptr [edi + 8], ebx
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 024h], ebx
mov dword ptr [edi + 020h], ebx
mov dword ptr [edi + 018h], ebx
mov dword ptr [edi + 038h], ebx
mov dword ptr [edi + 034h], ebx
mov dword ptr [edi + 030h], ebx
call near ptr sub_4d1610
push edi
lea ecx, [esp + 064h]
call near ptr _ZNK11CQuaternion3GetEP11RwMatrixTag
loc_4d2aab:
mov ecx, dword ptr [esp + 084h]
test byte ptr [ecx], 4
jne near ptr loc_4d2b76
fld dword ptr [esp + 030h]
mov eax, dword ptr ds:[unk_b4ea0c]
fsub dword ptr [esp + 03Ch]
mov edx, dword ptr [eax + 0Ch]
fstp dword ptr [esp + 054h]
mov esi, dword ptr [esp + 054h]
fld dword ptr [esp + 034h]
mov dword ptr [edx], esi
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 038h]
mov esi, dword ptr [esp + 058h]
fsub dword ptr [esp + 044h]
mov dword ptr [edx + 4], esi
fstp dword ptr [esp + 05Ch]
mov esi, dword ptr [esp + 05Ch]
mov dword ptr [edx + 8], esi
cmp byte ptr [esp + 0Fh], bl
je short loc_4d2b20
mov eax, dword ptr [eax + 0Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [esp + 04Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 050h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_4d2b20:
fld dword ptr [esp + 018h]
lea eax, [edi + 030h]
fsub dword ptr [esp + 030h]
mov edx, eax
fstp dword ptr [esp + 018h]
mov esi, dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov dword ptr [edx], esi
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
mov dword ptr [edx + 4], esi
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 020h]
mov esi, dword ptr [esp + 020h]
mov dword ptr [edx + 8], esi
fld dword ptr [ecx + 4]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 8]
fadd dword ptr [edi + 034h]
fstp dword ptr [edi + 034h]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [edi + 038h]
fstp dword ptr [edi + 038h]
loc_4d2b76:
push edi
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
pop edi
pop esi
pop ebx
add esp, 074h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
