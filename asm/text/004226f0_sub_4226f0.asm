.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_4226f0
public loc_42272d
public loc_422735
.text segment byte public use32 'CODE'
sub_4226f0:
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_42272d
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fdivrp st(1), st(0)
jmp short loc_422735
loc_42272d:
fstp st(0)
fld dword ptr ds:[fZero]
loc_422735:
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
fmul st(0), st(1)
fadd dword ptr [esp + 4]
fstp dword ptr [eax]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 8]
fstp dword ptr [ecx]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
