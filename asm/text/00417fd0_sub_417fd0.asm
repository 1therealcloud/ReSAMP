.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public sub_417fd0
public loc_41808a
public loc_4180b1
.text segment byte public use32 'CODE'
sub_417fd0:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [eax]
fsub dword ptr [ecx]
mov edx, dword ptr [esp + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fst dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 020h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 020h]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fmul dword ptr [esp + 01Ch]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 01Ch]
fst dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 4]
fmul st(0), st(3)
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_41808a
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 028h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
add esp, 018h
ret
loc_41808a:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
mov eax, dword ptr [esp + 028h]
jne short loc_4180b1
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
add esp, 018h
ret
loc_4180b1:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [ecx]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 4]
fadd dword ptr [ecx + 8]
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 8]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 8], ecx
add esp, 018h
ret
db 090h
.text ends
end
