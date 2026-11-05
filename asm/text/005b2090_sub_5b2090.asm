.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858c4c:byte
extern unk_8d0f80:byte
extern unk_b6f8ac:byte
extern unk_b6f8b0:byte
extern unk_b6f8b4:byte
public sub_5b2090
public loc_5b20f3
public loc_5b2127
public loc_5b2128
public loc_5b2151
public loc_5b2166
public loc_5b217d
public loc_5b220c
public loc_5b22c4
public loc_5b22fc
.text segment byte public use32 'CODE'
sub_5b2090:
sub esp, 034h
push esi
mov esi, dword ptr [esp + 040h]
fld dword ptr [esi]
push edi
call near ptr __ftol2
mov edi, dword ptr [esp + 04Ch]
mov edx, dword ptr [edi]
fld dword ptr [esi + edx*4]
mov ecx, eax
fsub dword ptr [esi + edx*4 - 028h]
lea eax, [ecx + ecx*4]
fmul dword ptr ds:[unk_858c4c]
fld dword ptr [esi + eax*8 - 024h]
fmul dword ptr ds:[unk_858c4c]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp short loc_5b2128
dec edx
mov eax, 0CCCCCCCDh
mul edx
shr edx, 3
cmp edx, ecx
push ebx
mov bl, 1
jbe short loc_5b20f3
lea edx, [ecx + ecx*4 - 5]
lea eax, [edx + edx*1 + 1]
xor bl, bl
mov dword ptr [edi], eax
loc_5b20f3:
fcom dword ptr ds:[unk_8d0f80]
fnstsw ax
test ah, 041h
jp short loc_5b2127
cmp bl, 1
jne short loc_5b2127
mov eax, dword ptr [edi]
add eax, 0Ah
mov dword ptr [edi], eax
lea edx, [eax - 1]
mov eax, 0CCCCCCCDh
mul edx
shr edx, 3
cmp edx, ecx
jbe short loc_5b2127
lea eax, [ecx + ecx*4 - 5]
lea ecx, [eax + eax*1 + 1]
mov dword ptr [edi], ecx
loc_5b2127:
pop ebx
loc_5b2128:
mov ecx, dword ptr [edi]
fld dword ptr [esi + ecx*4 - 028h]
fmul dword ptr ds:[unk_858c4c]
fsubr dword ptr [esp + 048h]
fdivrp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5b2151
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_5b2166
loc_5b2151:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5b2166
fstp st(0)
fld dword ptr ds:[fZero]
loc_5b2166:
fld dword ptr [esp + 048h]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_5b217d
fstp st(0)
fld dword ptr ds:[fOne]
loc_5b217d:
fld dword ptr [esi + ecx*4 - 024h]
pop edi
fstp dword ptr [esp + 8]
fld dword ptr [esi + ecx*4 - 020h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + ecx*4 - 01Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + ecx*4 + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + ecx*4 + 8]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + ecx*4 + 0Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + ecx*4 - 0Ch]
fst dword ptr [esp + 020h]
fld dword ptr [esi + ecx*4 - 8]
fstp dword ptr [esp + 024h]
fld dword ptr [esi + ecx*4 - 4]
fstp dword ptr [esp + 028h]
fld dword ptr [esi + ecx*4 + 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + ecx*4 + 014h]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + ecx*4 + 018h]
pop esi
fstp dword ptr [esp + 030h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jp short loc_5b220c
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jp short loc_5b220c
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jnp near ptr loc_5b22c4
loc_5b220c:
fld st(0)
mov eax, dword ptr [esp + 038h]
fmul st(0), st(1)
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fld st(0)
fmul st(0), st(1)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fmul st(0), st(1)
fstp dword ptr [esp + 044h]
fmul st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 028h]
fld st(1)
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 02Ch]
fld st(1)
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
jmp short loc_5b22fc
loc_5b22c4:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 038h]
fsub dword ptr [esp + 4]
fmul st(0), st(1)
fadd dword ptr [esp + 4]
fstp dword ptr [eax]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 8]
fmul st(0), st(1)
fadd dword ptr [esp + 8]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 0Ch]
fstp dword ptr [eax + 8]
fstp st(0)
loc_5b22fc:
fld dword ptr ds:[unk_b6f8ac]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr ds:[unk_b6f8b0]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr ds:[unk_b6f8b4]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
