.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
public loc_413956
public loc_413959
.text segment byte public use32 'CODE'
_ZN10CCollision23Test2DLineAgainst2DLineEffffffff:
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fld st(1)
fadd dword ptr [esp + 01Ch]
fmul dword ptr [esp + 010h]
fld st(1)
fadd dword ptr [esp + 020h]
fmul dword ptr [esp + 0Ch]
fsubp st(1), st(0)
fxch st(2)
fmul dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 0Ch]
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_413956
fld dword ptr [esp + 4]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fld st(1)
fadd dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
fld st(1)
fadd dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fxch st(2)
fmul dword ptr [esp + 020h]
fxch st(1)
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_413959
loc_413956:
xor al, al
ret
loc_413959:
mov al, 1
ret
db 090h,090h,090h,090h
.text ends
end
