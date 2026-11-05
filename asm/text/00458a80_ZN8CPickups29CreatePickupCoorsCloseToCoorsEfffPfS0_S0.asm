.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _rand:near
extern sub_456450:near
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858ca0:byte
extern unk_858ce8:byte
extern unk_858ee8:byte
extern unk_859bbc:byte
public _ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_
public loc_458ab3
public loc_458cd5
public loc_458cf8
public loc_458d5a
public loc_458dad
.text segment byte public use32 'CODE'
_ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_:
sub esp, 0A8h
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 0B0h]
mov edx, dword ptr [esp + 0B4h]
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 014h], 0
loc_458ab3:
mov eax, dword ptr [esp + 040h]
mov edi, dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 048h]
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], edi
mov esi, ebx
call near ptr _rand
and eax, 0FFh
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
push 0
lea ecx, [esp + 017h]
push ecx
fmul dword ptr ds:[unk_859bbc]
push esi
fld st(0)
fsin
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr [esp + 0C8h]
fstp dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 024h]
fcos
fmul dword ptr ds:[unk_858ce8]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov esi, dword ptr [esp + 028h]
push esi
push ebp
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fadd dword ptr ds:[unk_858b8c]
mov al, byte ptr [esp + 027h]
add esp, 014h
test al, al
fstp dword ptr [esp + 020h]
je near ptr loc_458d5a
fld dword ptr [esp + 0C4h]
mov edx, dword ptr [esp + 040h]
fadd dword ptr ds:[unk_858c24]
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], edi
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 028h]
fld st(0)
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 02Ch]
fst dword ptr [esp + 050h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 030h]
fst dword ptr [esp + 024h]
fst dword ptr [esp + 054h]
mov eax, dword ptr [esp + 024h]
fld st(3)
mov dword ptr [esp + 060h], eax
fstp dword ptr [esp + 034h]
fld st(1)
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
fxch st(2)
fstp dword ptr [esp + 058h]
fxch st(1)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fadd dword ptr ds:[unk_858ee8]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fsqrt
fxch st(1)
fxch st(1)
fdivp st(1), st(0)
fld dword ptr [esp + 058h]
fmul st(0), st(1)
fld dword ptr [esp + 05Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 060h]
fmul st(0), st(2)
fstp dword ptr [esp + 084h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 064h]
fstp st(0)
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 084h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [esp + 070h], ecx
lea ecx, [esp + 0A0h]
push -1
push ecx
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 080h], eax
call near ptr _Z15FindPlayerCoorsi
lea edx, [esp + 090h]
push -1
push edx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
mov ebx, eax
lea eax, [esp + 0A4h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 034h]
fsub dword ptr [eax + 4]
lea ecx, [esp + 0C4h]
push -1
push ecx
fstp dword ptr [esp + 044h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esp + 03Ch]
fsub dword ptr [eax + 4]
add esp, 020h
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fsub dword ptr [ebx]
fld dword ptr [esp + 018h]
fsub dword ptr [edi]
mov edi, dword ptr [esp + 020h]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
mov eax, dword ptr [esp + 014h]
je short loc_458cd5
cmp eax, 010h
jle near ptr loc_458d5a
jmp short loc_458cf8
loc_458cd5:
cmp eax, 010h
jg short loc_458cf8
push 03FA66666h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], edi
call near ptr sub_456450
add esp, 010h
test al, al
jne short loc_458d5a
loc_458cf8:
mov eax, dword ptr [esp + 014h]
push 0
mov ebx, 010h
cmp eax, ebx
setl al
push 0
push 0
lea ecx, [esp + 07Ch]
push eax
push 0
push eax
push 1
lea eax, [esp + 044h]
push eax
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_458d5a
cmp dword ptr [esp + 014h], ebx
jg short loc_458dad
push 0
push 0
push 0
push 0
push 1
push 0
push 0
push 03F99999Ah
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], edi
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_458dad
loc_458d5a:
mov eax, dword ptr [esp + 014h]
inc eax
cmp eax, 020h
mov dword ptr [esp + 014h], eax
jl near ptr loc_458ab3
fld dword ptr [esp + 0BCh]
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [esp + 0CCh]
fstp dword ptr [eax]
fld dword ptr [esp + 0C0h]
mov edx, dword ptr [esp + 0D0h]
fstp dword ptr [ecx]
fld dword ptr [esp + 0C4h]
fadd dword ptr ds:[unk_858ee8]
fstp dword ptr [edx]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0A8h
ret
loc_458dad:
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [esp + 0CCh]
fstp dword ptr [eax]
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 0D0h]
pop edi
fstp dword ptr [ecx]
fld dword ptr [esp + 01Ch]
pop esi
pop ebp
fstp dword ptr [edx]
pop ebx
add esp, 0A8h
ret
db 090h
.text ends
end
