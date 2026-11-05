.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandShaker5ResetEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern __ftol2:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern gHandShaker:byte
extern sub_50dd70:near
extern sub_50e090:near
extern sub_50e180:near
extern sub_517130:near
extern sub_517400:near
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_859070:byte
extern unk_8595ec:byte
extern unk_85a994:byte
extern unk_8cc488:byte
extern unk_8ccb9c:byte
extern unk_8ccba0:byte
extern unk_8ccba4:byte
extern unk_8ccba8:byte
extern unk_8ccd20:byte
extern unk_8ccd24:byte
extern unk_8ccd28:byte
extern unk_b6ec70:byte
extern unk_b6f059:byte
extern unk_b6fec0:byte
extern unk_b70058:byte
extern unk_b7005c:byte
extern unk_b70060:byte
extern unk_b70064:byte
public _ZN4CCam23Process_DW_HeliChaseCamEb
public loc_51a81f
public loc_51a8a0
public loc_51a9ac
public loc_51a9b8
public loc_51ab03
public loc_51ab0f
public loc_51ab41
public loc_51ab48
public loc_51ab57
public loc_51ab85
public loc_51acda
public loc_51ad2f
public loc_51ad9b
public loc_51adb0
public loc_51add3
public loc_51ae2c
public loc_51ae3c
public loc_51ae68
public loc_51ae6d
public loc_51aef7
public loc_51af9d
public loc_51afc7
public loc_51afdc
public loc_51b004
public loc_51b044
public loc_51b04e
public loc_51b07d
public loc_51b092
public loc_51b0c7
.text segment byte public use32 'CODE'
_ZN4CCam23Process_DW_HeliChaseCamEb:
sub esp, 0ECh
push ebx
push ebp
push esi
mov ebx, ecx
push edi
mov dword ptr [esp + 018h], ebx
mov byte ptr ds:[unk_b6f059], 0
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[fZero]
call near ptr __ftol2
imul eax, eax, 09Ch
mov esi, offset unk_b6fec0
sub esi, eax
mov eax, dword ptr [ebx + 021Ch]
test eax, eax
je near ptr loc_51ab48
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
jne near ptr loc_51ab48
lea ecx, [esp + 0BCh]
push ecx
lea edx, [esp + 048h]
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 064h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 098h]
push ecx
lea edx, [esp + 0A8h]
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 098h]
push eax
mov ecx, ebx
call near ptr sub_517130
mov ecx, dword ptr ds:[unk_8cc488]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, 038h
cmp ecx, eax
mov dword ptr [esp + 044h], edi
jne short loc_51a81f
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov edx, dword ptr ds:[unk_8ccb9c]
dec ecx
cmp edx, ecx
jae near ptr loc_51ab85
loc_51a81f:
mov edx, dword ptr ds:[unk_8ccba8]
add edx, edi
mov ecx, esi
mov byte ptr ds:[unk_b6ec70], 0
mov dword ptr ds:[unk_8cc488], eax
mov dword ptr ds:[unk_8ccba0], edi
mov dword ptr ds:[unk_8ccba4], edx
call near ptr sub_50e180
fld dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 048h]
fsub dword ptr [esi + 030h]
mov eax, dword ptr [esi + 060h]
mov dword ptr [esi + 044h], ecx
mov ecx, esi
fstp dword ptr [esi + 07Ch]
mov byte ptr [esi + 040h], 0
mov byte ptr [esi + 05Ch], 0
mov byte ptr [esi + 080h], 0
mov byte ptr [esi + 081h], 0
mov dword ptr [esi + 064h], eax
mov byte ptr [esi + 088h], 0
call near ptr sub_50e090
mov ecx, offset gHandShaker
call near ptr _ZN11CHandShaker5ResetEv
mov eax, dword ptr [esi + 058h]
xor ebp, ebp
test eax, eax
jle near ptr loc_51ab0f
lea edi, [esi + 0Ch]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_51a8a0:
fld dword ptr [esi + 01Ch]
mov edx, edi
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 0A8h]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 0ACh]
fld dword ptr [esp + 01Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx], eax
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 0A8h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 04Ch]
fsub dword ptr [esp + 0ACh]
mov dword ptr [edx + 4], ecx
mov ecx, esi
fstp dword ptr [esp + 050h]
fld dword ptr [esi + 018h]
mov eax, dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
mov dword ptr [edx + 8], eax
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 0A0h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 060h]
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx], edx
fstp st(0)
fld dword ptr [esp + 09Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 064h]
fadd dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 068h]
fld dword ptr [esi + 014h]
mov edx, dword ptr [esp + 068h]
fadd dword ptr [esi + 020h]
mov dword ptr [ecx + 8], edx
fstp dword ptr [esi + 014h]
fld dword ptr [esi + 020h]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
call near ptr _rand
cmp eax, 03FFFh
setl bl
call near ptr _rand
fld dword ptr ds:[fOne]
cmp eax, 03FFFh
setl al
test bl, bl
mov dword ptr [esp + 010h], 03F800000h
je short loc_51a9ac
mov dword ptr [esp + 010h], 0BF800000h
loc_51a9ac:
test al, al
je short loc_51a9b8
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_51a9b8:
fld dword ptr [esi + 024h]
push 0
fld dword ptr [esp + 084h]
push 0
fmul st(0), st(1)
push 0
fld dword ptr [esp + 090h]
push 0
fmul st(0), st(2)
push 1
push 1
push 0
fstp dword ptr [esp + 0D0h]
fxch st(1)
mov ecx, edi
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 0D4h]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 0D0h]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 0D4h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 094h]
fxch st(1)
fadd dword ptr [edi]
fstp dword ptr [edi]
fadd dword ptr [edi + 4]
fstp dword ptr [edi + 4]
fld dword ptr [esp + 094h]
fadd dword ptr [edi + 8]
fstp dword ptr [edi + 8]
mov eax, dword ptr [esi + 078h]
fld dword ptr [esi + 024h]
push eax
fld dword ptr [esp + 0A0h]
mov eax, dword ptr [ecx]
fmul st(0), st(1)
sub esp, 0Ch
fld dword ptr [esp + 0B0h]
mov edx, esp
fmul st(0), st(2)
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fstp dword ptr [esp + 0BCh]
fxch st(1)
mov dword ptr [edx + 4], eax
fmul dword ptr ds:[fZero]
mov dword ptr [edx + 8], ecx
fstp dword ptr [esp + 0C0h]
fmul st(0), st(1)
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 0BCh]
fmul st(0), st(1)
fstp dword ptr [esp + 084h]
fmul dword ptr [esp + 0C0h]
fld dword ptr [esp + 080h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [esp + 084h]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne short loc_51ab03
mov edx, dword ptr [esp + 06Ch]
push eax
push eax
push eax
push eax
push eax
push eax
push 1
push 1
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 0F4h]
push ecx
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edx
lea edx, [esp + 044h]
push edi
push edx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
neg al
sbb al, al
inc al
mov byte ptr [esp + 037h], al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
jne short loc_51ab57
loc_51ab03:
mov eax, dword ptr [esi + 058h]
inc ebp
cmp ebp, eax
jl near ptr loc_51a8a0
loc_51ab0f:
fld dword ptr [esi + 02Ch]
mov eax, dword ptr [esi + 060h]
fsub dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 048h]
mov byte ptr [esi + 040h], 0
mov byte ptr [esi + 05Ch], 0
fstp dword ptr [esi + 07Ch]
mov byte ptr [esi + 080h], 0
mov byte ptr [esi + 081h], 0
mov dword ptr [esi + 064h], eax
mov dword ptr [esi + 044h], ecx
mov byte ptr [esi + 088h], 0
loc_51ab41:
mov byte ptr ds:[unk_b6ec70], 1
loc_51ab48:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0ECh
ret 4
loc_51ab57:
call near ptr _rand
cmp eax, 03FFFh
setl al
mov byte ptr [esi + 081h], al
call near ptr _rand
mov ebx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 044h]
cmp eax, 03FFFh
setl al
mov byte ptr [esi + 088h], al
loc_51ab85:
mov al, byte ptr ds:[unk_b6ec70]
test al, al
jne short loc_51ab48
mov eax, dword ptr ds:[unk_8ccba0]
mov ecx, dword ptr ds:[unk_8ccba4]
mov edx, edi
sub edx, eax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
sub ecx, eax
mov dword ptr [esp + 018h], ecx
fidiv dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
fld dword ptr [esi]
fsub dword ptr [esi + 0Ch]
fmul dword ptr [esp + 010h]
fadd dword ptr [esi + 0Ch]
fstp dword ptr [esp + 048h]
fld dword ptr [esi + 4]
mov edx, dword ptr [esp + 048h]
fsub dword ptr [esi + 010h]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esi + 034h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esi + 010h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esi + 8]
mov eax, dword ptr [esp + 04Ch]
fsub dword ptr [esi + 014h]
mov dword ptr [esp + 03Ch], eax
fmul dword ptr [esp + 010h]
fadd dword ptr [esi + 014h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 050h]
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 040h], ecx
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fstp dword ptr [esp + 078h]
fxch st(1)
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 054h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 054h]
fxch st(1)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 058h]
fadd dword ptr [esp + 030h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 048h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 04Ch]
fst dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fsqrt
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fcomp dword ptr [esi + 074h]
fnstsw ax
test ah, 5
jp short loc_51acda
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 074h]
fsubr dword ptr [esp + 01Ch]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esi + 074h]
fsubr dword ptr [esp + 020h]
fstp dword ptr [esp + 03Ch]
loc_51acda:
fld dword ptr [esi + 030h]
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 028h]
fnstsw ax
test ah, 5
jp short loc_51ad2f
mov al, byte ptr [esi + 081h]
test al, al
jne short loc_51ad2f
fstp st(0)
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 028h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 030h]
fsub dword ptr [esi + 02Ch]
fmulp st(1), st(0)
fadd dword ptr [esi + 02Ch]
loc_51ad2f:
fld dword ptr ds:[fZero]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esp + 018h]
fcomp dword ptr [esi + 068h]
fnstsw ax
test ah, 041h
jne short loc_51add3
fstp st(0)
fld dword ptr [esp + 018h]
fsub dword ptr [esi + 068h]
fld dword ptr [esi + 06Ch]
fsub dword ptr [esi + 068h]
fdivp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_51ad9b
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_51adb0
loc_51ad9b:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_51adb0
fstp st(0)
fld dword ptr ds:[fOne]
loc_51adb0:
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr [esi + 070h]
loc_51add3:
mov al, byte ptr [esi + 05Ch]
fxch st(1)
test al, al
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 038h]
fstp dword ptr [esp + 018h]
jne short loc_51ae2c
mov eax, dword ptr ds:[unk_8ccd28]
push 0
push 0
push 0
push 0
push 1
push 1
push 0
push eax
mov eax, dword ptr [esp + 058h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je near ptr loc_51aef7
mov ecx, dword ptr [esp + 040h]
loc_51ae2c:
test byte ptr ds:[unk_b70064], 1
jne short loc_51ae3c
or dword ptr ds:[unk_b70064], 1
loc_51ae3c:
mov al, byte ptr [esi + 05Ch]
test al, al
jne short loc_51ae68
mov edx, dword ptr [esp + 038h]
mov dword ptr ds:[unk_b70058], edx
mov edx, dword ptr [esp + 03Ch]
mov byte ptr [esi + 05Ch], 1
mov eax, 064h
mov dword ptr ds:[unk_b7005c], edx
mov dword ptr ds:[unk_b70060], ecx
jmp short loc_51ae6d
loc_51ae68:
mov eax, dword ptr ds:[unk_8ccd24]
loc_51ae6d:
mov ecx, eax
dec eax
test ecx, ecx
mov dword ptr ds:[unk_8ccd24], eax
jl near ptr loc_51ab41
fld dword ptr [esp + 038h]
fsub dword ptr ds:[unk_b70058]
fld dword ptr [esp + 03Ch]
fsub dword ptr ds:[unk_b7005c]
fld dword ptr [esp + 040h]
fsub dword ptr ds:[unk_b70060]
fstp dword ptr [esp + 078h]
fxch st(1)
fmul dword ptr ds:[unk_8ccd20]
fstp dword ptr [esp + 054h]
fmul dword ptr ds:[unk_8ccd20]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_8ccd20]
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_b70058]
fstp dword ptr [esp + 060h]
mov edx, dword ptr [esp + 060h]
fxch st(1)
mov dword ptr [esp + 038h], edx
fadd dword ptr ds:[unk_b7005c]
fstp dword ptr [esp + 064h]
mov eax, dword ptr [esp + 064h]
fadd dword ptr ds:[unk_b70060]
mov dword ptr [esp + 03Ch], eax
fstp dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esp + 040h], ecx
loc_51aef7:
mov al, byte ptr [esi + 040h]
test al, al
jne near ptr loc_51afdc
mov edx, dword ptr [esp + 06Ch]
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 1
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 0F4h]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edx
push ecx
lea edx, [esp + 060h]
push edx
lea eax, [esp + 048h]
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
neg al
sbb al, al
inc al
mov byte ptr [esp + 037h], al
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
jne short loc_51afc7
mov al, byte ptr [esi + 088h]
test al, al
mov byte ptr [esi + 080h], 1
jne short loc_51af9d
mov eax, dword ptr [esi + 060h]
mov ecx, dword ptr [esi + 064h]
cdq
and edx, 3
add eax, edx
sar eax, 2
cmp ecx, eax
jge short loc_51af9d
mov edx, dword ptr [esi + 098h]
mov ecx, dword ptr [esp + 014h]
add edx, edi
mov dword ptr [esi + 084h], ecx
mov byte ptr [esi + 088h], 1
mov dword ptr [esi + 08Ch], edi
mov dword ptr [esi + 090h], edx
loc_51af9d:
mov eax, dword ptr [esi + 064h]
test eax, eax
lea ecx, [eax - 1]
mov dword ptr [esi + 064h], ecx
jne short loc_51b004
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
lea edx, [esi + 04Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov byte ptr [esi + 040h], 1
jmp short loc_51b004
loc_51afc7:
mov ebp, dword ptr [esi + 064h]
mov eax, dword ptr [esi + 060h]
inc ebp
mov ecx, ebp
cmp ecx, eax
mov dword ptr [esi + 064h], ebp
jle short loc_51b004
mov dword ptr [esi + 064h], eax
jmp short loc_51b004
loc_51afdc:
lea ecx, [esi + 04Ch]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esi + 044h]
test eax, eax
mov dword ptr [esp + 01Ch], edx
lea edx, [eax - 1]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esi + 044h], edx
je near ptr loc_51ab41
loc_51b004:
mov al, byte ptr [esi + 088h]
test al, al
jne short loc_51b04e
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 094h]
fnstsw ax
test ah, 1
jne short loc_51b044
mov ecx, dword ptr [esi + 098h]
mov eax, dword ptr [esp + 014h]
add ecx, edi
mov dword ptr [esi + 084h], eax
mov byte ptr [esi + 088h], 1
mov dword ptr [esi + 08Ch], edi
mov dword ptr [esi + 090h], ecx
loc_51b044:
mov al, byte ptr [esi + 088h]
test al, al
je short loc_51b0c7
loc_51b04e:
fild dword ptr [esi + 08Ch]
fild dword ptr [esp + 044h]
fsub st(0), st(1)
fild dword ptr [esi + 090h]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_51b07d
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_51b092
loc_51b07d:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_51b092
fstp st(0)
fld dword ptr ds:[fOne]
loc_51b092:
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 02Ch]
fsub dword ptr [esi + 084h]
fmulp st(1), st(0)
fadd dword ptr [esi + 084h]
fstp dword ptr [esp + 014h]
loc_51b0c7:
mov edx, dword ptr [esp + 010h]
push 0
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 044h]
push ecx
push 014h
mov ecx, ebx
call near ptr sub_517400
test al, al
jne near ptr loc_51ab41
fld dword ptr [esi + 03Ch]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
push 03F800000h
push ecx
fstp dword ptr [esp]
push edx
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
mov ecx, ebx
call near ptr sub_50dd70
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0ECh
ret 4
db 090h
.text ends
end
