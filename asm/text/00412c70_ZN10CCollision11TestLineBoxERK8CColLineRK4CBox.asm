.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _ZN10CCollision11TestLineBoxERK8CColLineRK4CBox
public loc_412e3a
public loc_412e9f
public loc_412f1b
public loc_412f7e
public loc_412ff6
public loc_413055
public loc_41305d
.text segment byte public use32 'CODE'
_ZN10CCollision11TestLineBoxERK8CColLineRK4CBox:
sub esp, 044h
mov ecx, dword ptr [esp + 048h]
push esi
mov esi, dword ptr [esp + 050h]
fld dword ptr [esi + 0Ch]
push edi
fsub dword ptr [ecx]
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fld dword ptr [esi + 010h]
and edx, 0BFFFFFFFh
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 014h]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx]
fsub dword ptr [esi]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fld dword ptr [ecx + 4]
shr eax, 1
fsub dword ptr [esi + 4]
or edx, eax
shr edx, 1
fstp dword ptr [esp + 02Ch]
fld dword ptr [ecx + 8]
mov eax, dword ptr [esp + 02Ch]
fsub dword ptr [esi + 8]
and eax, 09FFFFFFFh
or edx, eax
mov eax, dword ptr [esp + 020h]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 0Ch]
and eax, 08FFFFFFFh
fsub dword ptr [ecx + 010h]
shr edx, 1
or edx, eax
mov eax, dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
and eax, 087FFFFFFh
fld dword ptr [esi + 010h]
shr edx, 1
fsub dword ptr [ecx + 014h]
or edx, eax
mov eax, dword ptr [esp + 024h]
and eax, 083FFFFFFh
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 014h]
shr edx, 1
fsub dword ptr [ecx + 018h]
or edx, eax
mov eax, dword ptr [esp + 034h]
and eax, 0BFFFFFFFh
fstp dword ptr [esp + 03Ch]
fld dword ptr [ecx + 010h]
shr edx, 01Ah
fsub dword ptr [esi]
fstp dword ptr [esp + 040h]
mov edi, dword ptr [esp + 040h]
fld dword ptr [ecx + 014h]
shr edi, 1
fsub dword ptr [esi + 4]
or eax, edi
shr eax, 1
fstp dword ptr [esp + 044h]
fld dword ptr [ecx + 018h]
mov edi, dword ptr [esp + 044h]
fsub dword ptr [esi + 8]
and edi, 09FFFFFFFh
or eax, edi
mov edi, dword ptr [esp + 038h]
fstp dword ptr [esp + 048h]
shr eax, 1
and edi, 08FFFFFFFh
or eax, edi
mov edi, dword ptr [esp + 048h]
shr eax, 1
and edi, 087FFFFFFh
or eax, edi
mov edi, dword ptr [esp + 03Ch]
shr eax, 1
and edi, 083FFFFFFh
or eax, edi
shr eax, 01Ah
db 085h,0C2h ; test edx, eax
jne near ptr loc_41305d
mov edi, eax
imul edi, edx
test edi, edi
je near ptr loc_413055
fld dword ptr [ecx + 010h]
or eax, edx
fsub dword ptr [ecx]
mov edx, eax
test dl, 3
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 018h]
je near ptr loc_412e9f
test dl, 1
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
fstp dword ptr [esp + 0Ch]
je short loc_412e3a
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 0Ch]
fchs
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 054h]
fstp st(0)
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_412e3a
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_412e3a
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_412e3a
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp near ptr loc_413055
loc_412e3a:
test dl, 2
je short loc_412e9f
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 054h]
fstp st(0)
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_412e9f
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_412e9f
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_412e9f
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp near ptr loc_413055
loc_412e9f:
test dl, 0Ch
je near ptr loc_412f7e
test dl, 4
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 014h]
fstp dword ptr [esp + 0Ch]
je short loc_412f1b
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 0Ch]
fchs
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 054h]
fstp st(0)
fld dword ptr [esp + 050h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne short loc_412f1b
fld dword ptr [esp + 050h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp short loc_412f1b
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_412f1b
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp near ptr loc_413055
loc_412f1b:
test dl, 8
je short loc_412f7e
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 054h]
fstp st(0)
fld dword ptr [esp + 050h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne short loc_412f7e
fld dword ptr [esp + 050h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp short loc_412f7e
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
jne short loc_412f7e
fld dword ptr [esp + 054h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 5
jnp near ptr loc_413055
loc_412f7e:
test dl, 030h
je near ptr loc_41305d
test dl, 010h
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 018h]
fstp dword ptr [esp + 0Ch]
je short loc_412ff6
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 0Ch]
fchs
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 050h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne short loc_412ff6
fld dword ptr [esp + 050h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp short loc_412ff6
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_412ff6
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jnp short loc_413055
loc_412ff6:
test dl, 020h
je short loc_41305d
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [ecx]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 050h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jne short loc_41305d
fld dword ptr [esp + 050h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jp short loc_41305d
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_41305d
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_41305d
loc_413055:
pop edi
mov al, 1
pop esi
add esp, 044h
ret
loc_41305d:
pop edi
xor al, al
pop esi
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
