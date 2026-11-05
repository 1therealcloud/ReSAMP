.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern fOne:byte
extern fZero:byte
extern radius:byte
public sub_66a320
public loc_66a352
public loc_66a366
public loc_66a369
public loc_66a389
public loc_66a39d
public loc_66a3a0
public loc_66a3c0
public loc_66a3d3
public loc_66a3d6
public loc_66a3f6
public loc_66a40a
public loc_66a40d
public loc_66a42d
public loc_66a441
public loc_66a444
public loc_66a464
public loc_66a478
public loc_66a47b
public loc_66a49b
public loc_66a4af
public loc_66a4b2
public loc_66a4d2
public loc_66a4e6
public loc_66a4e9
public loc_66a509
public loc_66a550
public loc_66a563
public loc_66a566
public loc_66a594
public loc_66a5a7
public loc_66a5aa
public loc_66a5d8
public loc_66a5ea
public loc_66a5ed
public loc_66a61b
public loc_66a62e
public loc_66a631
public loc_66a65f
public loc_66a672
public loc_66a675
public loc_66a6a3
public loc_66a6b6
public loc_66a6b9
public loc_66a6e7
public loc_66a6fa
public loc_66a6fd
public loc_66a72b
public loc_66a73e
public loc_66a741
public loc_66a76f
.text segment byte public use32 'CODE'
sub_66a320:
sub esp, 010h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 024h]
xor edx, edx
add edi, 8
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 0Ch], edx
mov esi, edi
mov ebx, 2
loc_66a352:
mov eax, dword ptr [esi - 8]
test eax, eax
je short loc_66a389
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a366
lea eax, [ecx + 030h]
jmp short loc_66a369
loc_66a366:
add eax, 4
loc_66a369:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a389:
mov eax, dword ptr [esi - 4]
test eax, eax
je short loc_66a3c0
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a39d
lea eax, [ecx + 030h]
jmp short loc_66a3a0
loc_66a39d:
add eax, 4
loc_66a3a0:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a3c0:
mov eax, dword ptr [esi]
test eax, eax
je short loc_66a3f6
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a3d3
lea eax, [ecx + 030h]
jmp short loc_66a3d6
loc_66a3d3:
add eax, 4
loc_66a3d6:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a3f6:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_66a42d
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a40a
lea eax, [ecx + 030h]
jmp short loc_66a40d
loc_66a40a:
add eax, 4
loc_66a40d:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a42d:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_66a464
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a441
lea eax, [ecx + 030h]
jmp short loc_66a444
loc_66a441:
add eax, 4
loc_66a444:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a464:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_66a49b
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a478
lea eax, [ecx + 030h]
jmp short loc_66a47b
loc_66a478:
add eax, 4
loc_66a47b:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a49b:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_66a4d2
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a4af
lea eax, [ecx + 030h]
jmp short loc_66a4b2
loc_66a4af:
add eax, 4
loc_66a4b2:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a4d2:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_66a509
mov ecx, dword ptr [eax + 014h]
inc edx
test ecx, ecx
je short loc_66a4e6
lea eax, [ecx + 030h]
jmp short loc_66a4e9
loc_66a4e6:
add eax, 4
loc_66a4e9:
fld dword ptr [esp + 010h]
fadd dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
loc_66a509:
add esi, 020h
dec ebx
jne near ptr loc_66a352
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
mov edx, edi
mov esi, 2
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr ds:[fZero]
mov edi, edi
loc_66a550:
mov eax, dword ptr [edx - 8]
test eax, eax
je short loc_66a594
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a563
lea eax, [ecx + 030h]
jmp short loc_66a566
loc_66a563:
add eax, 4
loc_66a566:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a594
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a594:
mov eax, dword ptr [edx - 4]
test eax, eax
je short loc_66a5d8
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a5a7
lea eax, [ecx + 030h]
jmp short loc_66a5aa
loc_66a5a7:
add eax, 4
loc_66a5aa:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a5d8
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a5d8:
mov eax, dword ptr [edx]
test eax, eax
je short loc_66a61b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a5ea
lea eax, [ecx + 030h]
jmp short loc_66a5ed
loc_66a5ea:
add eax, 4
loc_66a5ed:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a61b
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a61b:
mov eax, dword ptr [edx + 4]
test eax, eax
je short loc_66a65f
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a62e
lea eax, [ecx + 030h]
jmp short loc_66a631
loc_66a62e:
add eax, 4
loc_66a631:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a65f
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a65f:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_66a6a3
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a672
lea eax, [ecx + 030h]
jmp short loc_66a675
loc_66a672:
add eax, 4
loc_66a675:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a6a3
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a6a3:
mov eax, dword ptr [edx + 0Ch]
test eax, eax
je short loc_66a6e7
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a6b6
lea eax, [ecx + 030h]
jmp short loc_66a6b9
loc_66a6b6:
add eax, 4
loc_66a6b9:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a6e7
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a6e7:
mov eax, dword ptr [edx + 010h]
test eax, eax
je short loc_66a72b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a6fa
lea eax, [ecx + 030h]
jmp short loc_66a6fd
loc_66a6fa:
add eax, 4
loc_66a6fd:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a72b
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a72b:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_66a76f
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66a73e
lea eax, [ecx + 030h]
jmp short loc_66a741
loc_66a73e:
add eax, 4
loc_66a741:
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 014h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_66a76f
fstp st(0)
fld dword ptr [esp + 024h]
loc_66a76f:
add edx, 020h
dec esi
jne near ptr loc_66a550
fsqrt
push 0FFh
push 0
push 0
lea eax, [esp + 01Ch]
push eax
push ecx
mov ecx, dword ptr [esp + 034h]
fadd dword ptr ds:[radius]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
pop edi
pop esi
pop ebx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
