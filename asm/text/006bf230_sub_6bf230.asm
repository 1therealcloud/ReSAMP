.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN7CEntity11GetColModelEv:near
extern fZero:byte
public sub_6bf230
public loc_6bf2c3
public loc_6bf3de
public loc_6bf3e1
.text segment byte public use32 'CODE'
sub_6bf230:
sub esp, 030h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 01Ch]
push eax
add ecx, 010h
push ecx
lea edx, [esp + 018h]
push edx
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 03F800000h
call near ptr _Z12CrossProductRK7CVectorS1_
mov eax, dword ptr [esi + 014h]
add eax, 010h
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 03Ch]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax + 024h]
add eax, 020h
fld dword ptr [esp + 030h]
add esp, 018h
fmul dword ptr [eax + 8]
mov ecx, esi
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr ds:[fZero]
mov ecx, eax
fld dword ptr [ecx + 014h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_6bf2c3
fstp st(0)
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 0Ch]
loc_6bf2c3:
mov eax, dword ptr [esp + 038h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 040h]
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov ecx, eax
mov dword ptr [ecx], edx
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 024h], 0
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 014h]
fld st(0)
fmul dword ptr [ecx + 010h]
add ecx, 010h
fld st(1)
fmul dword ptr [ecx + 4]
fstp dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [ecx + 8]
fstp dword ptr [esp + 024h]
fadd dword ptr [eax]
fst dword ptr [esp + 038h]
fstp dword ptr [eax]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 4]
fst dword ptr [esp + 8]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 0Ch]
fstp dword ptr [eax + 8]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fmul st(0), st(2)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 038h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fst dword ptr [eax]
fld dword ptr [esp + 8]
fadd dword ptr [esp + 020h]
fst dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 024h]
fst dword ptr [esp + 038h]
fstp dword ptr [eax + 8]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 044h]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 044h]
fxch st(3)
fadd st(0), st(3)
fst dword ptr [esp + 048h]
fstp st(1)
fstp st(2)
fxch st(1)
fstp dword ptr [eax]
fadd dword ptr [esp + 040h]
fst dword ptr [eax + 4]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 044h]
fst dword ptr [eax + 8]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_6bf3de
add ecx, 030h
jmp short loc_6bf3e1
loc_6bf3de:
lea ecx, [esi + 4]
loc_6bf3e1:
fld dword ptr [esp + 048h]
pop esi
fadd dword ptr [ecx]
fstp dword ptr [eax]
fxch st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fadd dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
add esp, 030h
ret 01Ch
db 090h,090h
.text ends
end
