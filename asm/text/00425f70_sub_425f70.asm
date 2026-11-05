.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
public sub_425f70
public loc_425f84
public loc_425f93
public loc_425f96
public loc_425ff0
public loc_425fff
public loc_426002
public loc_426080
public loc_426090
public loc_4260bf
public loc_4260eb
public loc_426117
public loc_426141
public loc_4261f5
public loc_4261f7
public loc_426210
.text segment byte public use32 'CODE'
sub_425f70:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
sub esp, 040h
test eax, eax
lea ecx, [eax + 030h]
jne short loc_425f84
lea ecx, [edx + 4]
loc_425f84:
test eax, eax
mov ecx, dword ptr [ecx]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
je short loc_425f93
add eax, 030h
jmp short loc_425f96
loc_425f93:
lea eax, [edx + 4]
loc_425f96:
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 048h]
movsx edx, word ptr [edx + 022h]
mov dword ptr [esp + 8], eax
movsx eax, word ptr [ecx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
push esi
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 010h]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [eax + 0Ch]
fld dword ptr [eax + 4]
mov eax, dword ptr [ecx + 014h]
fchs
test eax, eax
fstp dword ptr [esp + 8]
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 010h], esi
lea edx, [eax + 030h]
jne short loc_425ff0
lea edx, [ecx + 4]
loc_425ff0:
test eax, eax
mov edx, dword ptr [edx]
mov dword ptr [esp + 01Ch], edx
je short loc_425fff
add eax, 030h
jmp short loc_426002
loc_425fff:
lea eax, [ecx + 4]
loc_426002:
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 058h]
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr [eax + 4]
mov dword ptr [esp + 014h], 03F800000h
fld dword ptr [esp + 010h]
xor edx, edx
fmul dword ptr [eax]
mov esi, 4
fld st(0)
fadd st(0), st(2)
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fadd dword ptr [esp + 01Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [eax]
mov eax, dword ptr [eax + 4]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], eax
fld dword ptr [esp + 030h]
nop
loc_426080:
cmp edx, 3
db 0Fh,087h,0B8h,00h,00h,00h ; ja 0x426141
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x426210]
dd offset loc_426210
loc_426090:
fstp st(0)
fstp st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + 4]
fld dword ptr [esp + 04Ch]
fmul dword ptr [ecx + 4]
fadd dword ptr [esp + 0Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx]
fsubp st(1), st(0)
jmp near ptr loc_426141
loc_4260bf:
fstp st(0)
fstp st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [ecx]
fadd dword ptr [esp + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [esp + 0Ch]
jmp short loc_426141
loc_4260eb:
fstp st(0)
fstp st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx]
fsubr dword ptr [esp + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 4]
fsubr dword ptr [esp + 0Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx]
fsubp st(1), st(0)
jmp short loc_426141
loc_426117:
fstp st(0)
fstp st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx]
fsubr dword ptr [esp + 4]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 4]
fsubr dword ptr [esp + 0Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [ecx]
faddp st(1), st(0)
loc_426141:
fld st(1)
fadd dword ptr [esp + 050h]
fld st(1)
fadd dword ptr [esp + 054h]
fld st(2)
fsub dword ptr [esp + 024h]
fmul dword ptr [esp + 030h]
fld st(4)
fsub dword ptr [esp + 020h]
fmul st(0), st(6)
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fsub dword ptr [esp + 024h]
fmul dword ptr [esp + 030h]
fxch st(1)
fsub dword ptr [esp + 020h]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4261f7
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4261f7
fld dword ptr [esp + 038h]
fsub st(0), st(2)
fmul dword ptr [esp + 054h]
fld st(4)
fsub st(0), st(2)
fmul dword ptr [esp + 050h]
fsubp st(1), st(0)
fld dword ptr [esp + 020h]
fsub st(0), st(3)
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 024h]
fsub st(0), st(3)
fmul dword ptr [esp + 050h]
fsubp st(1), st(0)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4261f7
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fdivr dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4261f5
fstp dword ptr [esp + 014h]
jmp short loc_4261f7
loc_4261f5:
fstp st(0)
loc_4261f7:
inc edx
dec esi
db 0Fh,085h,081h,0FEh,0FFh,0FFh ; jne 0x426080
fstp st(0)
pop esi
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
add esp, 040h
ret
loc_426210:
dd offset loc_426090
dd offset loc_4260bf
dd offset loc_4260eb
dd offset loc_426117
.text ends
end
