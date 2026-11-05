.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern fOne:byte
extern fZero:byte
extern unk_858ef8:byte
extern unk_859820:byte
extern unk_859824:byte
extern unk_859828:byte
extern unk_85982c:byte
extern unk_859830:byte
extern unk_859834:byte
public _ZN10CGameLogic36CalcDistanceToForbiddenTrainCrossingE7CVectorS0_bPS0_
public loc_441964
public loc_4419c5
public loc_4419c7
public loc_4419c9
public loc_441a34
public loc_441a93
public loc_441a95
public loc_441a97
public loc_441b02
public loc_441b59
public loc_441b5b
public loc_441b5d
.text segment byte public use32 'CODE'
_ZN10CGameLogic36CalcDistanceToForbiddenTrainCrossingE7CVectorS0_bPS0_:
sub esp, 018h
push ebx
push esi
push 0B5h
mov dword ptr [esp + 0Ch], 047C35000h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
mov esi, dword ptr [esp + 044h]
mov bl, byte ptr [esp + 040h]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_4419c9
fld dword ptr ds:[unk_859834]
fsub dword ptr [esp + 024h]
fld st(0)
fld dword ptr ds:[unk_859830]
fsub dword ptr [esp + 028h]
fst dword ptr [esp + 0Ch]
fld dword ptr [esp + 02Ch]
fchs
fst dword ptr [esp + 010h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fld dword ptr [esp + 034h]
fmul st(0), st(3)
faddp st(1), st(0)
fxch st(3)
fmul dword ptr [esp + 030h]
faddp st(3), st(0)
fxch st(2)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(1)
test ah, 041h
fstp st(0)
je short loc_441964
test bl, bl
je short loc_4419c7
loc_441964:
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_859834]
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_859830]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr ds:[unk_858ef8]
fnstsw ax
test ah, 5
jp short loc_4419c5
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov edx, esi
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
jmp short loc_4419c9
loc_4419c5:
fstp st(0)
loc_4419c7:
fstp st(0)
loc_4419c9:
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fOne]
add esp, 4
fnstsw ax
test ah, 044h
jp near ptr loc_441a97
fld dword ptr ds:[unk_85982c]
fsub dword ptr [esp + 024h]
fld st(0)
fld dword ptr ds:[unk_859828]
fsub dword ptr [esp + 028h]
fst dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fchs
fst dword ptr [esp + 0Ch]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr [esp + 034h]
faddp st(2), st(0)
fxch st(2)
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_441a34
test bl, bl
je short loc_441a95
loc_441a34:
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_85982c]
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_859828]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_441a93
mov ecx, dword ptr [esp + 010h]
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 018h], ecx
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 018h]
mov eax, esi
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
jmp short loc_441a97
loc_441a93:
fstp st(0)
loc_441a95:
fstp st(0)
loc_441a97:
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fOne]
add esp, 4
fnstsw ax
test ah, 041h
jp near ptr loc_441b5d
fld dword ptr ds:[unk_859824]
fsub dword ptr [esp + 024h]
fld st(0)
fld dword ptr ds:[unk_859820]
fsub dword ptr [esp + 028h]
fst dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fchs
fst dword ptr [esp + 0Ch]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr [esp + 034h]
faddp st(2), st(0)
fxch st(2)
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_441b02
test bl, bl
je short loc_441b5b
loc_441b02:
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_859824]
fld dword ptr [esp + 028h]
fsub dword ptr ds:[unk_859820]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_441b59
mov edx, dword ptr [esp + 010h]
fxch st(1)
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
pop esi
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
pop ebx
add esp, 018h
ret
loc_441b59:
fstp st(0)
loc_441b5b:
fstp st(0)
loc_441b5d:
fld dword ptr [esp + 8]
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
