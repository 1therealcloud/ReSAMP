.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CCarCtrl25GenerateCarCreationCoors2E7CVectorfffbffPS0_P12CNodeAddressS3_Pfbb:near
extern _ZN8CVehiclenwEj:near
extern _eh_handler_42b7d0:near
extern fOne:byte
extern fZero:byte
extern sub_41c4a0:near
extern sub_41c600:near
extern unk_858c48:byte
extern unk_858fec:byte
extern unk_96f854:byte
public _ZN8CCarCtrl31GenerateOneEmergencyServicesCarEj7CVector
public loc_42b820
public loc_42b8c6
public loc_42b912
public loc_42b914
public loc_42b943
public loc_42b94c
public loc_42b9c0
public loc_42b9de
public loc_42babc
public loc_42bafc
public loc_42bb13
public loc_42bb28
public loc_42bb41
public loc_42bb56
public loc_42bb83
public loc_42bb8c
public loc_42bbe6
public loc_42bc05
public loc_42bc24
public loc_42bc2e
public def_42BBDF
public jpt_42BBDF
public loc_42bc5c
.text segment byte public use32 'CODE'
_ZN8CCarCtrl31GenerateOneEmergencyServicesCarEj7CVector:
push -1
push offset _eh_handler_42b7d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 06Ch
push ebx
mov eax, 0FFFFh
push ebp
mov word ptr [esp + 010h], ax
mov word ptr [esp + 014h], ax
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push esi
push edi
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov esi, dword ptr [eax]
mov edi, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
add esp, 4
xor ebx, ebx
mov byte ptr [esp + 013h], bl
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_42b820:
cmp bx, 5
jge near ptr loc_42bb41
push 0
push 0
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 040h]
push ecx
push 043200000h
push 043200000h
push 1
push 0BF800000h
push 03F34FDF4h
push 03F34FDF4h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], esi
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ebp
call near ptr _ZN8CCarCtrl25GenerateCarCreationCoors2E7CVectorfffbffPS0_P12CNodeAddressS3_Pfbb
add esp, 03Ch
test al, al
je short loc_42b8c6
movzx ecx, word ptr [esp + 01Ah]
movzx eax, word ptr [esp + 018h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [eax*4 + unk_96f854]
mov al, byte ptr [edx + ecx*1 + 018h]
test al, al
js short loc_42b8c6
push 0
push 0
push 1
push 1
push 0
push 0
push 2
lea eax, [esp + 030h]
push eax
push 1
lea ecx, [esp + 050h]
push 041200000h
push ecx
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 014h], 0
jne short loc_42b8c6
mov byte ptr [esp + 013h], 1
loc_42b8c6:
mov al, byte ptr [esp + 013h]
inc ebx
test al, al
je near ptr loc_42b820
cmp bx, 5
jge near ptr loc_42bb41
push 0988h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov ebx, dword ptr [esp + 08Ch]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 084h], edi
je short loc_42b912
push 1
push 1
push ebx
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
mov esi, eax
jmp short loc_42b914
loc_42b912:
xor esi, esi
loc_42b914:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 034h]
cmp eax, edi
fld dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 084h], 0FFFFFFFFh
je short loc_42b943
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_42b94c
loc_42b943:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], edx
fstp dword ptr [esi + 0Ch]
loc_42b94c:
fld dword ptr [esp + 090h]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fld dword ptr [esp + 094h]
mov dword ptr [esp + 044h], eax
fsub dword ptr [esp + 030h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 098h]
mov ecx, dword ptr [esp + 03Ch]
fsub dword ptr [esp + 034h]
mov dword ptr [esp + 048h], ecx
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
fmul dword ptr [esp + 03Ch]
mov dword ptr [esp + 04Ch], edx
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_42b9c0
fstp st(0)
fld dword ptr ds:[fOne]
fld dword ptr [esp + 048h]
jmp short loc_42b9de
loc_42b9c0:
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 038h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 048h]
loc_42b9de:
mov eax, dword ptr [esi + 014h]
fld st(1)
fstp dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 014h]
push edi
fst dword ptr [ecx + 014h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 018h], edi
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
push edi
fchs
push 1
fstp dword ptr [ecx + 4]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 8], edi
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 020h], edi
mov ecx, dword ptr [esi + 014h]
movzx eax, word ptr [esp + 024h]
mov dword ptr [ecx + 024h], edi
movzx ecx, word ptr [esp + 026h]
mov edx, dword ptr [esi + 014h]
imul ecx, ecx, 01Ch
mov dword ptr [edx + 028h], 03F800000h
mov edx, dword ptr [eax*4 + unk_96f854]
movsx eax, word ptr [edx + ecx*1 + 0Ch]
movzx edx, word ptr [esp + 02Ah]
movzx ecx, word ptr [esp + 028h]
imul edx, edx, 01Ch
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [ecx*4 + unk_96f854]
fild dword ptr [esp + 02Ch]
movsx ecx, word ptr [eax + edx*1 + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 02Ch], ecx
push edi
fild dword ptr [esp + 030h]
push edi
push edi
push 1
fmul dword ptr ds:[unk_858c48]
lea edx, [esp + 044h]
push edx
fld dword ptr ds:[fOne]
lea eax, [esp + 070h]
fsub dword ptr [esp + 044h]
push eax
lea ecx, [esp + 050h]
push 0447A0000h
fmul st(0), st(2)
fxch st(1)
push ecx
fmul dword ptr [esp + 050h]
mov dword ptr [esp + 044h], 04E6E6B28h
faddp st(1), st(0)
fstp dword ptr [esp + 060h]
fstp st(0)
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42babc
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 018h], edx
loc_42babc:
push edi
push edi
push 1
push edi
push edi
push edi
push 1
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 050h]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42bb28
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 034h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42bafc
fchs
loc_42bafc:
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 034h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42bb13
fchs
loc_42bb13:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_42bb28
mov eax, dword ptr [esp + 058h]
mov dword ptr [esp + 018h], eax
loc_42bb28:
fld dword ptr [esp + 018h]
mov ecx, esi
fcomp dword ptr ds:[unk_858fec]
fnstsw ax
test ah, 044h
jp short loc_42bb56
mov edx, dword ptr [esi]
push 1
call dword ptr [edx]
loc_42bb41:
xor eax, eax
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 078h
ret
loc_42bb56:
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 02Ch]
fst dword ptr [esp + 034h]
mov eax, dword ptr [esi + 014h]
cmp eax, edi
fld dword ptr [esp + 030h]
je short loc_42bb83
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_42bb8c
loc_42bb83:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], ecx
fstp dword ptr [esi + 0Ch]
loc_42bb8c:
mov dword ptr [esp + 038h], 0
mov eax, dword ptr [esp + 038h]
lea edx, [esi + 044h]
mov dword ptr [edx], eax
mov dword ptr [esp + 03Ch], 0
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 040h], 0
mov eax, dword ptr [esp + 040h]
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
lea eax, [ebx - 0197h]
add esp, 4
cmp eax, 0C0h
db 077h,05Dh ; ja 0x42bc35
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x42bc5c]
dd offset loc_42bc5c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x42bc4c]
dd offset jpt_42BBDF
loc_42bbe6:
or byte ptr [esi + 0428h], 2
mov edi, dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
inc edi
push esi
mov dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE], edi
call near ptr sub_41c4a0
add esp, 4
jmp short loc_42bc2e
loc_42bc05:
or byte ptr [esi + 0428h], 4
mov edi, dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
inc edi
push esi
mov dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE], edi
call near ptr sub_41c600
add esp, 4
jmp short loc_42bc2e
loc_42bc24:
push edi
push esi
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
add esp, 8
loc_42bc2e:
or byte ptr [esi + 042Dh], 080h
def_42BBDF:
mov ecx, dword ptr [esp + 07Ch]
pop edi
mov eax, esi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 078h
ret
mov edi, edi
jpt_42BBDF:
dd offset loc_42bc05
dd offset loc_42bbe6
dd offset loc_42bc24
dd offset def_42BBDF
loc_42bc5c:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,01h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,02h,02h,02h
db 02h,090h,090h,090h
.text ends
end
