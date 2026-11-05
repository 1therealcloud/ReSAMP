.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7814ca:near
extern unk_858b3c:byte
extern unk_858b44:byte
extern unk_858c84:byte
extern unk_859040:byte
extern unk_87ae18:byte
public sub_781567
public loc_78175e
public loc_7817e4
public loc_781837
public loc_781855
public loc_78188e
.text segment byte public use32 'CODE'
sub_781567:
push ebp
lea ebp, [esp - 058h]
sub esp, 01C8h
push ebx
fld dword ptr ds:[unk_859040]
push esi
mov esi, dword ptr [ebp + 070h]
mov ebx, dword ptr [ebp + 074h]
push edi
lea edi, [ebp - 020h]
movsd
movsd
movsd
mov esi, ebx
lea edi, [ebp + 028h]
movsd
movsd
movsd
mov esi, dword ptr [ebp + 078h]
lea edi, [ebp + 04Ch]
movsd
movsd
lea eax, [ebp - 014h]
push eax
push ecx
movsd
fstp dword ptr [esp]
mov esi, dword ptr [ebp + 060h]
push esi
lea eax, [ebp - 020h]
push eax
lea eax, [ebp + 028h]
push eax
call near ptr sub_7814ca
lea eax, [ebp - 8]
fld dword ptr ds:[unk_859040]
push eax
push ecx
lea eax, [ebp - 020h]
fstp dword ptr [esp]
push esi
push eax
lea eax, [ebp + 04Ch]
push eax
call near ptr sub_7814ca
fld dword ptr ds:[unk_859040]
lea eax, [ebp + 4]
push eax
push ecx
fstp dword ptr [esp]
lea edi, [esi + 0Ch]
push edi
lea eax, [ebp + 028h]
push eax
lea eax, [ebp - 020h]
push eax
call near ptr sub_7814ca
fld dword ptr ds:[unk_859040]
lea eax, [ebp + 01Ch]
push eax
push ecx
fstp dword ptr [esp]
add esi, 018h
push esi
lea eax, [ebp + 04Ch]
push eax
lea eax, [ebp - 020h]
push eax
call near ptr sub_7814ca
fld dword ptr ds:[unk_859040]
lea eax, [ebp + 034h]
push eax
push ecx
fstp dword ptr [esp]
push edi
lea eax, [ebp + 028h]
push eax
lea eax, [ebp + 04Ch]
push eax
call near ptr sub_7814ca
fld dword ptr ds:[unk_859040]
lea eax, [ebp + 040h]
push eax
push ecx
fstp dword ptr [esp]
push esi
lea eax, [ebp + 04Ch]
push eax
lea eax, [ebp + 028h]
push eax
call near ptr sub_7814ca
lea esi, [ebp - 014h]
lea edi, [ebp + 010h]
movsd
movsd
movsd
fld dword ptr [ebp - 014h]
fadd dword ptr [ebp - 8]
fld dword ptr [ebp - 4]
fadd dword ptr [ebp + 014h]
fld dword ptr [ebp]
fadd dword ptr [ebp + 018h]
fstp dword ptr [ebp + 018h]
fld dword ptr [ebp + 4]
fadd st(0), st(2)
fstp dword ptr [ebp + 010h]
fld dword ptr [ebp + 8]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ebp + 0Ch]
fadd dword ptr [ebp + 018h]
fld dword ptr [ebp + 01Ch]
fadd dword ptr [ebp + 010h]
fstp dword ptr [ebp + 010h]
fld dword ptr [ebp + 020h]
fadd st(0), st(2)
fstp dword ptr [ebp + 014h]
fld dword ptr [ebp + 024h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ebp + 034h]
fadd dword ptr [ebp + 010h]
fld dword ptr [ebp + 038h]
fadd dword ptr [ebp + 014h]
fstp dword ptr [ebp + 014h]
fld dword ptr [ebp + 03Ch]
fadd st(0), st(2)
fstp dword ptr [ebp + 018h]
fld dword ptr [ebp + 040h]
fadd st(0), st(1)
fstp dword ptr [ebp + 010h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 044h]
fadd dword ptr [ebp + 014h]
fstp dword ptr [ebp + 014h]
fld dword ptr [ebp + 048h]
fadd dword ptr [ebp + 018h]
fld dword ptr ds:[unk_858c84]
fld dword ptr [ebp + 010h]
fmul st(0), st(1)
fstp dword ptr [ebp + 010h]
fld dword ptr [ebp + 014h]
fmul st(0), st(1)
fstp dword ptr [ebp + 014h]
fld st(1)
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ebp + 028h]
fadd dword ptr [ebp - 020h]
fld dword ptr [ebp + 02Ch]
fadd dword ptr [ebp - 01Ch]
fld dword ptr [ebp + 030h]
fadd dword ptr [ebp - 018h]
fstp dword ptr [ebp - 024h]
fld dword ptr [ebp + 04Ch]
fadd st(0), st(2)
fstp dword ptr [ebp - 038h]
fld dword ptr [ebp + 050h]
fadd st(0), st(1)
fstp dword ptr [ebp - 034h]
xor eax, eax
cmp dword ptr [ebp + 068h], eax
fstp st(0)
fstp st(0)
mov dword ptr [ebp + 060h], eax
fld dword ptr [ebp + 054h]
fadd dword ptr [ebp - 024h]
fld dword ptr [ebp - 038h]
fmul dword ptr ds:[unk_87ae18]
fld dword ptr [ebp - 034h]
fmul dword ptr ds:[unk_87ae18]
fld st(2)
fmul dword ptr ds:[unk_87ae18]
fstp dword ptr [ebp - 024h]
fld dword ptr [ebp + 010h]
fsub st(0), st(2)
fstp dword ptr [ebp + 010h]
fld dword ptr [ebp + 014h]
fsub st(0), st(1)
fstp dword ptr [ebp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
fsub dword ptr [ebp - 024h]
fstp dword ptr [ebp + 018h]
jbe near ptr loc_78188e
fld dword ptr ds:[unk_858b3c]
loc_78175e:
mov ecx, dword ptr [ebp + 064h]
shl eax, 3
fld dword ptr [eax + ecx*1]
xor edx, edx
fld dword ptr [eax + ecx*1 + 4]
lea eax, [ebp - 01Ch]
fld1
fsub st(0), st(2)
fsub st(0), st(1)
fld st(1)
fmul st(0), st(2)
fld st(0)
fmul st(0), st(3)
fstp dword ptr [ebp - 060h]
fld st(1)
fmul st(0), st(3)
fst dword ptr [ebp + 074h]
fmul st(0), st(3)
fmul st(0), st(5)
fstp dword ptr [ebp - 05Ch]
fmul st(0), st(3)
fmul st(0), st(4)
fstp dword ptr [ebp - 058h]
fld st(0)
fmul st(0), st(1)
fld st(0)
fmul st(0), st(3)
fmul st(0), st(5)
fstp dword ptr [ebp - 054h]
fld dword ptr [ebp + 074h]
fmul st(0), st(4)
fmul dword ptr ds:[unk_858b44]
fstp dword ptr [ebp - 050h]
fld st(2)
fmul st(0), st(4)
fmul st(0), st(4)
fmul st(0), st(5)
fstp dword ptr [ebp - 04Ch]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [ebp - 048h]
fmul st(0), st(3)
fmul st(0), st(4)
fstp dword ptr [ebp - 044h]
fld st(0)
fmul st(0), st(3)
fmul st(0), st(3)
fmul st(0), st(4)
fstp dword ptr [ebp - 040h]
fld st(2)
fmul st(0), st(3)
fmul st(0), st(3)
fstp dword ptr [ebp - 03Ch]
fldz
fldz
fldz
loc_7817e4:
fld dword ptr [eax - 4]
lea ecx, [ebp + edx*4 - 060h]
fmul dword ptr [ecx]
inc edx
faddp st(3), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax]
add eax, 0Ch
cmp edx, 0Ah
faddp st(2), st(0)
fld dword ptr [eax - 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
jb short loc_7817e4
mov edx, dword ptr [ebp + 07Ch]
fstp dword ptr [ebp - 0168h]
cmp edx, 3
fstp dword ptr [ebp - 016Ch]
fstp dword ptr [ebp - 0170h]
jbe short loc_781855
mov esi, dword ptr [ebp + 070h]
mov edi, dword ptr [ebp + 078h]
lea ecx, [ebp - 0170h]
sub esi, ebx
sub edi, ebx
sub ecx, ebx
lea eax, [ebx + 0Ch]
add edx, -3
loc_781837:
fld st(2)
fmul dword ptr [eax + edi*1]
fld st(2)
fmul dword ptr [eax + esi*1]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [eax + ecx*1]
add eax, 4
dec edx
jne short loc_781837
mov edx, dword ptr [ebp + 07Ch]
loc_781855:
mov edi, dword ptr [ebp + 06Ch]
fstp st(0)
mov eax, edx
fstp st(0)
shl eax, 2
fstp st(0)
add dword ptr [ebp + 06Ch], eax
mov ecx, eax
mov eax, dword ptr [ebp + 060h]
mov edx, ecx
shr ecx, 2
lea esi, [ebp - 0170h]
rep movsd
mov ecx, edx
and ecx, 3
inc eax
cmp eax, dword ptr [ebp + 068h]
rep movsb
mov dword ptr [ebp + 060h], eax
jb near ptr loc_78175e
fstp st(0)
loc_78188e:
pop edi
pop esi
pop ebx
add ebp, 058h
leave
ret 020h
.text ends
end
