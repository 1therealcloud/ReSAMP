.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN4CPad15GetCarGunUpDownEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix10SetRotateXEf:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle18m_aSpecialColModelE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_6a1460:near
extern _max:near
extern _max_0:near
extern dummy_536E90:near
extern fZero:byte
extern sub_411590:near
extern sub_411660:near
extern sub_6df3d0:near
extern unk_85862c:byte
extern unk_858b88:byte
extern unk_859004:byte
extern unk_871008:byte
extern unk_87100c:byte
extern unk_871010:byte
extern unk_871014:byte
extern unk_871018:byte
extern unk_87101c:byte
extern unk_8d314c:byte
extern unk_8d33a8:byte
extern unk_8d33c0:byte
public _ZN11CAutomobile21UpdateMovingCollisionEf
public loc_6a14b4
public loc_6a14c2
public loc_6a1523
public loc_6a155c
public loc_6a15f0
public loc_6a1606
public loc_6a1648
public loc_6a1688
public loc_6a1691
public loc_6a16d2
public loc_6a170d
public loc_6a1724
public loc_6a172b
public loc_6a1769
public loc_6a179c
public loc_6a17ef
public loc_6a1845
public loc_6a186d
public loc_6a18c6
public loc_6a18d2
public loc_6a18f0
public loc_6a19d3
public loc_6a19ea
public loc_6a1ac4
public loc_6a1adb
public loc_6a1ba9
public loc_6a1bc0
public loc_6a1bcd
public loc_6a1be0
public loc_6a1c01
public loc_6a1c11
public loc_6a1cb4
public loc_6a1ccf
public loc_6a1cd1
public loc_6a1ce0
public loc_6a1d21
public loc_6a1d54
public loc_6a1d75
public loc_6a1db2
public loc_6a1e3f
public loc_6a1e9c
public loc_6a1e9f
public loc_6a1eab
public loc_6a1ead
.text segment byte public use32 'CODE'
_ZN11CAutomobile21UpdateMovingCollisionEf:
push -1
push offset _eh_handler_6a1460
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0E0h
push ebp
push esi
push edi
mov edi, ecx
mov cx, word ptr [edi + 022h]
xor esi, esi
cmp cx, 01BBh
mov dword ptr [esp + 010h], esi
je short loc_6a14b4
cmp cx, 01E6h
je short loc_6a14b4
cmp cx, 0196h
je short loc_6a14b4
cmp cx, 020Ch
je short loc_6a14b4
cmp cx, 0250h
je short loc_6a14b4
cmp cx, 0212h
jne short loc_6a14c2
loc_6a14b4:
mov ax, word ptr [edi + 086Ch]
mov word ptr [edi + 086Eh], ax
loc_6a14c2:
test byte ptr [edi + 036h], 0F8h
je short loc_6a1523
cmp byte ptr [edi + 04A4h], 2
jne near ptr loc_6a1eab
fld dword ptr [esp + 0FCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_6a1eab
cmp cx, 01BBh
je short loc_6a155c
cmp cx, 01E6h
je short loc_6a155c
cmp cx, 0196h
je short loc_6a155c
cmp cx, 020Ch
je short loc_6a155c
cmp cx, 0250h
je short loc_6a155c
cmp cx, 0220h
je short loc_6a155c
cmp cx, 0212h
je short loc_6a155c
jmp near ptr loc_6a1eab
loc_6a1523:
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je near ptr loc_6a1eab
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6a1eab
mov al, byte ptr ds:[_ZN10CGameLogic9GameStateE]
test al, al
jne near ptr loc_6a1eab
mov ecx, dword ptr [edi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov esi, eax
mov dword ptr [esp + 010h], esi
loc_6a155c:
mov ax, word ptr [edi + 022h]
cmp ax, 020Ch
je near ptr loc_6a1d75
cmp ax, 0220h
je near ptr loc_6a1d75
movsx ecx, ax
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ebp, dword ptr [eax + 02Ch]
mov ecx, edi
mov dword ptr [esp + 014h], eax
call near ptr sub_6df3d0
test al, al
je near ptr loc_6a1eab
movsx eax, byte ptr [edi + 048Bh]
fld dword ptr [esp + 0FCh]
fcomp dword ptr ds:[fZero]
lea eax, [eax + eax*2]
shl eax, 4
add eax, offset _ZN8CVehicle18m_aSpecialColModelE
mov esi, dword ptr [eax + 02Ch]
mov dword ptr [esp + 040h], eax
push ebx
fnstsw ax
xor bl, bl
test ah, 1
je short loc_6a1606
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_6a15f0
mov ecx, eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx edx, ax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fabs
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
je short loc_6a1606
loc_6a15f0:
mov ax, word ptr [edi + 086Ch]
mov word ptr [edi + 086Eh], ax
mov al, bl
pop ebx
jmp near ptr loc_6a1ead
loc_6a1606:
fld dword ptr [esp + 0100h]
mov cx, word ptr [edi + 086Ch]
fcomp dword ptr ds:[fZero]
mov word ptr [edi + 086Eh], cx
fnstsw ax
test ah, 1
jne short loc_6a1648
movsx edx, word ptr ds:[unk_8d314c]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr [esp + 0100h]
call near ptr __ftol2
jmp near ptr loc_6a1724
loc_6a1648:
cmp word ptr [edi + 022h], 0212h
mov eax, dword ptr ds:[unk_871008]
mov ebx, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], eax
jne short loc_6a1691
mov ecx, ebx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6a1688
mov edx, dword ptr ds:[unk_871018]
mov dword ptr [esp + 01Ch], edx
jmp short loc_6a1691
loc_6a1688:
mov eax, dword ptr ds:[unk_87101c]
mov dword ptr [esp + 01Ch], eax
loc_6a1691:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr [esp + 014h], ecx
mov ecx, ebx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx edx, ax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movzx ecx, word ptr [edi + 086Ch]
movsx eax, ax
add eax, ecx
jns short loc_6a16d2
xor eax, eax
jmp short loc_6a170d
loc_6a16d2:
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, ebx
mov dword ptr [esp + 014h], edx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movzx ecx, word ptr [edi + 086Ch]
movsx eax, ax
add eax, ecx
loc_6a170d:
movzx edx, ax
mov word ptr [edi + 086Ch], ax
mov ax, word ptr ds:[unk_8d314c]
movsx ecx, ax
cmp edx, ecx
jle short loc_6a172b
loc_6a1724:
mov word ptr [edi + 086Ch], ax
loc_6a172b:
xor ebx, ebx
mov dword ptr [esp + 0C4h], ebx
mov dword ptr [esp + 0C8h], ebx
mov ax, word ptr [edi + 022h]
cmp ax, 01E6h
mov dword ptr [esp + 0F8h], ebx
jne short loc_6a179c
cmp dword ptr [edi + 0698h], ebx
je short loc_6a179c
movzx edx, word ptr [edi + 086Ch]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_871010]
loc_6a1769:
push ecx
lea ecx, [esp + 088h]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateXEf
mov edi, dword ptr [edi + 0698h]
mov eax, dword ptr [edi + 040h]
mov ecx, dword ptr [edi + 044h]
mov edx, dword ptr [edi + 048h]
add edi, 040h
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
jmp near ptr loc_6a18d2
loc_6a179c:
cmp ax, 0196h
jne short loc_6a17ef
cmp dword ptr [edi + 0594h], 1
jne short loc_6a17ef
cmp dword ptr [edi + 06A0h], ebx
je short loc_6a17ef
movzx eax, word ptr [edi + 086Ch]
mov dword ptr [esp + 010h], eax
push ecx
lea ecx, [esp + 088h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d33a8]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateXEf
mov edi, dword ptr [edi + 06A0h]
mov ecx, dword ptr [edi + 040h]
mov edx, dword ptr [edi + 044h]
mov eax, dword ptr [edi + 048h]
add edi, 040h
jmp near ptr loc_6a18c6
loc_6a17ef:
cmp ax, 0250h
jne short loc_6a1845
cmp dword ptr [edi + 06A8h], ebx
je short loc_6a1845
movzx ecx, word ptr [edi + 086Ch]
mov dword ptr [esp + 010h], ecx
push ecx
lea ecx, [esp + 088h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8d33c0]
fstp dword ptr [esp]
call near ptr _ZN7CMatrix10SetRotateXEf
mov edi, dword ptr [edi + 06A8h]
mov edx, dword ptr [edi + 040h]
mov eax, dword ptr [edi + 044h]
mov ecx, dword ptr [edi + 048h]
add edi, 040h
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], ecx
jmp near ptr loc_6a18d2
loc_6a1845:
cmp ax, 01BBh
jne short loc_6a186d
cmp dword ptr [edi + 0698h], ebx
je short loc_6a186d
movzx edx, word ptr [edi + 086Ch]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_87100c]
jmp near ptr loc_6a1769
loc_6a186d:
cmp ax, 0212h
jne short loc_6a18d2
cmp dword ptr [edi + 0698h], ebx
je short loc_6a18d2
movzx eax, word ptr [edi + 086Ch]
mov dword ptr [esp + 010h], eax
push ecx
lea ecx, [esp + 088h]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_871014]
fstp dword ptr [esp]
push ebx
push ebx
call near ptr _ZN7CMatrix12SetTranslateEfff
mov dword ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 034h], 0
mov eax, dword ptr [esp + 034h]
loc_6a18c6:
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
loc_6a18d2:
xor edi, edi
cmp word ptr [esi + 4], bx
mov dword ptr [esp + 01Ch], 0C47A0000h
mov dword ptr [esp + 014h], 0447A0000h
jle near ptr loc_6a1bcd
mov edi, edi
loc_6a18f0:
mov ecx, dword ptr [esi + 018h]
cmp byte ptr [ecx + edi*8 + 6], 041h
jne near ptr loc_6a1bc0
mov edx, dword ptr [ebp + 018h]
movzx eax, word ptr [edx + edi*8]
mov ecx, dword ptr [ebp + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
lea eax, [esp + 030h]
push eax
call near ptr sub_411590
lea ecx, [esp + 074h]
fld dword ptr [esp + 03Ch]
push ecx
fsub dword ptr [esp + 034h]
lea edx, [esp + 090h]
fld dword ptr [esp + 03Ch]
push edx
fsub dword ptr [esp + 034h]
lea eax, [esp + 0E8h]
fld dword ptr [esp + 03Ch]
push eax
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 080h]
fstp dword ptr [esp + 084h]
fstp dword ptr [esp + 088h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 024h]
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [eax]
fstp dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esp + 040h], ecx
fstp dword ptr [esp + 078h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esi + 018h]
fstp dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [esp + 048h], eax
movzx eax, word ptr [edx + edi*8]
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
call near ptr dummy_536E90
add esp, 01Ch
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6a19d3
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], eax
jmp short loc_6a19ea
loc_6a19d3:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6a19ea
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
loc_6a19ea:
mov edx, dword ptr [ebp + 018h]
movzx eax, word ptr [edx + edi*8 + 2]
mov ecx, dword ptr [ebp + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
lea eax, [esp + 030h]
push eax
call near ptr sub_411590
lea ecx, [esp + 080h]
fld dword ptr [esp + 03Ch]
push ecx
fsub dword ptr [esp + 034h]
lea edx, [esp + 090h]
fld dword ptr [esp + 03Ch]
push edx
fsub dword ptr [esp + 034h]
lea eax, [esp + 0F4h]
fld dword ptr [esp + 03Ch]
push eax
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 08Ch]
fstp dword ptr [esp + 090h]
fstp dword ptr [esp + 094h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 024h]
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [eax]
fstp dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [esp + 040h], ecx
fstp dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esi + 018h]
fstp dword ptr [esp + 070h]
mov eax, dword ptr [esp + 070h]
mov dword ptr [esp + 048h], eax
movzx eax, word ptr [edx + edi*8 + 2]
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
call near ptr dummy_536E90
add esp, 01Ch
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6a1ac4
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], eax
jmp short loc_6a1adb
loc_6a1ac4:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6a1adb
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
loc_6a1adb:
mov edx, dword ptr [ebp + 018h]
movzx eax, word ptr [edx + edi*8 + 4]
mov ecx, dword ptr [ebp + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
lea eax, [esp + 030h]
push eax
call near ptr sub_411590
lea ecx, [esp + 050h]
fld dword ptr [esp + 03Ch]
push ecx
fsub dword ptr [esp + 034h]
lea edx, [esp + 090h]
fld dword ptr [esp + 03Ch]
push edx
fsub dword ptr [esp + 034h]
lea eax, [esp + 0DCh]
fld dword ptr [esp + 03Ch]
push eax
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
fst dword ptr [esp + 024h]
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 034h]
fadd dword ptr [eax]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 040h], ecx
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esp + 050h]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esi + 018h]
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 048h], eax
movzx eax, word ptr [edx + edi*8 + 4]
lea ecx, [esp + 040h]
push ecx
mov ecx, dword ptr [esi + 014h]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*2]
push edx
call near ptr dummy_536E90
add esp, 01Ch
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6a1ba9
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], eax
jmp short loc_6a1bc0
loc_6a1ba9:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6a1bc0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
loc_6a1bc0:
movsx edx, word ptr [esi + 4]
inc edi
cmp edi, edx
jl near ptr loc_6a18f0
loc_6a1bcd:
cmp dword ptr [esi + 01Ch], ebx
je short loc_6a1c01
xor edi, edi
cmp word ptr [esi + 4], di
jle short loc_6a1c01
xor ebx, ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6a1be0:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
lea ecx, [eax + edi*8]
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
add ecx, ebx
call near ptr sub_411660
movsx eax, word ptr [esi + 4]
inc edi
add ebx, 0Ah
cmp edi, eax
jl short loc_6a1be0
loc_6a1c01:
xor ebx, ebx
cmp word ptr [esi], bx
jle near ptr loc_6a1ce0
mov ecx, dword ptr [esi + 8]
xor edi, edi
loc_6a1c11:
cmp byte ptr [edi + ecx*1 + 010h], 041h
jne near ptr loc_6a1cd1
mov eax, dword ptr [ebp + 8]
fld dword ptr [eax + edi*1 + 8]
add eax, edi
fsub dword ptr [esp + 028h]
lea ecx, [esp + 048h]
fld dword ptr [eax + 4]
push ecx
fsub dword ptr [esp + 028h]
lea edx, [esp + 088h]
fld dword ptr [eax]
push edx
fsub dword ptr [esp + 028h]
lea eax, [esp + 0D4h]
push eax
fstp dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
fstp dword ptr [esp + 05Ch]
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esi + 8]
fadd dword ptr [eax + 8]
add ecx, edi
fld dword ptr [esp + 030h]
add esp, 0Ch
fadd dword ptr [eax + 4]
fld dword ptr [esp + 020h]
fadd dword ptr [eax]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 8]
fld dword ptr [edi + ecx*1 + 8]
fadd dword ptr [edi + ecx*1 + 0Ch]
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_6a1cb4
fstp dword ptr [esp + 01Ch]
jmp short loc_6a1cd1
loc_6a1cb4:
fstp st(0)
fld dword ptr [edi + ecx*1 + 8]
fsub dword ptr [edi + ecx*1 + 0Ch]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_6a1ccf
fstp dword ptr [esp + 014h]
jmp short loc_6a1cd1
loc_6a1ccf:
fstp st(0)
loc_6a1cd1:
movsx eax, word ptr [esi]
inc ebx
add edi, 014h
cmp ebx, eax
jl near ptr loc_6a1c11
loc_6a1ce0:
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
fcomp dword ptr [edx + 014h]
mov ecx, dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_6a1d21
mov eax, dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 038h], eax
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [ecx + 014h], eax
loc_6a1d21:
fld dword ptr [esp + 014h]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jp short loc_6a1d54
fld dword ptr [ecx + 4]
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 014h]
fstp dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx], edx
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_6a1d54:
lea ecx, [esp + 084h]
mov bl, 1
mov dword ptr [esp + 0F8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov al, bl
pop ebx
jmp near ptr loc_6a1ead
loc_6a1d75:
fld dword ptr [esp + 0FCh]
mov ax, word ptr [edi + 086Ch]
fcomp dword ptr ds:[fZero]
mov word ptr [edi + 086Eh], ax
fnstsw ax
test ah, 1
jne short loc_6a1db2
movsx ecx, word ptr ds:[unk_8d314c]
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 0FCh]
jmp near ptr loc_6a1e9f
loc_6a1db2:
test esi, esi
je near ptr loc_6a1eab
mov ecx, esi
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx edx, ax
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859004]
fnstsw ax
test ah, 5
jp short loc_6a1e3f
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, esi
mov dword ptr [esp + 040h], eax
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx ecx, ax
shl ecx, 1
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 040h]
fmul dword ptr ds:[unk_871008]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movsx ecx, word ptr ds:[unk_8d314c]
movsx edx, ax
movzx eax, word ptr [edi + 086Ch]
sub eax, edx
mov dword ptr [esp + 014h], eax
sub esp, 8
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp]
call near ptr _max
jmp short loc_6a1e9c
loc_6a1e3f:
cmp word ptr [edi + 086Ch], 0
jbe short loc_6a1eab
mov edx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, esi
mov dword ptr [esp + 040h], edx
call near ptr _ZN4CPad15GetCarGunUpDownEv
movsx eax, ax
add eax, 064h
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 040h]
fmul dword ptr ds:[unk_871008]
fmul dword ptr ds:[unk_858b88]
call near ptr __ftol2
movzx edx, word ptr [edi + 086Ch]
movsx ecx, ax
sub edx, ecx
mov dword ptr [esp + 014h], edx
push ecx
fild dword ptr [esp + 018h]
fstp dword ptr [esp]
push 0
call near ptr _max_0
loc_6a1e9c:
add esp, 8
loc_6a1e9f:
call near ptr __ftol2
mov word ptr [edi + 086Ch], ax
loc_6a1eab:
xor al, al
loc_6a1ead:
mov ecx, dword ptr [esp + 0ECh]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 0ECh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
