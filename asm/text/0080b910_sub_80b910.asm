.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_80b910
public loc_80b9f6
.text segment byte public use32 'CODE'
sub_80b910:
sub esp, 020h
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
push esi
mov esi, dword ptr [esp + 028h]
fld dword ptr [ecx + 014h]
fadd dword ptr [edx + 014h]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + 014h], eax
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne near ptr loc_80b9f6
fld dword ptr [edx]
fcomp dword ptr ds:[fZero]
fnstsw ax
and eax, 04100h
jne near ptr loc_80b9f6
fld dword ptr ds:[fOne]
fdiv dword ptr [ecx]
fld dword ptr ds:[fOne]
fdiv dword ptr [edx]
fld dword ptr [ecx + 4]
fmul st(0), st(2)
fld dword ptr [ecx + 8]
fmul st(0), st(3)
fld dword ptr [ecx + 0Ch]
fmul st(0), st(4)
fstp dword ptr [esp + 0Ch]
fld dword ptr [ecx + 010h]
fmul st(0), st(4)
fstp dword ptr [esp + 010h]
fld dword ptr [edx + 4]
fmul st(0), st(3)
fld dword ptr [edx + 8]
fmul st(0), st(4)
fstp dword ptr [esp + 018h]
fld dword ptr [edx + 0Ch]
fmul st(0), st(4)
fstp dword ptr [esp + 01Ch]
fld dword ptr [edx + 010h]
fmul st(0), st(4)
fstp dword ptr [esp + 020h]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 4]
fstp st(1)
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fxch st(4)
fadd st(0), st(5)
fdivp st(4), st(0)
fxch st(3)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esi + 014h]
fstp st(2)
fstp st(1)
fstp st(0)
fstp st(0)
loc_80b9f6:
fld dword ptr [ecx + 4]
fadd dword ptr [edx + 4]
fstp dword ptr [esi + 4]
fld dword ptr [ecx + 8]
fadd dword ptr [edx + 8]
fstp dword ptr [esi + 8]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [edx + 0Ch]
fstp dword ptr [esi + 0Ch]
fld dword ptr [ecx + 010h]
fadd dword ptr [edx + 010h]
fstp dword ptr [esi + 010h]
fld dword ptr [ecx]
fadd dword ptr [edx]
fstp dword ptr [esi]
pop esi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
