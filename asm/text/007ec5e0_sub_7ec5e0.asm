.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSqrt:near
extern fZero:byte
public sub_7ec5e0
public loc_7ec63b
public loc_7ec656
public loc_7ec699
public loc_7ec6a1
public loc_7ec70d
public loc_7ec715
.text segment byte public use32 'CODE'
sub_7ec5e0:
sub esp, 010h
mov ecx, dword ptr [esp + 018h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
fld dword ptr [edi + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [edi]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [edi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [edi + 0Ch]
fmul dword ptr [ecx + 0Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7ec63b
fld dword ptr [ecx + 0Ch]
fchs
fstp dword ptr [esp + 014h]
fld dword ptr [ecx]
fchs
fstp dword ptr [esp + 8]
fld dword ptr [ecx + 4]
fchs
fstp dword ptr [esp + 0Ch]
fld dword ptr [ecx + 8]
fchs
fstp dword ptr [esp + 010h]
jmp short loc_7ec656
loc_7ec63b:
mov eax, dword ptr [ecx]
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
loc_7ec656:
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
push ecx
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr __rwSqrt
fcom dword ptr ds:[fZero]
add esp, 4
fnstsw ax
and eax, 04100h
jne short loc_7ec699
fld st(0)
fld dword ptr [esp + 014h]
fpatan
fdivrp st(1), st(0)
jmp short loc_7ec6a1
loc_7ec699:
fstp st(0)
fld dword ptr ds:[fZero]
loc_7ec6a1:
fld dword ptr [esp + 8]
mov esi, dword ptr [esp + 024h]
fmul st(0), st(1)
mov dword ptr [esi + 0Ch], 0
fstp dword ptr [esi]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esi + 4]
fmul dword ptr [esp + 010h]
fstp dword ptr [esi + 8]
fld dword ptr [edi + 4]
fld dword ptr [edi]
fld dword ptr [edi + 8]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
fstp st(0)
push edx
call near ptr __rwSqrt
fcom dword ptr ds:[fZero]
add esp, 4
fnstsw ax
and eax, 04100h
jne short loc_7ec70d
fld st(0)
fld dword ptr [edi + 0Ch]
fpatan
fdivrp st(1), st(0)
jmp short loc_7ec715
loc_7ec70d:
fstp st(0)
fld dword ptr ds:[fZero]
loc_7ec715:
fld st(0)
fmul dword ptr [edi]
mov eax, dword ptr [esi + 0Ch]
fstp dword ptr [esi + 010h]
fld dword ptr [edi + 4]
fmul st(0), st(1)
fstp dword ptr [esi + 014h]
fld dword ptr [edi + 8]
fmul st(0), st(1)
mov dword ptr [esi + 01Ch], eax
pop edi
fstp dword ptr [esi + 018h]
fstp st(0)
fld dword ptr [esi + 010h]
fsubr dword ptr [esi]
fstp dword ptr [esi + 010h]
fld dword ptr [esi + 4]
fsub dword ptr [esi + 014h]
fstp dword ptr [esi + 014h]
fld dword ptr [esi + 8]
fsub dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
