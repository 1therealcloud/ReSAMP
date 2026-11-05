.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN7CMatrix9SetRotateEfff:near
extern __ftol2:near
extern _rand:near
extern fMinusOne:byte
extern fZero:byte
extern unk_858b14:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_85a6ec:byte
public _ZN11CHandShaker7ProcessEf
public loc_50d99e
public loc_50d9bd
public loc_50d9c8
public loc_50d9e8
public loc_50da08
public loc_50da13
public loc_50da33
public loc_50da53
public loc_50da5e
public loc_50daed
public loc_50db07
public loc_50db1d
public loc_50db5b
public loc_50dc74
public loc_50dcc4
public loc_50dcda
public loc_50dcdc
public loc_50dcee
public loc_50dd05
public loc_50dd07
public loc_50dd1d
public loc_50dd34
public loc_50dd36
.text segment byte public use32 'CODE'
_ZN11CHandShaker7ProcessEf:
sub esp, 034h
push esi
mov esi, ecx
fld dword ptr [esi + 088h]
fsub dword ptr [esi + 084h]
fld dword ptr [esi]
fdiv dword ptr [esi + 0Ch]
fabs
fmul st(0), st(1)
fadd dword ptr [esi + 084h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 4]
fdiv dword ptr [esi + 010h]
fabs
fmul st(0), st(1)
fadd dword ptr [esi + 084h]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 8]
fdiv dword ptr [esi + 014h]
fabs
fmul st(0), st(1)
fadd dword ptr [esi + 084h]
fstp dword ptr [esp + 034h]
fstp st(0)
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50d99e
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50d9bd
loc_50d99e:
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50d9c8
fld dword ptr [esi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50d9c8
loc_50d9bd:
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi + 030h]
fstp dword ptr [esp + 02Ch]
loc_50d9c8:
fld dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50d9e8
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50da08
loc_50d9e8:
fld dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50da13
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50da13
loc_50da08:
fld dword ptr [esp + 030h]
fmul dword ptr [esi + 034h]
fstp dword ptr [esp + 030h]
loc_50da13:
fld dword ptr [esi + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50da33
fld dword ptr [esi + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50da53
loc_50da33:
fld dword ptr [esi + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50da5e
fld dword ptr [esi + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50da5e
loc_50da53:
fld dword ptr [esp + 034h]
fmul dword ptr [esi + 038h]
fstp dword ptr [esp + 034h]
loc_50da5e:
mov eax, dword ptr [esi + 020h]
mov dword ptr [esp + 018h], eax
call near ptr _rand
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 4], ecx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov edx, dword ptr [esi + 018h]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 0Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 4]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
fmul dword ptr [esp + 034h]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50daed
fxch st(2)
fmul dword ptr ds:[fMinusOne]
fxch st(2)
loc_50daed:
fld dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50db07
fxch st(1)
fmul dword ptr ds:[fMinusOne]
fxch st(1)
loc_50db07:
fld dword ptr [esi + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_50db1d
fmul dword ptr ds:[fMinusOne]
loc_50db1d:
fxch st(2)
push edi
fadd dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
fadd dword ptr [esi + 02Ch]
fstp dword ptr [esi + 02Ch]
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
jge short loc_50db5b
fadd dword ptr ds:[unk_858c54]
loc_50db5b:
fmul dword ptr ds:[unk_85a6ec]
fstp dword ptr [esp + 8]
fild dword ptr [esi + 08Ch]
fmul dword ptr [esp + 8]
call near ptr __ftol2
mov edi, eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
dec edi
mov dword ptr [esp + 01Ch], edi
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 01Ch]
call near ptr __ftol2
inc eax
cmp eax, 2
pop edi
jne near ptr loc_50dc74
fld dword ptr [esi + 090h]
mov eax, dword ptr [esi + 090h]
fchs
mov dword ptr [esp + 024h], eax
fstp dword ptr [esp + 010h]
call near ptr _rand
mov ecx, dword ptr [esi + 090h]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 028h]
fld dword ptr [esi + 090h]
fchs
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov edx, dword ptr [esi + 090h]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov dword ptr [esp + 014h], edx
fmul dword ptr ds:[unk_858c7c]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 090h]
fchs
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
fadd dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 0Ch]
fmul dword ptr [esp + 020h]
fadd dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
fmul dword ptr [esp + 028h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [esi + 024h]
fstp dword ptr [esi + 024h]
fadd dword ptr [esi + 028h]
fstp dword ptr [esi + 028h]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 02Ch]
fstp dword ptr [esi + 02Ch]
loc_50dc74:
fld dword ptr [esp + 4]
fmul dword ptr [esi + 024h]
fld dword ptr [esp + 4]
fmul dword ptr [esi + 028h]
fld dword ptr [esp + 4]
fmul dword ptr [esi + 02Ch]
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [esi]
fst dword ptr [esp + 010h]
fstp dword ptr [esi]
fadd dword ptr [esi + 4]
fst dword ptr [esp + 028h]
fst dword ptr [esi + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 8]
fst dword ptr [esp + 0Ch]
fstp dword ptr [esi + 8]
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_50dcc4
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esi], eax
jmp short loc_50dcdc
loc_50dcc4:
fld dword ptr [esi + 0Ch]
fchs
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50dcda
fstp dword ptr [esi]
jmp short loc_50dcdc
loc_50dcda:
fstp st(0)
loc_50dcdc:
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 041h
jne short loc_50dcee
mov ecx, dword ptr [esi + 010h]
mov dword ptr [esi + 4], ecx
jmp short loc_50dd07
loc_50dcee:
fld dword ptr [esi + 010h]
fchs
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50dd05
fstp dword ptr [esi + 4]
jmp short loc_50dd07
loc_50dd05:
fstp st(0)
loc_50dd07:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jne short loc_50dd1d
mov edx, dword ptr [esi + 014h]
mov dword ptr [esi + 8], edx
jmp short loc_50dd36
loc_50dd1d:
fld dword ptr [esi + 014h]
fchs
fld dword ptr [esp + 0Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50dd34
fstp dword ptr [esi + 8]
jmp short loc_50dd36
loc_50dd34:
fstp st(0)
loc_50dd36:
fld dword ptr [esp + 03Ch]
sub esp, 0Ch
fmul dword ptr [esi + 8]
lea ecx, [esi + 03Ch]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 048h]
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [esi]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix9SetRotateEfff
pop esi
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
