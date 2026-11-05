.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6c2810:near
extern sub_6c2970:near
extern sub_6c34e0:near
extern unk_858b8c:byte
extern unk_85eed4:byte
extern unk_8d32c8:byte
public sub_6c3b00
public loc_6c3b30
public loc_6c3b40
public loc_6c3ba5
public loc_6c3bae
public loc_6c3c22
public loc_6c3cc9
public loc_6c3d72
public loc_6c3d85
public loc_6c3e2c
public loc_6c3ed5
.text segment byte public use32 'CODE'
sub_6c3b00:
sub esp, 0A0h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 07Ch]
push edi
mov dword ptr [esp + 010h], eax
lea ebp, [esi + 058h]
lea edi, [esp + 044h]
mov dword ptr [esp + 02Ch], 3
jmp short loc_6c3b30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_6c3b30
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c3b30:
fld dword ptr [esi + 080h]
mov ebx, 3
fst dword ptr [esp + 030h]
nop
loc_6c3b40:
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 038h]
xor eax, eax
lea edx, [esp + 040h]
mov dword ptr [edi + 8], eax
mov dword ptr [edi + 4], eax
mov dword ptr [edi], eax
mov dword ptr [esp + 03Ch], eax
push edx
lea eax, [esp + 038h]
push eax
mov dword ptr [esp + 03Ch], ecx
push ebp
mov ecx, esi
call near ptr sub_6c2810
mov eax, dword ptr [esp + 040h]
test eax, eax
mov dword ptr ds:[unk_8d32c8], 03F800000h
je short loc_6c3ba5
push eax
lea ecx, [esp + 038h]
push ecx
mov ecx, esi
call near ptr sub_6c2970
fstp st(0)
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
mov edx, edi
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
jmp short loc_6c3bae
loc_6c3ba5:
mov ecx, dword ptr [esi + 084h]
mov dword ptr [edi + 8], ecx
loc_6c3bae:
fld dword ptr [esp + 030h]
add edi, 0Ch
dec ebx
fadd dword ptr [esi + 0A0h]
fst dword ptr [esp + 030h]
jne near ptr loc_6c3b40
mov eax, dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 010h]
dec eax
fadd dword ptr [esi + 09Ch]
mov dword ptr [esp + 02Ch], eax
fstp dword ptr [esp + 010h]
jne near ptr loc_6c3b30
fld dword ptr [esi + 078h]
mov ebx, dword ptr [esp + 0B4h]
fsub dword ptr [esi + 084h]
lea edi, [esp + 070h]
fld dword ptr ds:[unk_85eed4]
mov ebp, 2
fmul st(0), st(1)
fdivr dword ptr [esi + 0BCh]
fstp dword ptr [esi + 0BCh]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esi + 084h]
fstp dword ptr [esp + 010h]
loc_6c3c22:
fld dword ptr [edi - 024h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_6c3cc9
fld dword ptr [edi - 024h]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp near ptr loc_6c3cc9
fld dword ptr [edi]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6c3cc9
fld dword ptr [edi]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp short loc_6c3cc9
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 030h], 0
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx], eax
mov dword ptr [esp + 034h], 0BF800000h
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
sub esp, 0Ch
mov dword ptr [esp + 044h], 0
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
lea ecx, [edi - 8]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
sub esp, 0Ch
lea edx, [edi - 02Ch]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
push ebx
mov ecx, esi
mov dword ptr [eax + 8], edx
call near ptr sub_6c34e0
loc_6c3cc9:
fld dword ptr [edi - 0Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_6c3d72
fld dword ptr [edi - 0Ch]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp near ptr loc_6c3d72
fld dword ptr [edi + 018h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6c3d72
fld dword ptr [edi + 018h]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp short loc_6c3d72
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 024h], 0
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 028h], 03F800000h
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
sub esp, 0Ch
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 8], ecx
lea edx, [edi + 010h]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
sub esp, 0Ch
lea eax, [edi - 014h]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push ebx
mov ecx, esi
call near ptr sub_6c34e0
loc_6c3d72:
add edi, 024h
dec ebp
jne near ptr loc_6c3c22
lea edi, [esp + 058h]
mov ebp, 2
loc_6c3d85:
fld dword ptr [edi - 0Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_6c3e2c
fld dword ptr [edi - 0Ch]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp near ptr loc_6c3e2c
fld dword ptr [edi]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6c3e2c
fld dword ptr [edi]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp short loc_6c3e2c
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 024h], 0BF800000h
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 028h], 0
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
sub esp, 0Ch
mov dword ptr [esp + 038h], 0
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 8], edx
lea eax, [edi - 8]
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
sub esp, 0Ch
lea ecx, [edi - 014h]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
push ebx
mov ecx, esi
call near ptr sub_6c34e0
loc_6c3e2c:
fld dword ptr [edi + 03Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne near ptr loc_6c3ed5
fld dword ptr [edi + 03Ch]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp near ptr loc_6c3ed5
fld dword ptr [edi + 048h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6c3ed5
fld dword ptr [edi + 048h]
fcomp dword ptr [esi + 078h]
fnstsw ax
test ah, 5
jp short loc_6c3ed5
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 030h], 03F800000h
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx], eax
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 4], ecx
sub esp, 0Ch
mov dword ptr [esp + 044h], 0
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
lea ecx, [edi + 040h]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
sub esp, 0Ch
lea edx, [edi + 034h]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
push ebx
mov ecx, esi
mov dword ptr [eax + 8], edx
call near ptr sub_6c34e0
loc_6c3ed5:
add edi, 0Ch
dec ebp
jne near ptr loc_6c3d85
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A0h
ret 4
db 090h,090h,090h,090h
.text ends
end
