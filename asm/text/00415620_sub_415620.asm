.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_415620
public loc_415664
public loc_415693
.text segment byte public use32 'CODE'
_sub_415620:
sub esp, 0Ch
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr [eax]
fsub dword ptr [ecx]
mov edx, dword ptr [esp + 01Ch]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [edx + 8]
fxch st(2)
fmul dword ptr [edx]
faddp st(2), st(0)
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fst dword ptr [esp + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_415664
xor eax, eax
add esp, 0Ch
ret
loc_415664:
fld dword ptr [edx + 8]
push esi
mov esi, dword ptr [esp + 018h]
fmul dword ptr [esi + 8]
fld dword ptr [edx + 4]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_415693
fstp st(0)
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_415693:
fdivr dword ptr [esp + 024h]
mov eax, 1
fld st(0)
fmul dword ptr [esi]
fld st(1)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr [esi + 8]
pop esi
fstp dword ptr [esp + 8]
fadd dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esp + 4]
fadd dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
add esp, 0Ch
ret
db 090h
.text ends
end
