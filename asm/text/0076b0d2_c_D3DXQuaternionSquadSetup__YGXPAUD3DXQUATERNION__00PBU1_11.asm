.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXQuaternionExp@8:near
extern _D3DXQuaternionInverse@8:near
extern _D3DXQuaternionLn@8:near
extern _D3DXQuaternionMultiply@12:near
extern unk_85c654:byte
public ?c_D3DXQuaternionSquadSetup@@YGXPAUD3DXQUATERNION@@00PBU1@111@Z
public loc_76b1af
public loc_76b257
public loc_76b2ff
.text segment byte public use32 'CODE'
?c_D3DXQuaternionSquadSetup@@YGXPAUD3DXQUATERNION@@00PBU1@111@Z:
push ebp
lea ebp, [esp - 05Ch]
sub esp, 0A0h
push esi
mov esi, dword ptr [ebp + 070h]
push edi
lea edi, [ebp - 024h]
movsd
movsd
movsd
movsd
mov esi, dword ptr [ebp + 074h]
lea edi, [ebp + 0Ch]
movsd
movsd
movsd
movsd
fld dword ptr [ebp + 0Ch]
fadd dword ptr [ebp - 024h]
fld dword ptr [ebp + 010h]
mov esi, dword ptr [ebp + 078h]
fadd dword ptr [ebp - 020h]
lea edi, [ebp + 03Ch]
fld dword ptr [ebp + 014h]
movsd
fadd dword ptr [ebp - 01Ch]
fld dword ptr [ebp + 018h]
fadd dword ptr [ebp - 018h]
fld dword ptr [ebp - 024h]
movsd
fsub dword ptr [ebp + 0Ch]
fld dword ptr [ebp - 020h]
fsub dword ptr [ebp + 010h]
movsd
fstp dword ptr [ebp + 050h]
fld dword ptr [ebp - 01Ch]
fsub dword ptr [ebp + 014h]
movsd
mov esi, dword ptr [ebp + 07Ch]
fstp dword ptr [ebp + 054h]
lea edi, [ebp - 014h]
fld dword ptr [ebp - 018h]
movsd
fsub dword ptr [ebp + 018h]
movsd
fstp dword ptr [ebp + 058h]
fld st(1)
fmul st(0), st(2)
movsd
fld st(3)
fmul st(0), st(4)
movsd
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [ebp + 058h]
fmul dword ptr [ebp + 058h]
fld dword ptr [ebp + 054h]
fmul dword ptr [ebp + 054h]
faddp st(1), st(0)
fld dword ptr [ebp + 050h]
fmul dword ptr [ebp + 050h]
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
fstp st(0)
test ah, 041h
jne short loc_76b1af
fld dword ptr [ebp - 024h]
lea esi, [ebp + 02Ch]
fchs
lea edi, [ebp - 024h]
fstp dword ptr [ebp + 02Ch]
fld dword ptr [ebp - 020h]
fchs
fstp dword ptr [ebp + 030h]
fld dword ptr [ebp - 01Ch]
fchs
fstp dword ptr [ebp + 034h]
fld dword ptr [ebp - 018h]
fchs
fstp dword ptr [ebp + 038h]
movsd
movsd
movsd
movsd
loc_76b1af:
fld dword ptr [ebp + 03Ch]
fadd dword ptr [ebp + 0Ch]
fld dword ptr [ebp + 040h]
fadd dword ptr [ebp + 010h]
fld dword ptr [ebp + 044h]
fadd dword ptr [ebp + 014h]
fld dword ptr [ebp + 048h]
fadd dword ptr [ebp + 018h]
fld dword ptr [ebp + 0Ch]
fsub dword ptr [ebp + 03Ch]
fld dword ptr [ebp + 010h]
fsub dword ptr [ebp + 040h]
fstp dword ptr [ebp + 050h]
fld dword ptr [ebp + 014h]
fsub dword ptr [ebp + 044h]
fstp dword ptr [ebp + 054h]
fld dword ptr [ebp + 018h]
fsub dword ptr [ebp + 048h]
fstp dword ptr [ebp + 058h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [ebp + 058h]
fmul dword ptr [ebp + 058h]
fld dword ptr [ebp + 054h]
fmul dword ptr [ebp + 054h]
faddp st(1), st(0)
fld dword ptr [ebp + 050h]
fmul dword ptr [ebp + 050h]
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_76b257
fld dword ptr [ebp + 03Ch]
lea esi, [ebp + 02Ch]
fchs
lea edi, [ebp + 03Ch]
fstp dword ptr [ebp + 02Ch]
fld dword ptr [ebp + 040h]
fchs
fstp dword ptr [ebp + 030h]
fld dword ptr [ebp + 044h]
fchs
fstp dword ptr [ebp + 034h]
fld dword ptr [ebp + 048h]
fchs
fstp dword ptr [ebp + 038h]
movsd
movsd
movsd
movsd
loc_76b257:
fld dword ptr [ebp - 014h]
fadd dword ptr [ebp + 03Ch]
fld dword ptr [ebp - 010h]
fadd dword ptr [ebp + 040h]
fld dword ptr [ebp - 0Ch]
fadd dword ptr [ebp + 044h]
fld dword ptr [ebp - 8]
fadd dword ptr [ebp + 048h]
fld dword ptr [ebp + 03Ch]
fsub dword ptr [ebp - 014h]
fld dword ptr [ebp + 040h]
fsub dword ptr [ebp - 010h]
fstp dword ptr [ebp + 050h]
fld dword ptr [ebp + 044h]
fsub dword ptr [ebp - 0Ch]
fstp dword ptr [ebp + 054h]
fld dword ptr [ebp + 048h]
fsub dword ptr [ebp - 8]
fstp dword ptr [ebp + 058h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(5)
fmul st(0), st(6)
faddp st(1), st(0)
fld dword ptr [ebp + 058h]
fmul dword ptr [ebp + 058h]
fld dword ptr [ebp + 054h]
fmul dword ptr [ebp + 054h]
faddp st(1), st(0)
fld dword ptr [ebp + 050h]
fmul dword ptr [ebp + 050h]
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_76b2ff
fld dword ptr [ebp - 014h]
lea esi, [ebp + 02Ch]
fchs
lea edi, [ebp - 014h]
fstp dword ptr [ebp + 02Ch]
fld dword ptr [ebp - 010h]
fchs
fstp dword ptr [ebp + 030h]
fld dword ptr [ebp - 0Ch]
fchs
fstp dword ptr [ebp + 034h]
fld dword ptr [ebp - 8]
fchs
fstp dword ptr [ebp + 038h]
movsd
movsd
movsd
movsd
loc_76b2ff:
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp + 02Ch]
push eax
call near ptr _D3DXQuaternionInverse@8
lea eax, [ebp - 024h]
push eax
lea eax, [ebp + 02Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
lea esi, [ebp + 01Ch]
lea edi, [ebp - 4]
movsd
movsd
lea eax, [ebp - 4]
movsd
push eax
lea eax, [ebp - 034h]
push eax
movsd
call near ptr _D3DXQuaternionLn@8
lea eax, [ebp + 03Ch]
push eax
lea eax, [ebp + 02Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
lea esi, [ebp + 01Ch]
lea edi, [ebp - 4]
movsd
movsd
lea eax, [ebp - 4]
movsd
push eax
lea eax, [ebp + 04Ch]
push eax
movsd
call near ptr _D3DXQuaternionLn@8
lea eax, [ebp - 4]
fld dword ptr [ebp - 034h]
push eax
fadd dword ptr [ebp + 04Ch]
lea eax, [ebp - 044h]
fld dword ptr [ebp - 030h]
push eax
fadd dword ptr [ebp + 050h]
fstp dword ptr [ebp + 020h]
fld dword ptr [ebp - 02Ch]
fadd dword ptr [ebp + 054h]
fstp dword ptr [ebp + 024h]
fld dword ptr [ebp - 028h]
fadd dword ptr [ebp + 058h]
fld dword ptr ds:[unk_85c654]
fld st(2)
fmul st(0), st(1)
fstp dword ptr [ebp - 4]
fld dword ptr [ebp + 020h]
fmul st(0), st(1)
fstp dword ptr [ebp]
fld dword ptr [ebp + 024h]
fmul st(0), st(1)
fstp dword ptr [ebp + 4]
fld st(1)
fmul st(0), st(1)
fstp dword ptr [ebp + 8]
fstp st(0)
fstp st(0)
fstp st(0)
call near ptr _D3DXQuaternionExp@8
lea eax, [ebp - 044h]
push eax
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
mov edi, dword ptr [ebp + 064h]
lea esi, [ebp + 01Ch]
movsd
movsd
lea eax, [ebp + 03Ch]
movsd
push eax
lea eax, [ebp + 02Ch]
push eax
movsd
call near ptr _D3DXQuaternionInverse@8
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp + 02Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
lea esi, [ebp + 01Ch]
lea edi, [ebp - 4]
movsd
movsd
lea eax, [ebp - 4]
movsd
push eax
lea eax, [ebp - 034h]
push eax
movsd
call near ptr _D3DXQuaternionLn@8
lea eax, [ebp - 014h]
push eax
lea eax, [ebp + 02Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
lea esi, [ebp + 01Ch]
lea edi, [ebp - 4]
movsd
movsd
lea eax, [ebp - 4]
movsd
push eax
lea eax, [ebp + 04Ch]
push eax
movsd
call near ptr _D3DXQuaternionLn@8
fld dword ptr [ebp - 034h]
fadd dword ptr [ebp + 04Ch]
fld dword ptr [ebp - 030h]
fadd dword ptr [ebp + 050h]
fstp dword ptr [ebp + 020h]
fld dword ptr [ebp - 02Ch]
fadd dword ptr [ebp + 054h]
fstp dword ptr [ebp + 024h]
fld dword ptr [ebp - 028h]
fadd dword ptr [ebp + 058h]
fld dword ptr ds:[unk_85c654]
fld st(2)
fmul st(0), st(1)
fstp dword ptr [ebp - 4]
fld dword ptr [ebp + 020h]
fmul st(0), st(1)
fstp dword ptr [ebp]
fld dword ptr [ebp + 024h]
fmul st(0), st(1)
fstp dword ptr [ebp + 4]
fld st(1)
fmul st(0), st(1)
fstp dword ptr [ebp + 8]
fstp st(0)
lea eax, [ebp - 4]
fstp st(0)
push eax
fstp st(0)
lea eax, [ebp - 044h]
push eax
call near ptr _D3DXQuaternionExp@8
lea eax, [ebp - 044h]
push eax
lea eax, [ebp + 03Ch]
push eax
lea eax, [ebp + 01Ch]
push eax
call near ptr _D3DXQuaternionMultiply@12
mov edi, dword ptr [ebp + 068h]
lea esi, [ebp + 01Ch]
movsd
movsd
movsd
movsd
mov edi, dword ptr [ebp + 06Ch]
lea esi, [ebp + 03Ch]
movsd
movsd
movsd
movsd
pop edi
pop esi
add ebp, 05Ch
leave
ret 01Ch
.text ends
end
