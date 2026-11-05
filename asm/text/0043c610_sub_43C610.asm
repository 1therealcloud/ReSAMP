.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fZero:byte
public _sub_43C610
public loc_43c638
.text segment byte public use32 'CODE'
_sub_43C610:
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_43c638
fstp st(0)
fld dword ptr ds:[fMinusOne]
ret
loc_43c638:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fld dword ptr ds:[fMinusOne]
fdiv st(0), st(2)
fmulp st(1), st(0)
fstp st(1)
ret
db 090h
.text ends
end
