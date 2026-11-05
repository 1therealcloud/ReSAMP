.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_4cfc50:near
extern sub_4cfd90:near
extern sub_4d06c0:near
extern sub_4d1610:near
extern unk_858c9c:byte
extern unk_858ca0:byte
extern unk_858f0c:byte
extern unk_858fa0:byte
extern unk_b4ea0c:byte
public sub_4d1680
public loc_4d1710
public loc_4d173d
public loc_4d1747
public loc_4d1750
public loc_4d17b9
public loc_4d17c4
public loc_4d1856
public loc_4d1882
public loc_4d18fa
public loc_4d193b
public loc_4d197d
public loc_4d19c6
public loc_4d1a2b
public loc_4d1a2e
public loc_4d1a34
public loc_4d1a44
.text segment byte public use32 'CODE'
sub_4d1680:
sub esp, 068h
push ebp
push esi
push edi
mov edi, eax
mov eax, dword ptr [esp + 078h]
mov ebp, dword ptr [eax + 010h]
cmp dword ptr [edi], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 060h], 0
mov byte ptr [esp + 0Fh], 0
mov dword ptr [esp + 010h], 0
je short loc_4d1747
mov eax, dword ptr [edi + 4]
lea esi, [edi + 4]
nop
loc_4d1710:
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_4d173d
mov eax, dword ptr [eax + 014h]
xor ecx, ecx
mov cx, word ptr [eax + 02Eh]
mov dl, cl
shr dl, 4
test dl, 1
je short loc_4d173d
shr ecx, 0Ah
test cl, 1
jne short loc_4d173d
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d173d:
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne short loc_4d1710
loc_4d1747:
lea esi, [edi + 4]
mov edi, esi
mov ecx, dword ptr [edi]
mov edi, edi
loc_4d1750:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_4d17b9
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je short loc_4d17b9
mov edx, dword ptr [ecx + 014h]
xor eax, eax
mov ax, word ptr [edx + 02Eh]
mov edx, eax
shr edx, 0Dh
test dl, 1
jne short loc_4d17b9
shr al, 6
test al, 1
je short loc_4d17b9
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 014h]
lea eax, [esp + 028h]
fstp dword ptr [esp]
push eax
call near ptr sub_4cfc50
fld dword ptr [esp + 040h]
mov ecx, dword ptr [edi]
fadd dword ptr [esp + 028h]
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx + 02Eh]
shr al, 7
fstp dword ptr [esp + 040h]
test al, 1
je short loc_4d17b9
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 03Ch]
loc_4d17b9:
mov ecx, dword ptr [edi + 4]
add edi, 4
test ecx, ecx
jne short loc_4d1750
push ebx
loc_4d17c4:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 010h]
test eax, eax
je near ptr loc_4d193b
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
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 064h]
mov dl, al
fld dword ptr [esp + 070h]
fmul dword ptr [esp + 060h]
faddp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 05Ch]
faddp st(1), st(0)
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 058h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4d1856
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 068h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 06Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 070h]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fsub dword ptr [esp + 074h]
jmp short loc_4d1882
loc_4d1856:
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 058h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 05Ch]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 064h]
loc_4d1882:
mov ecx, dword ptr [esi]
fstp dword ptr [esp + 064h]
mov eax, dword ptr [ecx + 010h]
mov al, byte ptr [eax + 4]
shr al, 1
test al, 1
je near ptr loc_4d193b
mov eax, dword ptr [ecx + 014h]
movzx eax, word ptr [eax + 02Eh]
mov ebx, eax
shr ebx, 0Dh
test bl, 1
jne near ptr loc_4d193b
fld dword ptr [esp + 01Ch]
mov bl, al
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
je short loc_4d193b
fld dword ptr [esp + 038h]
shr al, 7
test al, 1
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
je short loc_4d18fa
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
loc_4d18fa:
mov bl, byte ptr [esp + 013h]
or bl, dl
test dl, dl
mov byte ptr [esp + 013h], bl
je short loc_4d193b
push edi
lea edx, [esp + 02Ch]
push edx
call near ptr sub_4cfd90
fld dword ptr [esp + 050h]
mov ecx, dword ptr [esi]
fadd dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 7
fstp dword ptr [esp + 050h]
test dl, 1
je short loc_4d193b
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 04Ch]
loc_4d193b:
add ecx, 018h
mov dword ptr [esi], ecx
mov eax, dword ptr [esi + 4]
add esi, 4
test eax, eax
jne near ptr loc_4d17c4
mov esi, dword ptr [esp + 07Ch]
test byte ptr [esi], 2
pop ebx
jne short loc_4d197d
lea ecx, [esp + 054h]
call near ptr sub_4d1610
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ebp], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [ebp + 4], ecx
mov dword ptr [ebp + 8], edx
mov dword ptr [ebp + 0Ch], eax
loc_4d197d:
test byte ptr [esi], 4
jne near ptr loc_4d1a44
fld dword ptr [esp + 030h]
mov eax, dword ptr ds:[unk_b4ea0c]
fsub dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 0Ch]
fstp dword ptr [ecx]
mov cl, byte ptr [esp + 0Fh]
test cl, cl
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 040h]
mov edx, dword ptr [eax + 0Ch]
fstp dword ptr [edx + 4]
je short loc_4d19c6
mov ecx, dword ptr [eax + 0Ch]
fld dword ptr [esp + 048h]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
mov eax, dword ptr [eax + 0Ch]
fld dword ptr [esp + 04Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
loc_4d19c6:
fld dword ptr [esp + 018h]
lea ecx, [ebp + 010h]
fsub dword ptr [esp + 030h]
mov eax, ecx
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], edx
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[unk_858c9c]
fnstsw ax
test ah, 5
jnp short loc_4d1a34
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[unk_858f0c]
fnstsw ax
test ah, 5
jp short loc_4d1a2b
fld dword ptr [ebp + 018h]
fmul dword ptr ds:[unk_858fa0]
fadd dword ptr ds:[unk_858ca0]
fmul dword ptr [esi + 0Ch]
jmp short loc_4d1a2e
loc_4d1a2b:
fld dword ptr [esi + 0Ch]
loc_4d1a2e:
fadd dword ptr [ebp + 018h]
fstp dword ptr [ebp + 018h]
loc_4d1a34:
fld dword ptr [esi + 4]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esi + 8]
fadd dword ptr [ebp + 014h]
fstp dword ptr [ebp + 014h]
loc_4d1a44:
pop edi
pop esi
pop ebp
add esp, 068h
ret
db 090h,090h,090h,090h,090h
.text ends
end
