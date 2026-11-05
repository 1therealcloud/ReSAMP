.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b18:byte
extern unk_858b90:byte
extern unk_858c18:byte
public _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere
public loc_417509
public loc_417607
public loc_417609
.text segment byte public use32 'CODE'
_ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere:
sub esp, 01Ch
mov ecx, dword ptr [esp + 020h]
fld dword ptr [ecx + 010h]
mov edx, dword ptr [esp + 024h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fst dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 020h]
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_858c18]
fnstsw ax
test ah, 5
jp short loc_417509
fld dword ptr [edx + 0Ch]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 1
fstp st(0)
jne near ptr loc_417609
mov al, 1
add esp, 01Ch
ret
loc_417509:
fmul dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 8]
fxch st(2)
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [ecx]
faddp st(2), st(0)
mov dword ptr [esp + 8], eax
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b18]
fstp dword ptr [esp + 024h]
fld dword ptr [edx + 0Ch]
fld dword ptr [edx + 8]
fld dword ptr [edx + 4]
fld dword ptr [edx]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld st(3)
fmul st(0), st(4)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [edx + 8]
fld dword ptr [ecx]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fld st(5)
fmul st(0), st(6)
fsubp st(1), st(0)
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b90]
fsubp st(1), st(0)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_417609
fld dword ptr [esp + 024h]
fchs
fld dword ptr [esp + 020h]
fsqrt
fxch st(1)
fxch st(1)
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fdivp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_417607
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_417609
mov al, 1
add esp, 01Ch
ret
loc_417607:
fstp st(0)
loc_417609:
xor al, al
add esp, 01Ch
ret
db 090h
.text ends
end
