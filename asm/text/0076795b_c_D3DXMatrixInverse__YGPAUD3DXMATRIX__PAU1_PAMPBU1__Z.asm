.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __finite:near
public ?c_D3DXMatrixInverse@@YGPAUD3DXMATRIX@@PAU1@PAMPBU1@@Z
public loc_767c3d
public loc_767c4f
public loc_767cf4
public loc_767cf6
.text segment byte public use32 'CODE'
?c_D3DXMatrixInverse@@YGPAUD3DXMATRIX@@PAU1@PAMPBU1@@Z:
push ebp
mov ebp, esp
sub esp, 054h
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax + 010h]
fld dword ptr [eax]
fld dword ptr [eax + 4]
mov dword ptr [ebp - 01Ch], ecx
mov ecx, dword ptr [eax + 014h]
mov dword ptr [ebp - 020h], ecx
fld dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + 020h]
fmul st(0), st(2)
mov dword ptr [ebp - 018h], ecx
fld dword ptr [ebp - 01Ch]
mov ecx, dword ptr [eax + 024h]
fmul st(0), st(2)
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [eax + 030h]
mov dword ptr [ebp - 014h], ecx
fsubp st(1), st(0)
mov ecx, dword ptr [eax + 034h]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [eax + 038h]
fstp dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 010h], ecx
fld dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 03Ch]
fmul st(0), st(2)
fld dword ptr [ebp - 018h]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [ebp + 010h]
fmul st(0), st(2)
fld dword ptr [ebp - 014h]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [ebp - 02Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 4]
fmul dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 018h]
fmul dword ptr [ebp - 020h]
fsubp st(1), st(0)
fstp dword ptr [ebp - 038h]
fld dword ptr [ebp + 010h]
fmul dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 014h]
fmul dword ptr [ebp - 020h]
fsubp st(1), st(0)
fstp dword ptr [ebp - 034h]
fld dword ptr [ebp + 010h]
mov dword ptr [ebp + 010h], ecx
fmul dword ptr [ebp - 018h]
fld dword ptr [ebp - 014h]
fmul dword ptr [ebp - 4]
fsubp st(1), st(0)
fstp dword ptr [ebp - 030h]
fld dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fld dword ptr [eax + 018h]
fst dword ptr [ebp - 028h]
fld dword ptr [eax + 01Ch]
fst dword ptr [ebp - 020h]
fld dword ptr [eax + 028h]
fst dword ptr [ebp - 024h]
fld dword ptr [eax + 02Ch]
fst dword ptr [ebp - 4]
fld st(5)
fmul dword ptr [ebp - 038h]
fld st(4)
fmul dword ptr [ebp - 8]
fsubp st(1), st(0)
fld st(2)
fmul dword ptr [ebp - 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 054h]
fld st(3)
fmul dword ptr [ebp - 02Ch]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 0Ch]
fsubp st(1), st(0)
fld st(6)
fmul dword ptr [ebp - 034h]
fsubp st(1), st(0)
fstp dword ptr [ebp - 050h]
fld st(5)
fmul dword ptr [ebp - 030h]
fld st(2)
fmul dword ptr [ebp - 02Ch]
fsubp st(1), st(0)
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 04Ch]
fld st(1)
fmul dword ptr [ebp - 034h]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 038h]
fsubp st(1), st(0)
fld st(4)
fmul dword ptr [ebp - 030h]
fsubp st(1), st(0)
fstp dword ptr [ebp - 048h]
fld dword ptr [ebp - 8]
fmul st(0), st(3)
fld dword ptr [ebp - 0Ch]
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [ebp - 038h]
fmul st(0), st(6)
fsubp st(1), st(0)
fstp dword ptr [ebp - 044h]
fld dword ptr [ebp - 034h]
fmul st(0), st(5)
fld dword ptr [ebp - 02Ch]
fmul st(0), st(4)
fsubp st(1), st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp + 010h]
faddp st(1), st(0)
fstp dword ptr [ebp - 040h]
fld dword ptr [ebp - 02Ch]
fmul st(0), st(1)
fld dword ptr [ebp - 8]
fmul dword ptr [ebp + 010h]
fsubp st(1), st(0)
fld dword ptr [ebp - 030h]
fmul st(0), st(6)
fsubp st(1), st(0)
fstp dword ptr [ebp - 03Ch]
fld dword ptr [ebp - 030h]
fmul st(0), st(3)
fld dword ptr [ebp - 034h]
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [ebp - 038h]
fmul dword ptr [ebp + 010h]
faddp st(1), st(0)
fstp dword ptr [ebp - 02Ch]
fstp st(0)
fstp st(0)
fld st(3)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(4)
fsubp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fstp st(0)
fstp st(0)
fld st(1)
fmul dword ptr [ebp - 4]
fld dword ptr [ebp - 024h]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [ebp - 8]
fld st(1)
fmul dword ptr [ebp + 010h]
fld dword ptr [ebp - 010h]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp st(2)
fstp st(0)
fld dword ptr [ebp - 028h]
mov ecx, dword ptr [eax]
fmul dword ptr [ebp - 4]
mov dword ptr [ebp - 038h], ecx
fld dword ptr [ebp - 024h]
mov ecx, dword ptr [eax + 010h]
fmul dword ptr [ebp - 020h]
mov dword ptr [ebp - 01Ch], ecx
mov ecx, dword ptr [eax + 020h]
mov dword ptr [ebp - 018h], ecx
fsubp st(1), st(0)
mov ecx, dword ptr [eax + 024h]
fld dword ptr [ebp - 028h]
fmul dword ptr [ebp + 010h]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 020h]
fsubp st(1), st(0)
fld dword ptr [ebp - 024h]
fmul dword ptr [ebp + 010h]
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 4]
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [eax + 030h]
mov dword ptr [ebp - 014h], ecx
fsubp st(1), st(0)
fld dword ptr [eax + 4]
fld dword ptr [eax + 014h]
mov eax, dword ptr [eax + 034h]
fld dword ptr [ebp - 8]
mov dword ptr [ebp + 010h], eax
fmul st(0), st(1)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 4]
fsubp st(1), st(0)
fld st(5)
fmul st(0), st(3)
fsubp st(1), st(0)
fstp dword ptr [ebp - 010h]
fld st(3)
fmul st(0), st(2)
fld st(6)
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp + 010h]
faddp st(1), st(0)
fstp dword ptr [ebp - 024h]
fld st(5)
fmul dword ptr [ebp - 4]
fld dword ptr [ebp - 8]
fmul dword ptr [ebp + 010h]
fsubp st(1), st(0)
fld st(3)
fmul st(0), st(3)
fsubp st(1), st(0)
fstp dword ptr [ebp - 028h]
fld st(2)
fmul st(0), st(1)
fld st(4)
fmul dword ptr [ebp - 4]
fsubp st(1), st(0)
fld st(5)
fmul dword ptr [ebp + 010h]
faddp st(1), st(0)
fstp dword ptr [ebp - 034h]
fstp st(0)
fstp st(0)
fld st(2)
fmul dword ptr [ebp - 038h]
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 01Ch]
fsubp st(1), st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 018h]
faddp st(1), st(0)
fstp dword ptr [ebp + 010h]
fld st(3)
fmul dword ptr [ebp - 01Ch]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [ebp - 014h]
fsubp st(1), st(0)
fld st(2)
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
fmul dword ptr [ebp - 038h]
fsubp st(1), st(0)
fstp dword ptr [ebp - 4]
fld dword ptr [ebp - 038h]
fmul st(0), st(1)
fld st(4)
fmul dword ptr [ebp - 018h]
fsubp st(1), st(0)
fld dword ptr [ebp - 8]
fmul dword ptr [ebp - 014h]
faddp st(1), st(0)
fstp dword ptr [ebp - 020h]
fld st(1)
fmul dword ptr [ebp - 018h]
fld st(3)
fmul dword ptr [ebp - 014h]
fsubp st(1), st(0)
fld st(1)
fmul dword ptr [ebp - 01Ch]
fsubp st(1), st(0)
fstp dword ptr [ebp - 030h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 010h]
fmul dword ptr [ebp - 014h]
fld dword ptr [ebp - 024h]
fmul dword ptr [ebp - 018h]
faddp st(1), st(0)
fld dword ptr [ebp - 028h]
fmul dword ptr [ebp - 01Ch]
faddp st(1), st(0)
fld dword ptr [ebp - 034h]
fmul dword ptr [ebp - 038h]
faddp st(1), st(0)
je short loc_767c3d
fst dword ptr [eax]
loc_767c3d:
fldz
fcomp st(1)
fnstsw ax
test ah, 044h
jp short loc_767c4f
xor eax, eax
jmp near ptr loc_767cf4
loc_767c4f:
fld1
push ecx
fdiv st(0), st(1)
push ecx
fstp dword ptr [ebp - 8]
fstp st(0)
fld dword ptr [ebp - 8]
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
je near ptr loc_767cf6
mov eax, dword ptr [ebp + 8]
fld dword ptr [ebp - 8]
fld dword ptr [ebp - 034h]
fmul st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [ebp - 028h]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fld dword ptr [ebp - 024h]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fld dword ptr [ebp - 010h]
fmul st(0), st(1)
fstp dword ptr [eax + 0Ch]
fld dword ptr [ebp - 030h]
fmul st(0), st(1)
fstp dword ptr [eax + 010h]
fld dword ptr [ebp - 020h]
fmul st(0), st(1)
fstp dword ptr [eax + 014h]
fld dword ptr [ebp - 4]
fmul st(0), st(1)
fstp dword ptr [eax + 018h]
fld dword ptr [ebp + 010h]
fmul st(0), st(1)
fstp dword ptr [eax + 01Ch]
fld dword ptr [ebp - 02Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 020h]
fld dword ptr [ebp - 03Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 024h]
fld dword ptr [ebp - 040h]
fmul st(0), st(1)
fstp dword ptr [eax + 028h]
fld dword ptr [ebp - 044h]
fmul st(0), st(1)
fstp dword ptr [eax + 02Ch]
fld dword ptr [ebp - 048h]
fmul st(0), st(1)
fstp dword ptr [eax + 030h]
fld dword ptr [ebp - 04Ch]
fmul st(0), st(1)
fstp dword ptr [eax + 034h]
fld dword ptr [ebp - 050h]
fmul st(0), st(1)
fstp dword ptr [eax + 038h]
fld dword ptr [ebp - 054h]
fmul st(0), st(1)
fstp dword ptr [eax + 03Ch]
loc_767cf4:
fstp st(0)
loc_767cf6:
leave
ret 0Ch
.text ends
end
