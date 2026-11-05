.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _MD5Transform
public loc_401fb6
.text segment byte public use32 'CODE'
_MD5Transform:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
push edi
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 8]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 8]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx]
sub eax, 028955B88h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 7
mov ecx, dword ptr [ebp - 4]
shr ecx, 019h
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 4]
sub eax, 0173848AAh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ch
mov ecx, dword ptr [ebp - 010h]
shr ecx, 014h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 8]
add eax, 0242070DBh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 011h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 0Fh
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 0Ch]
sub eax, 03E423112h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ah
mov ecx, dword ptr [ebp - 8]
shl ecx, 016h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 8]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 010h]
sub eax, 0A83F051h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 7
mov ecx, dword ptr [ebp - 4]
shr ecx, 019h
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 014h]
add eax, 04787C62Ah
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ch
mov ecx, dword ptr [ebp - 010h]
shr ecx, 014h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 018h]
sub eax, 057CFB9EDh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 011h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 0Fh
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 01Ch]
sub eax, 02B96AFFh
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ah
mov ecx, dword ptr [ebp - 8]
shl ecx, 016h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 8]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 020h]
add eax, 0698098D8h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 7
mov ecx, dword ptr [ebp - 4]
shr ecx, 019h
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 024h]
sub eax, 074BB0851h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ch
mov ecx, dword ptr [ebp - 010h]
shr ecx, 014h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 028h]
sub eax, 0A44Fh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 011h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 0Fh
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 02Ch]
sub eax, 076A32842h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ah
mov ecx, dword ptr [ebp - 8]
shl ecx, 016h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 8]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 030h]
add eax, 06B901122h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 7
mov ecx, dword ptr [ebp - 4]
shr ecx, 019h
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 034h]
sub eax, 02678E6Dh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ch
mov ecx, dword ptr [ebp - 010h]
shr ecx, 014h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 038h]
sub eax, 05986BC72h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 011h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 0Fh
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 03Ch]
add eax, 049B40821h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ah
mov ecx, dword ptr [ebp - 8]
shl ecx, 016h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 4]
sub eax, 09E1DA9Eh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Bh
mov ecx, dword ptr [ebp - 4]
shl ecx, 5
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 018h]
sub eax, 03FBF4CC0h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 9
mov ecx, dword ptr [ebp - 010h]
shr ecx, 017h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 02Ch]
add eax, 0265E5A51h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Eh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 012h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx]
sub eax, 016493856h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ch
mov ecx, dword ptr [ebp - 8]
shl ecx, 014h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 014h]
sub eax, 029D0EFA3h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Bh
mov ecx, dword ptr [ebp - 4]
shl ecx, 5
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 028h]
add eax, 02441453h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 9
mov ecx, dword ptr [ebp - 010h]
shr ecx, 017h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 03Ch]
sub eax, 0275E197Fh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Eh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 012h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 010h]
sub eax, 0182C0438h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ch
mov ecx, dword ptr [ebp - 8]
shl ecx, 014h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 024h]
add eax, 021E1CDE6h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Bh
mov ecx, dword ptr [ebp - 4]
shl ecx, 5
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 038h]
sub eax, 03CC8F82Ah
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 9
mov ecx, dword ptr [ebp - 010h]
shr ecx, 017h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 0Ch]
sub eax, 0B2AF279h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Eh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 012h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 020h]
add eax, 0455A14EDh
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ch
mov ecx, dword ptr [ebp - 8]
shl ecx, 014h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
and eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 034h]
sub eax, 0561C16FBh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Bh
mov ecx, dword ptr [ebp - 4]
shl ecx, 5
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
and eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 8]
sub eax, 03105C08h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 9
mov ecx, dword ptr [ebp - 010h]
shr ecx, 017h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
and eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
and ecx, dword ptr [ebp - 010h]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 01Ch]
add eax, 0676F02D9h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Eh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 012h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
and eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
and ecx, dword ptr [ebp - 4]
or eax, ecx
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 030h]
sub eax, 072D5B376h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Ch
mov ecx, dword ptr [ebp - 8]
shl ecx, 014h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 014h]
sub eax, 05C6BEh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Ch
mov ecx, dword ptr [ebp - 4]
shl ecx, 4
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 020h]
sub eax, 0788E097Fh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Bh
mov ecx, dword ptr [ebp - 010h]
shr ecx, 015h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 02Ch]
add eax, 06D9D6122h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 010h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 010h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 038h]
sub eax, 021AC7F4h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 9
mov ecx, dword ptr [ebp - 8]
shl ecx, 017h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 4]
sub eax, 05B4115BCh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Ch
mov ecx, dword ptr [ebp - 4]
shl ecx, 4
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 010h]
add eax, 04BDECFA9h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Bh
mov ecx, dword ptr [ebp - 010h]
shr ecx, 015h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 01Ch]
sub eax, 0944B4A0h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 010h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 010h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 028h]
sub eax, 041404390h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 9
mov ecx, dword ptr [ebp - 8]
shl ecx, 017h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 034h]
add eax, 0289B7EC6h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Ch
mov ecx, dword ptr [ebp - 4]
shl ecx, 4
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx]
sub eax, 0155ED806h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Bh
mov ecx, dword ptr [ebp - 010h]
shr ecx, 015h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 0Ch]
sub eax, 02B10CF7Bh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 010h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 010h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 018h]
add eax, 04881D05h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 9
mov ecx, dword ptr [ebp - 8]
shl ecx, 017h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 024h]
sub eax, 0262B2FC7h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shr eax, 01Ch
mov ecx, dword ptr [ebp - 4]
shl ecx, 4
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 030h]
sub eax, 01924661Bh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Bh
mov ecx, dword ptr [ebp - 010h]
shr ecx, 015h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 03Ch]
add eax, 01FA27CF8h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 010h
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 010h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 8]
sub eax, 03B53A99Bh
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 9
mov ecx, dword ptr [ebp - 8]
shl ecx, 017h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
or eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx]
sub eax, 0BD6DDBCh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 6
mov ecx, dword ptr [ebp - 4]
shr ecx, 01Ah
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
or eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 01Ch]
add eax, 0432AFF97h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ah
mov ecx, dword ptr [ebp - 010h]
shr ecx, 016h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
or eax, dword ptr [ebp - 010h]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 038h]
sub eax, 0546BDC59h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Fh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 011h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
or eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 014h]
sub eax, 036C5FC7h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Bh
mov ecx, dword ptr [ebp - 8]
shl ecx, 015h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
or eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 030h]
add eax, 0655B59C3h
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 6
mov ecx, dword ptr [ebp - 4]
shr ecx, 01Ah
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
or eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 0Ch]
sub eax, 070F3336Eh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ah
mov ecx, dword ptr [ebp - 010h]
shr ecx, 016h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
or eax, dword ptr [ebp - 010h]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 028h]
sub eax, 0100B83h
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Fh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 011h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
or eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 4]
sub eax, 07A7BA22Fh
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Bh
mov ecx, dword ptr [ebp - 8]
shl ecx, 015h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
or eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 020h]
add eax, 06FA87E4Fh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 6
mov ecx, dword ptr [ebp - 4]
shr ecx, 01Ah
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
or eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 03Ch]
sub eax, 01D31920h
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ah
mov ecx, dword ptr [ebp - 010h]
shr ecx, 016h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
or eax, dword ptr [ebp - 010h]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 018h]
sub eax, 05CFEBCECh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Fh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 011h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
or eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 034h]
add eax, 04E0811A1h
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Bh
mov ecx, dword ptr [ebp - 8]
shl ecx, 015h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 010h]
not eax
or eax, dword ptr [ebp - 8]
xor eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 010h]
sub eax, 08AC817Eh
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 4]
shl eax, 6
mov ecx, dword ptr [ebp - 4]
shr ecx, 01Ah
or eax, ecx
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 8]
add dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp - 0Ch]
not eax
or eax, dword ptr [ebp - 4]
xor eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 02Ch]
sub eax, 042C50DCBh
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 010h]
shl eax, 0Ah
mov ecx, dword ptr [ebp - 010h]
shr ecx, 016h
or eax, ecx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 8]
not eax
or eax, dword ptr [ebp - 010h]
xor eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 8]
add eax, 02AD7D2BBh
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 0Ch]
shl eax, 0Fh
mov ecx, dword ptr [ebp - 0Ch]
shr ecx, 011h
or eax, ecx
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 4]
not eax
or eax, dword ptr [ebp - 0Ch]
xor eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 0Ch]
add eax, dword ptr [ecx + 024h]
sub eax, 014792C6Fh
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
shr eax, 0Bh
mov ecx, dword ptr [ebp - 8]
shl ecx, 015h
or eax, ecx
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx], eax
mov eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx + 4], eax
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx + 8], eax
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx + 0Ch], eax
jmp short loc_401fb6
loc_401fb6:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
