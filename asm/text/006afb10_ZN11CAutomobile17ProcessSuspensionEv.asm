.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical20ApplySpringCollisionEfR7CVectorS1_ffRf:near
extern _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_:near
extern _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern __fabs:near
extern fMinusOne:byte
extern fOne:byte
extern unk_858c84:byte
extern unk_858cc8:byte
extern unk_858f9c:byte
extern unk_858fcc:byte
extern unk_870fd0:byte
extern unk_870ff4:byte
extern unk_870ff8:byte
extern unk_871000:byte
extern unk_871258:byte
extern unk_8d3170:byte
extern unk_969152:byte
public _ZN11CAutomobile17ProcessSuspensionEv
public loc_6afbb2
public loc_6afc18
public loc_6afc5e
public loc_6afc94
public loc_6afcf7
public loc_6afd40
public loc_6afd79
public loc_6afddc
public loc_6afe25
public loc_6afe5e
public loc_6afec0
public loc_6afec3
public loc_6afef7
public loc_6aff1b
public loc_6aff40
public loc_6aff6f
public loc_6aff7d
public loc_6affab
public loc_6affe2
public loc_6affea
public loc_6b0006
public loc_6b000e
public loc_6b0054
public loc_6b0082
public loc_6b00c0
public loc_6b015d
public loc_6b01b8
public loc_6b01f0
public loc_6b023d
public loc_6b0284
public loc_6b0319
public loc_6b0376
public loc_6b0382
public loc_6b0423
public loc_6b042b
public loc_6b045d
public loc_6b04ad
public loc_6b04b7
public loc_6b050c
public loc_6b0514
public loc_6b067c
.text segment byte public use32 'CODE'
_ZN11CAutomobile17ProcessSuspensionEv:
sub esp, 0140h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 07D4h]
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 07D8h]
mov edx, dword ptr [esi + 07DCh]
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esi + 07E0h]
mov dword ptr [esp + 05Ch], eax
mov eax, dword ptr [esi + 014h]
add eax, 010h
cmp word ptr [esi + 022h], 01B0h
mov dword ptr [esp + 0B8h], 0
mov dword ptr [esp + 0BCh], 0
mov dword ptr [esp + 0C0h], 0
mov dword ptr [esp + 0C4h], 0
fmul dword ptr [eax + 8]
fld dword ptr [esi + 048h]
push edi
fmul dword ptr [eax + 4]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 014h], 1
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fabs
fstp dword ptr [esp + 074h]
jne short loc_6afbb2
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_6afbb2
mov dword ptr [esp + 014h], 3
loc_6afbb2:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 0D0h], eax
mov dword ptr [esp + 0CCh], edx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 054h]
mov edx, dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_870fd0]
mov dword ptr [esp + 0D4h], edx
fnstsw ax
test ah, 5
jp short loc_6afc5e
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6afc18
lea eax, [esi + 4]
loc_6afc18:
fld dword ptr [esi + 0724h]
fsub dword ptr [eax]
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 0728h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 072Ch]
mov edx, dword ptr [esp + 03Ch]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 07Ch], eax
mov dword ptr [esp + 080h], edx
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 084h], eax
jmp short loc_6afc94
loc_6afc5e:
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 080h], eax
mov dword ptr [esp + 084h], edx
loc_6afc94:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov edx, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 0D8h], eax
mov dword ptr [esp + 0DCh], edx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_870fd0]
mov dword ptr [esp + 0E0h], eax
fnstsw ax
test ah, 5
jp short loc_6afd40
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6afcf7
lea eax, [esi + 4]
loc_6afcf7:
fld dword ptr [esi + 0750h]
fsub dword ptr [eax]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
fld dword ptr [esi + 0754h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 0758h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 088h], edx
mov dword ptr [esp + 08Ch], eax
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 090h], edx
jmp short loc_6afd79
loc_6afd40:
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 088h], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 08Ch], edx
mov dword ptr [esp + 090h], eax
loc_6afd79:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov eax, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 0E8h], eax
mov dword ptr [esp + 0E4h], edx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_870fd0]
mov dword ptr [esp + 0ECh], edx
fnstsw ax
test ah, 5
jp short loc_6afe25
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6afddc
lea eax, [esi + 4]
loc_6afddc:
fld dword ptr [esi + 077Ch]
fsub dword ptr [eax]
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 0780h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 0784h]
mov edx, dword ptr [esp + 03Ch]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 094h], eax
mov dword ptr [esp + 098h], edx
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 09Ch], eax
jmp short loc_6afe5e
loc_6afe25:
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 094h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 098h], eax
mov dword ptr [esp + 09Ch], edx
loc_6afe5e:
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 028h]
mov edx, dword ptr [esp + 030h]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 0F0h], eax
mov dword ptr [esp + 0F4h], edx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 060h]
mov eax, dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_870fd0]
mov dword ptr [esp + 0F8h], eax
fnstsw ax
test ah, 5
jp short loc_6afef7
test ecx, ecx
je short loc_6afec0
add ecx, 030h
jmp short loc_6afec3
loc_6afec0:
lea ecx, [esi + 4]
loc_6afec3:
fld dword ptr [esi + 07A8h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 038h]
fld dword ptr [esi + 07ACh]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 07B0h]
mov edx, dword ptr [esp + 03Ch]
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 038h]
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
jmp short loc_6aff1b
loc_6afef7:
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esp + 020h]
loc_6aff1b:
mov dword ptr [esp + 0A8h], eax
lea eax, [esi + 0734h]
xor edi, edi
mov dword ptr [esp + 0A0h], ecx
mov dword ptr [esp + 0A4h], edx
mov dword ptr [esp + 028h], eax
xor ebx, ebx
mov edi, edi
loc_6aff40:
fld dword ptr [esp + edi*1 + 054h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6b0082
cmp edi, 4
mov ecx, dword ptr [esi + 0384h]
mov edx, dword ptr [ecx + 0C0h]
mov dword ptr [esp + 050h], edx
je short loc_6aff6f
cmp edi, 0Ch
jne short loc_6aff7d
loc_6aff6f:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
loc_6aff7d:
mov eax, dword ptr [esi + 038Ch]
mov ebp, eax
and ebp, 010000h
je short loc_6affab
test eax, 020000h
je short loc_6affab
test al, 8
je short loc_6affab
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 018h
jne short loc_6affab
mov dword ptr [esp + 050h], 03F000000h
loc_6affab:
test eax, 020000h
mov ecx, dword ptr [ecx + 0ACh]
mov dword ptr [esp + 024h], ecx
je short loc_6affea
mov edx, dword ptr [esp + 074h]
push edx
call near ptr __fabs
fcomp dword ptr ds:[unk_858fcc]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_6affea
test ebp, ebp
je short loc_6affe2
fld dword ptr ds:[unk_871000]
jmp short loc_6b0006
loc_6affe2:
fld dword ptr ds:[unk_870ff8]
jmp short loc_6b0006
loc_6affea:
cmp word ptr [esi + 022h], 021Bh
jne short loc_6b000e
fld dword ptr [esi + 0994h]
fabs
fmul dword ptr ds:[unk_858c84]
fadd dword ptr ds:[fOne]
loc_6b0006:
fmul dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
loc_6b000e:
mov al, byte ptr ds:[unk_969152]
test al, al
jne short loc_6b0054
cmp word ptr [esi + 022h], 021Bh
je short loc_6b0054
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 050h]
lea eax, [esp + edi*1 + 0BCh]
push eax
mov eax, dword ptr [esp + edi*1 + 058h]
push ecx
push edx
push eax
mov eax, dword ptr [esp + 034h]
lea ecx, [esp + ebx*1 + 08Ch]
push ecx
lea edx, [esp + ebx*1 + 0E0h]
push edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical23ApplySpringCollisionAltEfR7CVectorS1_ffS1_Rf
jmp short loc_6b0082
loc_6b0054:
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + edi*1 + 054h]
lea ecx, [esp + edi*1 + 0BCh]
push ecx
push edx
push eax
mov eax, dword ptr [esp + 030h]
lea ecx, [esp + ebx*1 + 088h]
push ecx
lea edx, [esp + ebx*1 + 0DCh]
push edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical20ApplySpringCollisionEfR7CVectorS1_ffRf
loc_6b0082:
mov ebp, dword ptr [esp + 028h]
add ebp, 02Ch
add edi, 4
add ebx, 0Ch
cmp edi, 010h
mov dword ptr [esp + 028h], ebp
jl near ptr loc_6aff40
lea eax, [esi + 08F8h]
mov dword ptr [esp + 078h], eax
lea ebp, [esi + 08E8h]
lea eax, [esi + 073Ch]
mov dword ptr [esp + 070h], ebp
mov dword ptr [esp + 028h], eax
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6b00c0:
sub esp, 0Ch
lea ecx, [esp + edi*1 + 088h]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
lea edx, [esp + 0150h]
push edx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
lea ebx, [esp + edi*1 + 0108h]
mov ecx, ebx
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [ebp]
test ecx, ecx
je short loc_6b015d
mov edx, dword ptr [esp + 078h]
mov ebp, dword ptr [edx]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], edx
lea eax, [esp + 0144h]
push eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [ebx]
fsub dword ptr [eax]
mov ebp, dword ptr [esp + 070h]
fstp dword ptr [ebx]
fld dword ptr [esp + edi*1 + 010Ch]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + edi*1 + 010Ch]
fld dword ptr [esp + edi*1 + 0110h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + edi*1 + 0110h]
loc_6b015d:
fld dword ptr [ebp - 0114h]
mov ecx, dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6b01b8
fld dword ptr [ecx]
fcomp dword ptr ds:[unk_858f9c]
fnstsw ax
test ah, 041h
jne short loc_6b01b8
fld dword ptr [ecx - 8]
lea edx, [esp + edi*1 + 0CCh]
fchs
fstp dword ptr [esp + 064h]
mov eax, dword ptr [esp + 064h]
fld dword ptr [ecx - 4]
mov dword ptr [edx], eax
fchs
fstp dword ptr [esp + 068h]
fld dword ptr [ecx]
mov eax, dword ptr [esp + 068h]
fchs
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [edx + 8], eax
loc_6b01b8:
add ecx, 02Ch
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 078h]
add ebp, 4
add edi, 0Ch
add ecx, 0Ch
cmp edi, 030h
mov dword ptr [esp + 070h], ebp
mov dword ptr [esp + 078h], ecx
jl near ptr loc_6b00c0
xor ebx, ebx
xor edi, edi
mov ebp, 020000h
jmp short loc_6b01f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6b01f0:
mov ecx, dword ptr [esi + 0384h]
test dword ptr [esi + 038Ch], ebp
mov edx, dword ptr [ecx + 0B0h]
mov dword ptr [esp + 010h], edx
je short loc_6b023d
fld dword ptr ds:[unk_870ff4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6b023d
mov eax, dword ptr [esp + 074h]
push eax
call near ptr __fabs
fcomp dword ptr ds:[unk_858fcc]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_6b023d
mov ecx, dword ptr ds:[unk_870ff4]
mov dword ptr [esp + 010h], ecx
loc_6b023d:
fld dword ptr [esp + ebx*1 + 054h]
fcomp dword ptr ds:[unk_871258]
fnstsw ax
test ah, 5
jp short loc_6b0284
mov al, byte ptr [esi + 0868h]
test al, al
js short loc_6b0284
lea edx, [esp + edi*1 + 0108h]
push edx
mov edx, dword ptr [esp + ebx*1 + 0C0h]
lea eax, [esp + edi*1 + 080h]
push eax
mov eax, dword ptr [esp + 018h]
lea ecx, [esp + edi*1 + 0D4h]
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical20ApplySpringDampeningEffR7CVectorS1_S1_
loc_6b0284:
add edi, 0Ch
add ebx, 4
cmp edi, 030h
jl near ptr loc_6b01f0
mov edi, dword ptr [esp + 014h]
dec edi
cmp word ptr [esi + 022h], 01B0h
mov dword ptr [esp + 014h], edi
jne near ptr loc_6b0423
test edi, edi
jle near ptr loc_6b042b
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
cmp edi, 2
mov ecx, dword ptr [eax + 02Ch]
mov dword ptr [esp + 070h], ecx
mov dword ptr [esp + 0ACh], 4
mov dword ptr [esp + 0B0h], 7
mov dword ptr [esp + 0B4h], 8
mov dword ptr [esp + 0B8h], 0Bh
jne short loc_6b0319
mov edx, dword ptr [esi + 0618h]
mov eax, dword ptr [esi + 0628h]
mov ecx, dword ptr [esi + 0630h]
mov dword ptr [esp + 054h], edx
mov edx, dword ptr [esi + 0640h]
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 05Ch], ecx
mov dword ptr [esp + 060h], edx
jmp short loc_6b0376
loc_6b0319:
cmp edi, 1
jne near ptr loc_6b0423
mov eax, dword ptr [esi + 061Ch]
mov ecx, dword ptr [esi + 0624h]
mov edx, dword ptr [esi + 0634h]
mov dword ptr [esp + 054h], eax
mov eax, dword ptr [esi + 063Ch]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 0ACh], 5
mov dword ptr [esp + 0B0h], 6
mov dword ptr [esp + 0B4h], 9
mov dword ptr [esp + 0B8h], 0Ah
loc_6b0376:
lea edi, [esp + 07Ch]
lea ebx, [esi + 0888h]
xor ebp, ebp
loc_6b0382:
fld dword ptr [ebx]
mov ecx, dword ptr [esp + 070h]
fmul dword ptr [esp + ebp*1 + 054h]
mov edx, dword ptr [ecx + 010h]
mov eax, dword ptr [esp + ebp*1 + 0ACh]
shl eax, 5
add eax, edx
fchs
fld dword ptr [eax + 4]
mov edx, dword ptr [eax]
fstp dword ptr [esp + 048h]
mov ecx, edx
fadd dword ptr [eax + 8]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esp + 048h]
mov eax, edi
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 014h]
push edi
push eax
lea edx, [esp + 0104h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [ebx - 010h]
fdiv dword ptr [ebx]
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
add ebp, 4
add esp, 0Ch
add edi, 0Ch
add ebx, 4
cmp ebp, 010h
mov dword ptr [ecx + 8], eax
fsubr dword ptr ds:[fOne]
fld dword ptr [esp + ebp*1 + 050h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + ebp*1 + 050h]
fstp st(0)
jl near ptr loc_6b0382
mov edi, dword ptr [esp + 014h]
loc_6b0423:
test edi, edi
jg near ptr loc_6afbb2
loc_6b042b:
mov al, byte ptr [esi + 036h]
mov ecx, dword ptr ds:[unk_8d3170]
shr al, 3
test al, al
mov dword ptr [esp + 010h], 03CA3D70Ah
mov dword ptr [esp + 014h], ecx
je short loc_6b045d
cmp al, 8
je short loc_6b045d
fld dword ptr [esp + 014h]
mov dword ptr [esp + 010h], 03D23D70Ah
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 014h]
loc_6b045d:
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6b067c
mov eax, dword ptr [esi + 07D4h]
mov ecx, 03F800000h
cmp eax, ecx
jne short loc_6b04b7
cmp dword ptr [esi + 07D8h], ecx
jne short loc_6b04b7
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6b04ad
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6b04b7
loc_6b04ad:
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_6b0514
loc_6b04b7:
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_6b067c
cmp dword ptr [esi + 07DCh], ecx
jne near ptr loc_6b067c
cmp dword ptr [esi + 07E0h], ecx
jne near ptr loc_6b067c
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6b050c
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6b067c
loc_6b050c:
mov dword ptr [esp + 010h], 0BF800000h
loc_6b0514:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 044h]
push edx
add eax, 010h
push eax
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 03F800000h
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esi + 014h]
fmul dword ptr [ecx + 4]
add esp, 0Ch
fld dword ptr [esp + 020h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 5
jp near ptr loc_6b067c
fld dword ptr [esp + 014h]
movsx edx, word ptr [esi + 022h]
fmul dword ptr [esi + 090h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
sub esp, 0Ch
fmul dword ptr [esp + 01Ch]
mov eax, esp
sub esp, 0Ch
fld st(0)
fmul dword ptr [ecx + 020h]
fstp dword ptr [esp + 07Ch]
fld st(0)
fmul dword ptr [ecx + 024h]
fstp dword ptr [esp + 080h]
fmul dword ptr [ecx + 028h]
fstp dword ptr [esp + 084h]
fld dword ptr [edx + 0Ch]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [esp + 05Ch]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [esp + 060h]
mov edx, dword ptr [esp + 060h]
fmul dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 064h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 080h]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
mov eax, dword ptr [esi + 014h]
add eax, 010h
push eax
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 0104h]
push edx
mov dword ptr [esp + 070h], 0
mov dword ptr [esp + 074h], 0
mov dword ptr [esp + 078h], 03F800000h
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 08Ch]
fmul dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 050h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
fmul dword ptr [eax + 8]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6b067c:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0140h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
