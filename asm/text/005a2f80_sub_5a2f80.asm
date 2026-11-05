.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_5a2f80
public loc_5a3060
.text segment byte public use32 'CODE'
sub_5a2f80:
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_5a3060
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 4]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_5a3060
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 028h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 4]
fmulp st(1), st(0)
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 0Ch]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_5a3060
fld dword ptr [esp + 030h]
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr [esp + 4]
fchs
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fchs
fsubp st(1), st(0)
fdiv dword ptr [esp + 038h]
fstp dword ptr [eax]
mov al, 1
ret 03Ch
loc_5a3060:
xor al, al
ret 03Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
