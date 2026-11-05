.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
public _ZN11CQuaternion3SetERK11RwMatrixTag
public loc_59c437
public loc_59c48c
public loc_59c4e1
.text segment byte public use32 'CODE'
_ZN11CQuaternion3SetERK11RwMatrixTag:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx + 014h]
fadd dword ptr [edx]
fadd dword ptr [edx + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_59c437
fadd dword ptr ds:[fOne]
fsqrt
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fstp dword ptr [ecx + 0Ch]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [edx + 018h]
fsub dword ptr [edx + 024h]
fmul st(0), st(1)
fstp dword ptr [ecx]
fld dword ptr [edx + 020h]
fsub dword ptr [edx + 8]
fmul st(0), st(1)
fstp dword ptr [ecx + 4]
fld dword ptr [edx + 4]
fsub dword ptr [edx + 010h]
fmul st(0), st(1)
fstp dword ptr [ecx + 8]
fstp st(0)
ret 4
loc_59c437:
fstp st(0)
fld dword ptr [edx]
fsub dword ptr [edx + 014h]
fsub dword ptr [edx + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_59c48c
fadd dword ptr ds:[fOne]
fsqrt
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fstp dword ptr [ecx]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [edx + 010h]
fadd dword ptr [edx + 4]
fmul st(0), st(1)
fstp dword ptr [ecx + 4]
fld dword ptr [edx + 020h]
fadd dword ptr [edx + 8]
fmul st(0), st(1)
fstp dword ptr [ecx + 8]
fld dword ptr [edx + 018h]
fsub dword ptr [edx + 024h]
fmul st(0), st(1)
fstp dword ptr [ecx + 0Ch]
fstp st(0)
ret 4
loc_59c48c:
fstp st(0)
fld dword ptr [edx + 014h]
fsub dword ptr [edx]
fsub dword ptr [edx + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_59c4e1
fadd dword ptr ds:[fOne]
fsqrt
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fstp dword ptr [ecx + 4]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [edx + 020h]
fsub dword ptr [edx + 8]
fmul st(0), st(1)
fstp dword ptr [ecx + 0Ch]
fld dword ptr [edx + 010h]
fsub dword ptr [edx + 4]
fmul st(0), st(1)
fstp dword ptr [ecx]
fld dword ptr [edx + 024h]
fadd dword ptr [edx + 018h]
fmul st(0), st(1)
fstp dword ptr [ecx + 8]
fstp st(0)
ret 4
loc_59c4e1:
fstp st(0)
fld dword ptr [edx + 014h]
fadd dword ptr [edx]
fsubr dword ptr [edx + 028h]
fadd dword ptr ds:[fOne]
fsqrt
fld dword ptr ds:[unk_858b8c]
fmul st(0), st(1)
fstp dword ptr [ecx + 8]
fdivr dword ptr ds:[unk_858b8c]
fld dword ptr [edx + 4]
fsub dword ptr [edx + 010h]
fmul st(0), st(1)
fstp dword ptr [ecx + 0Ch]
fld dword ptr [edx + 020h]
fadd dword ptr [edx + 8]
fmul st(0), st(1)
fstp dword ptr [ecx]
fld dword ptr [edx + 024h]
fadd dword ptr [edx + 018h]
fmul st(0), st(1)
fstp dword ptr [ecx + 4]
fstp st(0)
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
