.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_85a994:byte
extern unk_86d2b4:byte
public sub_617080
public loc_61718a
public loc_61718c
.text segment byte public use32 'CODE'
sub_617080:
sub esp, 024h
mov ecx, dword ptr [esp + 028h]
fld dword ptr [ecx + 4]
mov edx, dword ptr [esp + 02Ch]
fld st(0)
fmulp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 8]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fld st(1)
fmul st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [ecx + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx]
fmul dword ptr [ecx + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [ecx + 8]
fmul dword ptr [ecx]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 0Ch]
fmul dword ptr [ecx + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [ecx + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 0Ch]
fmul dword ptr [ecx]
db 0DCh,0C0h ; fadd st(0), st(0)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fsub st(0), st(3)
fstp dword ptr [esp + 020h]
fstp st(0)
fchs
fstp st(1)
fld st(0)
fmul st(0), st(1)
fsubr dword ptr ds:[fOne]
fsqrt
fstp dword ptr [esp + 028h]
fld st(0)
fld dword ptr [esp + 028h]
fpatan
fmul dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_86d2b4]
fstp dword ptr [edx + 4]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 044h
jnp short loc_61718a
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 044h
jnp short loc_61718c
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 020h]
fpatan
fmul dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_86d2b4]
fstp dword ptr [edx]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fxch st(1)
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fpatan
fmul dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_86d2b4]
fstp dword ptr [edx + 8]
add esp, 024h
ret
loc_61718a:
fstp st(0)
loc_61718c:
fld dword ptr [ecx]
fld dword ptr [ecx + 8]
fld st(1)
fmulp st(2), st(0)
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fld st(1)
fmul st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp st(1)
fld dword ptr [ecx + 8]
fmul dword ptr [ecx + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 0Ch]
fmul dword ptr [ecx]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fchs
fxch st(1)
fpatan
fmul dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_86d2b4]
fstp dword ptr [edx]
fld qword ptr ds:[unk_859ef8]
fld qword ptr ds:[unk_85a310]
fpatan
fmul dword ptr ds:[unk_85a994]
fmul dword ptr ds:[unk_86d2b4]
fstp dword ptr [edx + 8]
add esp, 024h
ret
db 090h
.text ends
end
