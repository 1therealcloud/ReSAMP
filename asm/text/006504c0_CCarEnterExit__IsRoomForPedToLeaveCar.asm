.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern fZero:byte
extern sub_64e740:near
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858f9c:byte
public CCarEnterExit__IsRoomForPedToLeaveCar
public loc_650551
public loc_65055d
public loc_650576
public loc_650582
public loc_65059b
public loc_6505b7
public loc_6505d3
public loc_6505f0
public loc_650606
public loc_650620
public loc_65062a
public loc_650634
public loc_6506a7
public loc_6506b1
public loc_6506ff
public loc_65072e
public loc_650781
public loc_6507ef
public loc_65082e
public loc_650878
public loc_650884
public loc_6508e4
public loc_650947
public loc_650952
public loc_65095c
public loc_650987
public loc_650989
public loc_650994
.text segment byte public use32 'CODE'
CCarEnterExit__IsRoomForPedToLeaveCar:
sub esp, 088h
mov dword ptr [esp + 028h], 0
mov ecx, dword ptr [esp + 028h]
push esi
mov esi, dword ptr [esp + 090h]
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 060h], ecx
mov dword ptr [esp + 034h], 0
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 068h], ecx
cmp dword ptr [esi + 0590h], 9
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
push edi
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 068h], edx
db 0Fh,084h,0B4h,00h,00h,00h ; je 0x6505d3
mov edx, dword ptr [esi + 0384h]
mov ecx, dword ptr [edx + 0CCh]
shr ecx, 9
test cl, 1
db 0Fh,085h,09Ch,00h,00h,00h ; jne 0x6505d3
mov edi, dword ptr [esp + 098h]
lea ecx, [edi - 8]
cmp ecx, 3
db 0Fh,087h,0FDh,03h,00h,00h ; ja 0x650947
db 0FFh,024h,08Dh,094h,09h,065h,00h ; jmp dword ptr [ecx*4 + 0x650994]
loc_650551:
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
je short loc_65055d
add eax, 030h
loc_65055d:
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], edx
jmp near ptr loc_65062a
loc_650576:
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
je short loc_650582
add eax, 030h
loc_650582:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
jmp near ptr loc_650634
loc_65059b:
mov ecx, dword ptr [eax + 05Ch]
add ecx, 03Ch
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], ecx
jmp short loc_65062a
loc_6505b7:
mov edx, dword ptr [eax + 05Ch]
add edx, 03Ch
mov eax, dword ptr [edx]
mov dword ptr [esp + 014h], eax
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], edx
jmp short loc_650634
loc_6505d3:
mov edi, dword ptr [esp + 098h]
cmp edi, 0Bh
je short loc_650606
cmp edi, 9
je short loc_650606
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
je short loc_6505f0
add eax, 030h
loc_6505f0:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
jmp short loc_650620
loc_650606:
mov ecx, dword ptr [eax + 05Ch]
add ecx, 03Ch
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 018h], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], ecx
loc_650620:
cmp edi, 0Ah
je short loc_65062a
cmp edi, 0Bh
jne short loc_650634
loc_65062a:
fld dword ptr [esp + 014h]
fchs
fstp dword ptr [esp + 014h]
loc_650634:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 014h]
push edx
push eax
lea eax, [esp + 054h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 048h], ecx
mov edx, dword ptr [eax + 4]
push edi
mov dword ptr [esp + 050h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 05Ch]
push esi
push ecx
mov dword ptr [esp + 05Ch], eax
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 0B4h]
add esp, 018h
test eax, eax
mov dword ptr [esp + 010h], edx
je short loc_6506ff
cmp edi, 8
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
je short loc_6506a7
cmp edi, 9
jne short loc_6506b1
loc_6506a7:
fld dword ptr [esp + 058h]
fchs
fstp dword ptr [esp + 058h]
loc_6506b1:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 058h]
push ecx
push eax
lea edx, [esp + 054h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 014h]
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 038h], eax
add esp, 0Ch
fstp dword ptr [esp + 8]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_6506ff:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_65072e
fld dword ptr [esp + 044h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
loc_65072e:
fld dword ptr [esp + 8]
mov eax, dword ptr [esi + 0590h]
cmp eax, 9
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 040h]
jne short loc_650781
mov edx, dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858cc4]
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
mov dword ptr [esp + 038h], ecx
fadd dword ptr ds:[unk_858f9c]
fstp dword ptr [esp + 010h]
jmp short loc_6507ef
loc_650781:
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[unk_858f9c]
fadd st(0), st(1)
fdivrp st(1), st(0)
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fxch st(2)
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 054h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fld dword ptr [esp + 050h]
mov dword ptr [esp + 030h], edx
fadd dword ptr [esp + 040h]
mov edx, dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 054h]
mov eax, dword ptr [esp + 028h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 038h], edx
loc_6507ef:
push 0
push 0
push 0
push 1
push 0
push 0
mov dword ptr [esp + 04Ch], eax
push 1
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 05Ch]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_650947
cmp dword ptr [esi + 0590h], 6
mov byte ptr [esp + 020h], 1
jne short loc_65082e
mov byte ptr [esp + 020h], 0
loc_65082e:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 1
push 0
push 1
push edx
mov edx, dword ptr [esp + 024h]
push esi
push 03EB33333h
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_650884
cmp word ptr [eax + 022h], 0260h
jne short loc_650878
cmp word ptr [esi + 022h], 0241h
je short loc_650884
loc_650878:
cmp eax, dword ptr [esi + 0FCh]
jne near ptr loc_650947
loc_650884:
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea edx, [esp + 064h]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 02Ch]
push 0447A0000h
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
mov edx, dword ptr [esp + 098h]
add esp, 02Ch
test al, al
mov dword ptr [esp + 020h], edx
je short loc_6508e4
fld dword ptr [esp + 06Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6508e4
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858cc8]
fcomp dword ptr [esp + 06Ch]
fnstsw ax
test ah, 041h
je short loc_650947
loc_6508e4:
cmp dword ptr [esi + 0590h], 5
je short loc_650952
mov si, word ptr [esi + 022h]
cmp si, 01CCh
je short loc_650952
cmp si, 021Bh
je short loc_650952
cmp si, 01BFh
je short loc_650952
cmp si, 01A1h
je short loc_650952
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 02Ch]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
fld dword ptr [esp + 098h]
add esp, 02Ch
test al, al
jne short loc_65095c
fstp st(0)
loc_650947:
xor al, al
pop edi
pop esi
add esp, 088h
ret
loc_650952:
fld dword ptr [esp + 06Ch]
fsub dword ptr ds:[fOne]
loc_65095c:
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_650987
fld dword ptr [esp + 020h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_650989
xor al, al
pop edi
pop esi
add esp, 088h
ret
loc_650987:
fstp st(0)
loc_650989:
pop edi
mov al, 1
pop esi
add esp, 088h
ret
loc_650994:
dd offset loc_650576
db 0B7h,05h,065h,00h,051h,05h,065h,00h,09Bh,05h,065h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
