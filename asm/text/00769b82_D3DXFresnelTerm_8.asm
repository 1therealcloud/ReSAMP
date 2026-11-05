.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b8c:byte
extern unk_877728:byte
public _D3DXFresnelTerm@8
public loc_769b9e
public loc_769c0c
public loc_769c1b
.text segment byte public use32 'CODE'
_D3DXFresnelTerm@8:
push ebp
mov ebp, esp
push ecx
fld dword ptr [ebp + 8]
fcomp dword ptr ds:[unk_877728]
fnstsw ax
test ah, 5
jp short loc_769b9e
fld dword ptr ds:[fOne]
jmp short loc_769c1b
loc_769b9e:
fld dword ptr [ebp + 8]
fmul dword ptr [ebp + 8]
fld1
fsub st(0), st(1)
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ebp + 0Ch]
fsub st(0), st(1)
fabs
fst dword ptr [ebp + 0Ch]
fsqrt
fmul dword ptr [ebp + 8]
fld st(0)
fadd st(0), st(1)
fstp dword ptr [ebp - 4]
fld dword ptr [ebp + 0Ch]
fadd st(0), st(3)
fstp dword ptr [ebp + 8]
fld st(0)
fsub st(0), st(2)
fld st(1)
fadd st(0), st(3)
fdivp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 8]
fsub dword ptr [ebp - 4]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [ebp + 8]
fadd dword ptr [ebp - 4]
fdivp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
fstp st(1)
fld1
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_769c0c
fstp st(0)
fld1
jmp short loc_769c1b
loc_769c0c:
fldz
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_769c1b
fstp st(0)
fldz
loc_769c1b:
leave
ret 8
.text ends
end
