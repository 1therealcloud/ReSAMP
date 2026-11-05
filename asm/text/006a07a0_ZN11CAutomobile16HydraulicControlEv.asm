.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN4CPad12HornJustDownEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN4CPad17GetHydraulicsJumpEv:near
extern _ZN4CPad18GetCarGunLeftRightEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _max_0:near
extern fOne:byte
extern fZero:byte
extern sub_6df3d0:near
extern unk_858628:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858cc8:byte
extern unk_858ee8:byte
extern unk_85a308:byte
extern unk_870fd0:byte
extern unk_870fdc:byte
extern unk_870fe0:byte
extern unk_870fe4:byte
extern unk_870fe8:byte
extern unk_870fec:byte
extern unk_870ff0:byte
extern unk_870ff8:byte
extern unk_870ffc:byte
extern unk_871000:byte
extern unk_871004:byte
extern unk_8d31b0:byte
extern unk_8d31b4:byte
extern unk_8d31b8:byte
extern unk_8d31bc:byte
extern unk_c1cb60:byte
extern unk_c1cb64:byte
extern unk_c1cb68:byte
extern unk_c1cb6c:byte
extern unk_c1cb70:byte
extern unk_c1cb74:byte
extern unk_c1cb78:byte
extern unk_c1cb7c:byte
extern unk_c1cb80:byte
extern unk_c1cb84:byte
extern unk_c1cca4:byte
public _ZN11CAutomobile16HydraulicControlEv
public loc_6a07f0
public loc_6a0820
public loc_6a082d
public loc_6a0884
public loc_6a089a
public loc_6a089c
public loc_6a08a2
public loc_6a08eb
public loc_6a08f1
public loc_6a094f
public loc_6a0963
public loc_6a0982
public loc_6a0984
public loc_6a0a48
public loc_6a0a4a
public loc_6a0ab1
public loc_6a0af6
public loc_6a0b00
public loc_6a0b3c
public loc_6a0bb0
public loc_6a0c71
public loc_6a0cae
public loc_6a0cd0
public loc_6a0d91
public loc_6a0dbf
public loc_6a0e2c
public loc_6a0f0f
public loc_6a0f32
public loc_6a0f60
public loc_6a0f7d
public loc_6a1022
public loc_6a1024
public loc_6a1083
public loc_6a1085
public loc_6a10a3
public loc_6a111b
public loc_6a1140
public loc_6a1149
public loc_6a1180
public loc_6a119d
public loc_6a1242
public loc_6a1244
public loc_6a12a3
public loc_6a12a5
public loc_6a12be
public loc_6a131f
public loc_6a1336
public loc_6a1350
public loc_6a1355
public loc_6a1376
public loc_6a139b
public loc_6a13b8
public loc_6a13bc
public loc_6a13c7
public loc_6a13cf
public loc_6a13e0
public loc_6a140c
public loc_6a1453
public loc_6a1454
.text segment byte public use32 'CODE'
_ZN11CAutomobile16HydraulicControlEv:
sub esp, 060h
push ebp
mov ebp, ecx
movsx eax, word ptr [ebp + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov al, byte ptr [ebp + 036h]
shr al, 3
test al, al
fld dword ptr [edi + 040h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 02Ch], edi
fstp dword ptr [esp + 024h]
je short loc_6a07f0
cmp al, 3
jne near ptr loc_6a1454
cmp byte ptr [ebp + 04A4h], 2
jne near ptr loc_6a1454
mov cl, byte ptr [ebp + 048Bh]
test cl, cl
jl near ptr loc_6a1454
loc_6a07f0:
test dword ptr [ebp + 038Ch], 040000h
jne near ptr loc_6a1454
push ebx
xor ebx, ebx
test al, al
jne short loc_6a082d
mov ecx, dword ptr [ebp + 0460h]
test ecx, ecx
je short loc_6a0820
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6a0820
mov ebx, dword ptr [ebp + 0460h]
loc_6a0820:
mov al, byte ptr ds:[_ZN10CGameLogic9GameStateE]
test al, al
jne near ptr loc_6a1453
loc_6a082d:
mov ecx, ebp
call near ptr sub_6df3d0
test al, al
je near ptr loc_6a1453
movsx eax, byte ptr [ebp + 048Bh]
lea ecx, [eax + eax*2]
shl ecx, 4
push esi
mov esi, dword ptr [ecx + unk_c1cca4]
lea ecx, [eax + eax*4]
shl ecx, 3
fld dword ptr [ecx + unk_c1cb68]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 1
jne near ptr loc_6a0ab1
movsx eax, word ptr [esi]
test eax, eax
mov dword ptr [esp + 038h], 0
jle short loc_6a08a2
mov ecx, dword ptr [esi + 8]
add ecx, 0Ch
mov edx, eax
loc_6a0884:
fld dword ptr [ecx - 4]
fsub dword ptr [ecx]
fcom dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp short loc_6a089a
fstp dword ptr [esp + 038h]
jmp short loc_6a089c
loc_6a089a:
fstp st(0)
loc_6a089c:
add ecx, 014h
dec edx
jne short loc_6a0884
loc_6a08a2:
push 0
lea edx, [esp + 048h]
push edx
push 0
mov ecx, edi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 04Ch]
mov eax, dword ptr [ebp + 0384h]
fld dword ptr [eax + 0B8h]
mov eax, dword ptr [eax + 0BCh]
mov dword ptr [esp + 018h], eax
fsub dword ptr [esp + 018h]
mov eax, dword ptr [ebp + 038Ch]
mov ecx, 010000h
db 085h,0C1h ; test ecx, eax
je short loc_6a08eb
fmul dword ptr ds:[unk_871000]
jmp short loc_6a08f1
loc_6a08eb:
fmul dword ptr ds:[unk_870ff8]
loc_6a08f1:
movsx eax, byte ptr [ebp + 048Bh]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 020h]
lea edx, [eax + eax*4]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fstp dword ptr [edx*8 + unk_c1cb60]
movsx eax, byte ptr [ebp + 048Bh]
fld dword ptr [esp + 018h]
lea eax, [eax + eax*4]
fstp dword ptr [eax*8 + unk_c1cb64]
mov eax, dword ptr [ebp + 038Ch]
db 085h,0C1h ; test ecx, eax
fld dword ptr [esp + 014h]
je short loc_6a094f
fsub dword ptr ds:[unk_871004]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_871004]
jmp short loc_6a0963
loc_6a094f:
fsub dword ptr ds:[unk_870ffc]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_870ffc]
loc_6a0963:
fst dword ptr [esp + 038h]
fld dword ptr ds:[unk_870fec]
fadd st(0), st(2)
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6a0982
fstp dword ptr [esp + 01Ch]
jmp short loc_6a0984
loc_6a0982:
fstp st(0)
loc_6a0984:
movsx eax, byte ptr [ebp + 048Bh]
fld dword ptr [esp + 01Ch]
fsub st(0), st(1)
lea ecx, [eax + eax*4]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fstp dword ptr [ecx*8 + unk_c1cb68]
movsx eax, byte ptr [ebp + 048Bh]
lea edx, [eax + eax*4]
fstp dword ptr [edx*8 + unk_c1cb6c]
movsx eax, byte ptr [ebp + 048Bh]
fld dword ptr ds:[fOne]
lea eax, [eax + eax*4]
fsub dword ptr ds:[unk_870fe4]
fmul dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 014h]
fsub st(0), st(1)
fstp dword ptr [eax*8 + unk_c1cb70]
movsx eax, byte ptr [ebp + 048Bh]
lea ecx, [eax + eax*4]
fadd dword ptr [esp + 018h]
fstp dword ptr [ecx*8 + unk_c1cb74]
movsx eax, byte ptr [ebp + 048Bh]
lea ecx, [eax + eax*4]
fadd dword ptr [esp + 02Ch]
shl ecx, 3
fsub dword ptr ds:[unk_870fe8]
fcom dword ptr [ecx + unk_c1cb74]
fnstsw ax
test ah, 5
jp short loc_6a0a48
fsubr dword ptr [ecx + unk_c1cb74]
fld dword ptr [ecx + unk_c1cb70]
fsub st(0), st(1)
fstp dword ptr [ecx + unk_c1cb70]
movsx eax, byte ptr [ebp + 048Bh]
lea eax, [eax + eax*4]
fld dword ptr [eax*8 + unk_c1cb74]
fsub st(0), st(1)
fstp dword ptr [eax*8 + unk_c1cb74]
loc_6a0a48:
fstp st(0)
loc_6a0a4a:
mov cx, word ptr [ebp + 086Ch]
cmp cx, 014h
mov byte ptr [esp + 013h], 0
jae near ptr loc_6a0b00
fld dword ptr [ebp + 08B0h]
fcomp dword ptr ds:[unk_870fdc]
fnstsw ax
test ah, 041h
jne near ptr loc_6a0b00
fld dword ptr [ebp + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6a0b00
test cx, cx
jne short loc_6a0af6
push 0
push 06Eh
lea ecx, [ebp + 0138h]
mov word ptr [ebp + 086Ch], 014h
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov byte ptr [esp + 013h], 1
jmp near ptr loc_6a0b3c
loc_6a0ab1:
mov edx, dword ptr [ecx + unk_c1cb60]
mov eax, dword ptr [ecx + unk_c1cb64]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
mov edx, dword ptr [ecx + unk_c1cb68]
mov dword ptr [esp + 018h], eax
fsub dword ptr [esp + 018h]
mov eax, dword ptr [ecx + unk_c1cb6c]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 038h], eax
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 024h]
jmp near ptr loc_6a0a4a
loc_6a0af6:
inc ecx
mov word ptr [ebp + 086Ch], cx
jmp short loc_6a0b3c
loc_6a0b00:
test cx, cx
jbe short loc_6a0b3c
cmp cx, 03Dh
jae short loc_6a0b3c
fld dword ptr [ebp + 08B0h]
fcomp dword ptr ds:[unk_870fe0]
fnstsw ax
test ah, 5
jp short loc_6a0b3c
lea eax, [ecx - 1]
test ax, ax
mov word ptr [ebp + 086Ch], ax
jne short loc_6a0b3c
push 0
push 06Fh
lea ecx, [ebp + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6a0b3c:
test ebx, ebx
je near ptr loc_6a0dbf
mov ecx, ebx
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad12HornJustDownEv
test al, al
je near ptr loc_6a0dbf
mov eax, 01F4h
cmp word ptr [ebp + 086Ch], ax
lea edi, [ebp + 07D4h]
sbb ecx, ecx
and ecx, 01B8h
add ecx, 03Ch
xor ebx, ebx
cmp cx, ax
mov word ptr [ebp + 086Ch], cx
lea edx, [esp + 060h]
jb near ptr loc_6a0cae
fld dword ptr [esp + 024h]
mov dword ptr [esp + 030h], edx
fadd dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 028h], 4
fstp dword ptr [esp + 038h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6a0bb0:
fld dword ptr [edi + 0B4h]
mov eax, dword ptr [esi + 010h]
fmul dword ptr [edi]
mov ecx, dword ptr [esp + 030h]
push 0
lea edx, [esp + 048h]
fsubr dword ptr [ebx + eax*1 + 8]
mov eax, dword ptr [esp + 030h]
push edx
push eax
fstp dword ptr [ecx]
mov ecx, dword ptr [esp + 040h]
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esi + 010h]
add ecx, ebx
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 038h]
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 010h]
lea ecx, [ebx + eax*1 + 010h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], edx
fld dword ptr [edi]
fcomp dword ptr ds:[unk_870fd0]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edi + 0A4h], eax
mov dword ptr [edi + 0B4h], ecx
fnstsw ax
test ah, 5
jp short loc_6a0c71
mov edx, dword ptr [esi + 010h]
fld dword ptr [ebx + edx*1 + 8]
mov eax, dword ptr [esp + 030h]
fsub dword ptr [eax]
fdiv dword ptr [esp + 038h]
fst dword ptr [edi]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne short loc_6a0c71
mov ecx, dword ptr ds:[unk_870fd0]
mov dword ptr [edi], ecx
loc_6a0c71:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
inc ecx
add edx, 4
add ebx, 020h
add edi, 4
dec eax
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 028h], eax
jne near ptr loc_6a0bb0
push 0
push 06Dh
lea ecx, [ebp + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
jmp near ptr loc_6a13cf
loc_6a0cae:
fld dword ptr [esp + 020h]
mov dword ptr [esp + 030h], edx
fadd dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 028h], 4
fstp dword ptr [esp + 038h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6a0cd0:
fld dword ptr [edi]
mov eax, dword ptr [esi + 010h]
fmul dword ptr [edi + 0B4h]
mov ecx, dword ptr [esp + 030h]
push 0
lea edx, [esp + 048h]
fsubr dword ptr [eax + ebx*1 + 8]
mov eax, dword ptr [esp + 030h]
push edx
push eax
fstp dword ptr [ecx]
mov ecx, dword ptr [esp + 040h]
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esi + 010h]
add ecx, ebx
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 038h]
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 010h]
lea ecx, [eax + ebx*1 + 010h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
fld dword ptr [edi]
fcomp dword ptr ds:[unk_870fd0]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edi + 0A4h], eax
mov dword ptr [edi + 0B4h], ecx
fnstsw ax
test ah, 5
jp short loc_6a0d91
mov edx, dword ptr [esi + 010h]
fld dword ptr [edx + ebx*1 + 8]
mov eax, dword ptr [esp + 030h]
fsub dword ptr [eax]
fdiv dword ptr [esp + 038h]
fst dword ptr [edi]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne short loc_6a0d91
mov ecx, dword ptr ds:[unk_870fd0]
mov dword ptr [edi], ecx
loc_6a0d91:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
inc ecx
add edx, 4
add ebx, 020h
add edi, 4
dec eax
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 028h], eax
jne near ptr loc_6a0cd0
jmp near ptr loc_6a13b8
loc_6a0dbf:
mov dl, byte ptr [ebp + 036h]
and dl, 0F8h
cmp dl, 018h
mov dword ptr [esp + 050h], 03F800000h
mov dword ptr [esp + 054h], 03F800000h
mov dword ptr [esp + 058h], 03F800000h
mov dword ptr [esp + 05Ch], 03F800000h
mov dword ptr [esp + 028h], 0
jne short loc_6a0e2c
movsx eax, byte ptr [ebp + 048Bh]
lea eax, [eax + eax*4]
shl eax, 3
mov ecx, dword ptr [eax + unk_c1cb78]
mov edx, dword ptr [eax + unk_c1cb7c]
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [eax + unk_c1cb80]
mov dword ptr [esp + 054h], edx
mov edx, dword ptr [eax + unk_c1cb84]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 05Ch], edx
jmp near ptr loc_6a0f0f
loc_6a0e2c:
test ebx, ebx
je near ptr loc_6a0f0f
mov ecx, ebx
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad17GetHydraulicsJumpEv
test al, al
jne near ptr loc_6a0f0f
mov ecx, ebx
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad18GetCarGunLeftRightEv
movsx eax, ax
mov dword ptr [esp + 03Ch], eax
mov ecx, ebx
fild dword ptr [esp + 03Ch]
fstp dword ptr [esp + 030h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
mov dword ptr [esp + 03Ch], ecx
push ecx
fild dword ptr [esp + 040h]
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fsqrt
fmul dword ptr ds:[unk_870ff0]
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 034h]
fxch st(1)
fxch st(2)
fpatan
fadd dword ptr ds:[unk_8d31bc]
fld st(0)
fcos
fmul st(0), st(2)
fstp dword ptr [esp + 040h]
fsin
fmul st(0), st(1)
fstp dword ptr [esp + 034h]
fstp st(0)
fld dword ptr [esp + 040h]
fchs
fstp dword ptr [esp]
push 0
call near ptr _max_0
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 038h]
add esp, 4
fchs
fstp dword ptr [esp]
push 0
call near ptr _max_0
fstp dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 038h]
push edx
push 0
call near ptr _max_0
fstp dword ptr [esp + 068h]
mov eax, dword ptr [esp + 04Ch]
push eax
push 0
call near ptr _max_0
fstp dword ptr [esp + 074h]
add esp, 018h
loc_6a0f0f:
xor ecx, ecx
mov cx, word ptr [ebp + 086Ch]
cmp cx, 01F4h
jb near ptr loc_6a10a3
cmp cx, 01F8h
jae short loc_6a0f32
inc ecx
mov word ptr [ebp + 086Ch], cx
loc_6a0f32:
fld dword ptr [esp + 020h]
xor edi, edi
fsub dword ptr [esp + 024h]
mov dword ptr [esp + 020h], edi
lea ebx, [ebp + 07D4h]
mov dword ptr [esp + 03Ch], 4
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 014h]
mov edi, edi
loc_6a0f60:
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + ecx*4 + 050h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6a0f7d
mov dword ptr [esp + ecx*4 + 050h], 03F800000h
loc_6a0f7d:
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + eax*4 + 050h]
mov ecx, dword ptr [esi + 010h]
push 0
lea edx, [esp + 048h]
fadd dword ptr [esp + 028h]
push edx
push eax
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx + 0B4h]
fmul dword ptr [ebx]
fsubr dword ptr [ecx + edi*1 + 8]
mov ecx, dword ptr [esp + 040h]
fstp dword ptr [esp + eax*4 + 06Ch]
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + eax*4 + 050h]
mov edx, dword ptr [esp + 044h]
fadd dword ptr [esp + 01Ch]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esi + 010h]
fld dword ptr [esp + 030h]
add ecx, edi
fadd dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 04Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 010h]
fld dword ptr [esp + 04Ch]
lea ecx, [eax + edi*1]
fsub dword ptr [ecx + 018h]
fld st(0)
fabs
fld dword ptr [esp + 028h]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6a1022
fstp dword ptr [esp + 028h]
jmp short loc_6a1024
loc_6a1022:
fstp st(0)
loc_6a1024:
mov edx, dword ptr [esp + 044h]
add ecx, 010h
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
fst dword ptr [ebx + 0B4h]
fld dword ptr [ebx]
mov dword ptr [ebx + 0A4h], eax
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a1083
mov ecx, dword ptr [esi + 010h]
fld dword ptr [ecx + edi*1 + 8]
mov edx, dword ptr [esp + 020h]
fsub dword ptr [esp + edx*4 + 060h]
fdivrp st(1), st(0)
fst dword ptr [ebx]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne short loc_6a1085
mov eax, dword ptr ds:[unk_870fd0]
mov dword ptr [ebx], eax
jmp short loc_6a1085
loc_6a1083:
fstp st(0)
loc_6a1085:
inc dword ptr [esp + 020h]
mov eax, dword ptr [esp + 03Ch]
add edi, 020h
add ebx, 4
dec eax
mov dword ptr [esp + 03Ch], eax
jne near ptr loc_6a0f60
jmp near ptr loc_6a12be
loc_6a10a3:
fld dword ptr [esp + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a111b
fld dword ptr [esp + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a111b
fld dword ptr [esp + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a111b
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a111b
test cx, cx
jne short loc_6a1149
movsx eax, byte ptr [ebp + 048Bh]
lea eax, [eax + eax*4]
shl eax, 3
mov ecx, dword ptr [eax + unk_c1cb70]
mov edx, dword ptr [eax + unk_c1cb74]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 020h]
jmp short loc_6a1149
loc_6a111b:
test cx, cx
jne short loc_6a1140
mov dword ptr [esp + 05Ch], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 050h], 0
loc_6a1140:
mov word ptr [ebp + 086Ch], 03Ch
loc_6a1149:
fld dword ptr [esp + 024h]
xor edi, edi
fsub dword ptr [esp + 020h]
mov dword ptr [esp + 024h], edi
lea ebx, [ebp + 07D4h]
mov dword ptr [esp + 03Ch], 4
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
jmp short loc_6a1180
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_6a1180:
mov ecx, dword ptr [esp + 024h]
fld dword ptr [esp + ecx*4 + 050h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6a119d
mov dword ptr [esp + ecx*4 + 050h], 03F800000h
loc_6a119d:
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + eax*4 + 050h]
mov ecx, dword ptr [esi + 010h]
push 0
lea edx, [esp + 048h]
fadd dword ptr [esp + 024h]
push edx
push eax
fstp dword ptr [esp + 03Ch]
fld dword ptr [ebx + 0B4h]
fmul dword ptr [ebx]
fsubr dword ptr [edi + ecx*1 + 8]
mov ecx, dword ptr [esp + 040h]
fstp dword ptr [esp + eax*4 + 06Ch]
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + eax*4 + 050h]
mov edx, dword ptr [esp + 044h]
fadd dword ptr [esp + 014h]
fadd dword ptr [esp + 04Ch]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esi + 010h]
fld dword ptr [esp + 030h]
add ecx, edi
fadd dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 8], edx
fld dword ptr [esp + 04Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 010h]
fld dword ptr [esp + 04Ch]
lea ecx, [edi + eax*1]
fsub dword ptr [ecx + 018h]
fld st(0)
fabs
fld dword ptr [esp + 028h]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6a1242
fstp dword ptr [esp + 028h]
jmp short loc_6a1244
loc_6a1242:
fstp st(0)
loc_6a1244:
mov edx, dword ptr [esp + 044h]
add ecx, 010h
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
fst dword ptr [ebx + 0B4h]
fld dword ptr [ebx]
mov dword ptr [ebx + 0A4h], eax
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp short loc_6a12a3
mov ecx, dword ptr [esi + 010h]
fld dword ptr [edi + ecx*1 + 8]
mov edx, dword ptr [esp + 024h]
fsub dword ptr [esp + edx*4 + 060h]
fdivrp st(1), st(0)
fst dword ptr [ebx]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 041h
jne short loc_6a12a5
mov eax, dword ptr ds:[unk_870fd0]
mov dword ptr [ebx], eax
jmp short loc_6a12a5
loc_6a12a3:
fstp st(0)
loc_6a12a5:
inc dword ptr [esp + 024h]
mov eax, dword ptr [esp + 03Ch]
add edi, 020h
add ebx, 4
dec eax
mov dword ptr [esp + 03Ch], eax
jne near ptr loc_6a1180
loc_6a12be:
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 018h]
fst dword ptr [esp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6a13c7
fld dword ptr [esp + 028h]
fdiv dword ptr [esp + 038h]
fabs
fcomp qword ptr ds:[unk_85a308]
fnstsw ax
test ah, 041h
jne near ptr loc_6a13c7
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
fdiv dword ptr [esp + 038h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6a131f
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_6a1350
loc_6a131f:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6a1336
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_6a1350
loc_6a1336:
fcom dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 5
jnp short loc_6a1350
fcom dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 041h
jne short loc_6a1355
loc_6a1350:
mov byte ptr [esp + 013h], 1
loc_6a1355:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d31b8]
fsubr dword ptr ds:[unk_858b8c]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6a1376
fstp st(0)
jmp short loc_6a13b8
loc_6a1376:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d31b4]
fadd dword ptr ds:[unk_858b8c]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6a139b
push 0
fstp st(0)
push 06Dh
jmp short loc_6a13bc
loc_6a139b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d31b0]
fadd dword ptr ds:[unk_858b8c]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6a13c7
loc_6a13b8:
push 0
push 06Bh
loc_6a13bc:
lea ecx, [ebp + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6a13c7:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_6a140c
loc_6a13cf:
lea eax, [ebp + 0888h]
mov ecx, 4
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6a13e0:
fld dword ptr [eax - 010h]
add eax, 4
dec ecx
fdiv dword ptr [eax - 4]
fsubr dword ptr ds:[fOne]
fld dword ptr [eax - 0B8h]
fsub st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [eax - 0A8h]
fstp st(0)
jne short loc_6a13e0
loc_6a140c:
movsx eax, byte ptr [ebp + 048Bh]
lea edx, [eax + eax*4]
xor ecx, ecx
mov dword ptr [edx*8 + unk_c1cb78], ecx
movsx eax, byte ptr [ebp + 048Bh]
lea eax, [eax + eax*4]
mov dword ptr [eax*8 + unk_c1cb7c], ecx
movsx eax, byte ptr [ebp + 048Bh]
lea edx, [eax + eax*4]
mov dword ptr [edx*8 + unk_c1cb80], ecx
movsx eax, byte ptr [ebp + 048Bh]
lea eax, [eax + eax*4]
mov dword ptr [eax*8 + unk_c1cb84], ecx
pop esi
loc_6a1453:
pop ebx
loc_6a1454:
pop edi
pop ebp
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
