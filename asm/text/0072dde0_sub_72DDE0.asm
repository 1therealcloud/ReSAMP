.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_72DDE0
public loc_72deb0
public loc_72deb3
.text segment byte public use32 'CODE'
_sub_72DDE0:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fld dword ptr [esp + 8]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 0Ch]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_72deb0
fld dword ptr [esp + 4]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fmulp st(1), st(0)
fld dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_72deb0
fld dword ptr [esp + 4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 020h]
fmulp st(1), st(0)
fld dword ptr [esp + 8]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_72deb0
fld dword ptr [esp + 4]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 028h]
fmulp st(1), st(0)
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 028h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72deb3
loc_72deb0:
xor al, al
ret
loc_72deb3:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
