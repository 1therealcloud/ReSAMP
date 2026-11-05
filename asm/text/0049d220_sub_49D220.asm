.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_49D220
public loc_49d2be
public loc_49d2c1
.text segment byte public use32 'CODE'
_sub_49D220:
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fmul st(0), st(2)
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 8]
fmul st(0), st(3)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 4]
fmul st(0), st(3)
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_49d2be
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fmul st(0), st(2)
fld dword ptr [esp + 4]
fsub dword ptr [esp + 014h]
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fmul st(0), st(3)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 014h]
fmul st(0), st(3)
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_49d2c1
loc_49d2be:
xor al, al
ret
loc_49d2c1:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
