.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel11m_aVerticesE:byte
extern _ZN11CWaterLevel8m_aQuadsE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858b44:byte
extern unk_858f44:byte
extern unk_c215f8:byte
extern unk_c215f9:byte
extern unk_c21b70:byte
extern unk_c22912:byte
public CWaterManager__TestLineAgainstWater
public loc_6e61d5
public loc_6e61e0
public loc_6e6202
public loc_6e620d
public loc_6e622b
public loc_6e6232
public loc_6e6254
public loc_6e625f
public loc_6e627d
public loc_6e6284
public loc_6e62a2
public loc_6e62a9
public loc_6e6320
public loc_6e6332
public loc_6e63a0
public loc_6e64fa
public loc_6e6512
public loc_6e6662
public loc_6e6757
public loc_6e6759
public loc_6e6766
public loc_6e677a
public loc_6e6787
.text segment byte public use32 'CODE'
CWaterManager__TestLineAgainstWater:
fld dword ptr [esp + 0Ch]
sub esp, 088h
fcomp dword ptr [esp + 0A0h]
fnstsw ax
test ah, 5
jp short loc_6e61d5
mov eax, dword ptr [esp + 094h]
mov dword ptr [esp + 4], eax
jmp short loc_6e61e0
loc_6e61d5:
mov ecx, dword ptr [esp + 0A0h]
mov dword ptr [esp + 4], ecx
loc_6e61e0:
fld dword ptr [esp + 090h]
fcomp dword ptr [esp + 09Ch]
fnstsw ax
test ah, 5
jp short loc_6e6202
mov edx, dword ptr [esp + 090h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
jmp short loc_6e620d
loc_6e6202:
mov eax, dword ptr [esp + 09Ch]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
loc_6e620d:
fld dword ptr [esp + 08Ch]
fcomp dword ptr [esp + 098h]
fnstsw ax
test ah, 5
jp short loc_6e622b
fld dword ptr [esp + 08Ch]
jmp short loc_6e6232
loc_6e622b:
fld dword ptr [esp + 098h]
loc_6e6232:
fld dword ptr [esp + 094h]
fcomp dword ptr [esp + 0A0h]
fnstsw ax
test ah, 041h
jne short loc_6e6254
mov ecx, dword ptr [esp + 094h]
mov dword ptr [esp + 8], ecx
jmp short loc_6e625f
loc_6e6254:
mov edx, dword ptr [esp + 0A0h]
mov dword ptr [esp + 8], edx
loc_6e625f:
fld dword ptr [esp + 090h]
fcomp dword ptr [esp + 09Ch]
fnstsw ax
test ah, 041h
jne short loc_6e627d
fld dword ptr [esp + 090h]
jmp short loc_6e6284
loc_6e627d:
fld dword ptr [esp + 09Ch]
loc_6e6284:
fld dword ptr [esp + 08Ch]
fcomp dword ptr [esp + 098h]
fnstsw ax
test ah, 041h
jne short loc_6e62a2
fld dword ptr [esp + 08Ch]
jmp short loc_6e62a9
loc_6e62a2:
fld dword ptr [esp + 098h]
loc_6e62a9:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
push ebx
fmul dword ptr ds:[unk_858f44]
push ebp
push esi
push edi
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
fmul dword ptr ds:[unk_858f44]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
fmul dword ptr ds:[unk_858f44]
mov esi, eax
mov dword ptr [esp + 040h], esi
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
fmul dword ptr ds:[unk_858f44]
mov dword ptr [esp + 020h], eax
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
mov edi, eax
cmp edi, esi
mov dword ptr [esp + 024h], edi
jg near ptr loc_6e677a
mov esi, dword ptr [esp + 0B4h]
lea ebp, [edi + edi*2]
shl ebp, 2
mov edi, edi
loc_6e6320:
mov ebx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov eax, ebx
cmp eax, ecx
jg near ptr loc_6e6766
loc_6e6332:
test ebp, ebp
jl near ptr loc_6e6662
cmp ebp, 090h
jge near ptr loc_6e6662
test ebx, ebx
jl near ptr loc_6e6662
cmp ebx, 0Ch
jge near ptr loc_6e6662
lea ecx, [ebx + ebp*1]
movzx eax, word ptr [ecx*2 + unk_c21b70]
mov ecx, eax
shr ecx, 0Eh
dec ecx
je near ptr loc_6e6512
sub ecx, 2
jne near ptr loc_6e6759
and eax, 03FFFh
test eax, eax
jl near ptr loc_6e6759
test byte ptr [eax*2 + unk_c215f9], 0C0h
lea eax, [eax*2 + unk_c215f8]
je near ptr loc_6e6759
mov edi, eax
jmp short loc_6e63a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6e63a0:
movzx eax, word ptr [eax]
mov ecx, eax
shr ecx, 0Eh
dec ecx
jne near ptr loc_6e64fa
fld dword ptr [esp + 0A4h]
and eax, 03FFFh
fmul dword ptr [esp + 0B0h]
lea edx, [eax + eax*4]
lea edx, [edx*2 + _ZN11CWaterLevel8m_aQuadsE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6e64fa
fld dword ptr [esp + 0A8h]
mov ecx, esi
fsub dword ptr [esp + 09Ch]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 0A0h]
fld dword ptr [esp + 0B0h]
fsub dword ptr [esp + 0A4h]
fstp dword ptr [esp + 088h]
fld dword ptr [esp + 0A4h]
fabs
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 014h]
fdivp st(1), st(0)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 05Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 088h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
fxch st(1)
mov dword ptr [ecx], eax
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fadd dword ptr [esp + 0A4h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 8], eax
movsx eax, word ptr [edx]
lea ecx, [eax + eax*4]
shl ecx, 2
movsx eax, word ptr [ecx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jp short loc_6e64fa
movsx eax, word ptr [edx + 2]
lea eax, [eax + eax*4]
movsx eax, word ptr [eax*4 + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 1
jne short loc_6e64fa
movsx ecx, word ptr [ecx + unk_c22912]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jp short loc_6e64fa
movsx eax, word ptr [edx + 4]
lea edx, [eax + eax*4]
movsx eax, word ptr [edx*4 + unk_c22912]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 1
je near ptr loc_6e6787
loc_6e64fa:
add edi, 2
test byte ptr [edi + 1], 0C0h
mov eax, edi
jne near ptr loc_6e63a0
mov edi, dword ptr [esp + 024h]
jmp near ptr loc_6e6759
loc_6e6512:
fld dword ptr [esp + 0A4h]
and eax, 03FFFh
fmul dword ptr [esp + 0B0h]
lea edx, [eax + eax*4]
lea edx, [edx*2 + _ZN11CWaterLevel8m_aQuadsE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6e6759
fld dword ptr [esp + 0A8h]
mov eax, esi
fsub dword ptr [esp + 09Ch]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 0A0h]
fld dword ptr [esp + 0B0h]
fsub dword ptr [esp + 0A4h]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 0A4h]
fabs
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 014h]
fdivp st(1), st(0)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 050h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 070h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fxch st(1)
mov dword ptr [eax], ecx
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fadd dword ptr [esp + 0A4h]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 8], ecx
movsx eax, word ptr [edx]
lea ecx, [eax + eax*4]
shl ecx, 2
movsx eax, word ptr [ecx + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 041h
jp near ptr loc_6e6759
movsx eax, word ptr [edx + 2]
lea eax, [eax + eax*4]
movsx eax, word ptr [eax*4 + _ZN11CWaterLevel11m_aVerticesE]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 1
jne near ptr loc_6e6759
movsx ecx, word ptr [ecx + unk_c22912]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jp near ptr loc_6e6759
movsx eax, word ptr [edx + 4]
lea edx, [eax + eax*4]
movsx eax, word ptr [edx*4 + unk_c22912]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 1
jmp near ptr loc_6e6757
loc_6e6662:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6e6759
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e6759
fld dword ptr [esp + 0A8h]
mov ecx, esi
fsub dword ptr [esp + 09Ch]
fld dword ptr [esp + 0ACh]
fsub dword ptr [esp + 0A0h]
fld dword ptr [esp + 0B0h]
fsub dword ptr [esp + 0A4h]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 0A4h]
fabs
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 014h]
fdivp st(1), st(0)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 08Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 07Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 08Ch]
fadd dword ptr [esp + 09Ch]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
fxch st(1)
mov dword ptr [ecx], edx
fadd dword ptr [esp + 0A0h]
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
fadd dword ptr [esp + 0A4h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
fld dword ptr [esi]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
cmp edi, eax
jne short loc_6e6759
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858f44]
fadd dword ptr ds:[unk_858b44]
call near ptr __ftol2
cmp ebx, eax
loc_6e6757:
je short loc_6e6787
loc_6e6759:
mov eax, dword ptr [esp + 020h]
inc ebx
cmp ebx, eax
jle near ptr loc_6e6332
loc_6e6766:
mov eax, dword ptr [esp + 040h]
inc edi
add ebp, 0Ch
cmp edi, eax
mov dword ptr [esp + 024h], edi
jle near ptr loc_6e6320
loc_6e677a:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 088h
ret
loc_6e6787:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 088h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
