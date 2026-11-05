.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf:near
extern fOne:byte
extern fZero:byte
extern sub_6c28c0:near
extern sub_6c2970:near
extern unk_85eed4:byte
extern unk_8d32c8:byte
extern unk_8d32cc:byte
extern unk_8d3314:byte
extern unk_8d3338:byte
extern unk_8d335c:byte
extern unk_8d3384:byte
public _ZN9cBuoyancy19ProcessBuoyancyBoatEP8CVehiclefP7CVectorS3_b
public loc_6c304f
public loc_6c3052
public loc_6c30d0
public loc_6c30e3
public loc_6c31cf
public loc_6c31d7
public loc_6c31e5
public loc_6c31f2
public loc_6c31f8
public loc_6c31fe
public loc_6c32ea
public loc_6c336f
public loc_6c3371
public loc_6c340b
public loc_6c341e
public loc_6c3430
public loc_6c3440
.text segment byte public use32 'CODE'
_ZN9cBuoyancy19ProcessBuoyancyBoatEP8CVehiclefP7CVectorS3_b:
sub esp, 094h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0A8h]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov esi, ecx
je short loc_6c304f
add eax, 030h
jmp short loc_6c3052
loc_6c304f:
lea eax, [edi + 4]
loc_6c3052:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
mov eax, dword ptr [edi + 040h]
push 0
shr eax, 01Bh
and eax, 0FFFFFF01h
push eax
lea eax, [esi + 064h]
push eax
push ebp
push edx
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
db 0Fh,084h,09Fh,03h,00h,00h ; je 0x6c341e
mov edx, dword ptr [edi + 014h]
lea ecx, [esi + 0Ch]
push edx
call near ptr _ZN7CMatrixaSERKS_
mov eax, dword ptr [esp + 0ACh]
push eax
push edi
mov ecx, esi
call near ptr _ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf
fld dword ptr [esi + 078h]
fsub dword ptr [esi + 084h]
mov ecx, dword ptr [esi + 07Ch]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 030h], 0
fmul dword ptr ds:[unk_85eed4]
mov dword ptr [esp + 03Ch], 3
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 038h]
jmp short loc_6c30d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c30d0:
fld dword ptr [esi + 080h]
mov ebp, dword ptr [esp + 030h]
fst dword ptr [esp + 034h]
mov ebx, 3
loc_6c30e3:
mov edx, dword ptr [esp + 020h]
fstp dword ptr [esp + 044h]
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 050h]
push ecx
mov dword ptr [esp + 048h], edx
lea edx, [esp + 048h]
push edx
lea eax, [esi + 058h]
push eax
mov ecx, esi
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 03F800000h
call near ptr sub_6c28c0
fld dword ptr ds:[unk_8d3384]
fmul dword ptr ds:[fZero]
fld st(0)
fxch st(1)
fstp dword ptr [esp + 06Ch]
fld dword ptr ds:[unk_8d3384]
fstp dword ptr [esp + 070h]
fadd dword ptr [esp + 014h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 018h]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 088h]
fld dword ptr ds:[unk_8d3384]
fadd dword ptr ds:[fOne]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
mov dword ptr [esp + 014h], eax
fmul dword ptr [esp + 010h]
movsx eax, word ptr [edi + 022h]
add eax, 0FFFFFE42h
cmp eax, 095h
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 088h]
mov ecx, dword ptr [esp + 054h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 018h], ecx
fstp dword ptr [esp + 058h]
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 01Ch], edx
db 077h,031h ; ja 0x6c31f2
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6c3440]
dd offset loc_6c3440
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6c3430]
dd offset loc_6c3430
loc_6c31cf:
mov ecx, dword ptr [ebp + unk_8d3314]
jmp short loc_6c31f8
loc_6c31d7:
mov edx, dword ptr [ebp + unk_8d3338]
mov dword ptr ds:[unk_8d32c8], edx
jmp short loc_6c31fe
loc_6c31e5:
mov eax, dword ptr [ebp + unk_8d335c]
mov dword ptr ds:[unk_8d32c8], eax
jmp short loc_6c31fe
loc_6c31f2:
mov ecx, dword ptr [ebp + unk_8d32cc]
loc_6c31f8:
mov dword ptr ds:[unk_8d32c8], ecx
loc_6c31fe:
mov eax, dword ptr [esp + 04Ch]
test eax, eax
je near ptr loc_6c3371
push eax
lea edx, [esp + 044h]
push edx
mov ecx, esi
call near ptr sub_6c2970
fmul dword ptr [esp + 038h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esp + 020h]
fmul dword ptr [esi + 06Ch]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 024h]
fmul st(0), st(1)
push edx
push eax
lea eax, [esp + 094h]
fstp dword ptr [esp + 018h]
push eax
fstp st(0)
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 038h], 0
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 034h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 0A4h]
push ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 024h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edi + 0384h]
mov dword ptr [esp + 02Ch], edx
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fmul dword ptr [eax + 0B0h]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6c32ea
fstp st(0)
fld dword ptr ds:[fZero]
loc_6c32ea:
fmul dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0B4h]
fld st(0)
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov al, byte ptr [esp + 0B8h]
test al, al
jne short loc_6c336f
fld dword ptr [esp + 014h]
lea ecx, [esp + 040h]
fmul st(0), st(1)
push ecx
lea eax, [esi + 0Ch]
push eax
fstp dword ptr [esp + 064h]
lea edx, [esp + 07Ch]
fld dword ptr [esp + 020h]
push edx
fmul st(0), st(1)
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 070h]
fstp st(0)
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 068h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 06Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
jmp short loc_6c3371
loc_6c336f:
fstp st(0)
loc_6c3371:
fld dword ptr [esp + 034h]
add ebp, 0Ch
dec ebx
fadd dword ptr [esi + 0A0h]
fst dword ptr [esp + 034h]
db 0Fh,085h,05Ah,0FDh,0FFh,0FFh ; jne 0x6c30e3
mov ecx, dword ptr [esp + 030h]
fstp st(0)
fld dword ptr [esp + 020h]
mov eax, dword ptr [esp + 03Ch]
fadd dword ptr [esi + 09Ch]
add ecx, 4
dec eax
mov dword ptr [esp + 030h], ecx
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 03Ch], eax
db 0Fh,085h,01Dh,0FDh,0FFh,0FFh ; jne 0x6c30d0
fld dword ptr [esp + 038h]
lea eax, [esi + 0C0h]
fmul dword ptr [esi + 0BCh]
push eax
lea eax, [esi + 0Ch]
push eax
lea ecx, [esp + 07Ch]
fstp dword ptr [esi + 0BCh]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 0BCh]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov al, byte ptr [esi + 0BAh]
add esp, 0Ch
test al, al
je short loc_6c340b
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 094h
ret 014h
loc_6c340b:
mov al, byte ptr [esi + 098h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 094h
ret 014h
loc_6c341e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 094h
ret 014h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c3430:
dd offset loc_6c31e5
dd offset loc_6c31d7
dd offset loc_6c31cf
dd offset loc_6c31f2
loc_6c3440:
db 00h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,01h,01h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,02h,03h,03h,03h,03h,03h,03h,03h,03h,00h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
