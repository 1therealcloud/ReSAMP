.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z15FindPlayerCoorsi:near
extern _Z16FindPlayerEntityi:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern sub_429520:near
extern sub_429a70:near
extern sub_42b270:near
extern unk_858b40:byte
extern unk_858b48:byte
extern unk_859008:byte
public sub_42f3c0
public loc_42f3db
public loc_42f425
public loc_42f42a
public loc_42f431
public loc_42f43e
public loc_42f445
public loc_42f452
public loc_42f459
public loc_42f463
public loc_42f529
public loc_42f539
public loc_42f551
public loc_42f55f
.text segment byte public use32 'CODE'
sub_42f3c0:
sub esp, 040h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 050h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
lea ebp, [eax + 030h]
jne short loc_42f425
lea ebp, [esi + 4]
lea ebx, [esi + 4]
loc_42f3db:
lea eax, [esp + 020h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 034h]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [ebp + 4]
add esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi]
fsub dword ptr [ebx]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 018h]
add esp, 8
test eax, eax
je short loc_42f42a
lea edx, [eax + 030h]
mov dword ptr [esp + 014h], edx
jmp short loc_42f431
loc_42f425:
lea ebx, [eax + 030h]
jmp short loc_42f3db
loc_42f42a:
lea ecx, [esi + 4]
mov dword ptr [esp + 014h], ecx
loc_42f431:
test eax, eax
je short loc_42f43e
lea edx, [eax + 030h]
mov dword ptr [esp + 018h], edx
jmp short loc_42f445
loc_42f43e:
lea ecx, [esi + 4]
mov dword ptr [esp + 018h], ecx
loc_42f445:
test eax, eax
je short loc_42f452
lea edx, [eax + 030h]
mov dword ptr [esp + 054h], edx
jmp short loc_42f459
loc_42f452:
lea ecx, [esi + 4]
mov dword ptr [esp + 054h], ecx
loc_42f459:
test eax, eax
lea ebp, [eax + 030h]
jne short loc_42f463
lea ebp, [esi + 4]
loc_42f463:
lea edx, [esp + 02Ch]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edi, eax
lea eax, [esp + 028h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 048h]
push -1
push ecx
mov ebx, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [ebp + 4]
lea edx, [esp + 05Ch]
push -1
push edx
fstp dword ptr [esp + 03Ch]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 074h]
fsub dword ptr [eax + 4]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
lea eax, [esp + 064h]
fmul dword ptr [esp + 03Ch]
fld dword ptr [edi]
push -1
fsub dword ptr [ecx]
push eax
fld dword ptr [ebx]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 07Ch]
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax + 8]
lea edx, [esp + 06Ch]
push -1
push edx
mov dword ptr [esi + 09A8h], ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
lea ecx, [esi + 03ECh]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov al, byte ptr [esi + 03BAh]
add esp, 030h
cmp al, 017h
je short loc_42f539
cmp al, 038h
jne short loc_42f55f
fld dword ptr [esp + 054h]
fcomp dword ptr ds:[unk_859008]
fnstsw ax
test ah, 041h
jne short loc_42f529
mov byte ptr [esi + 03BAh], 017h
loc_42f529:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp + 010h]
jmp short loc_42f55f
loc_42f539:
fld dword ptr [esp + 054h]
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 5
jp short loc_42f551
mov byte ptr [esi + 03BAh], 038h
loc_42f551:
fld dword ptr [esp + 054h]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 054h]
loc_42f55f:
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 010h]
push 0
push ecx
push edx
push esi
call near ptr sub_429a70
push -1
call near ptr _Z16FindPlayerEntityi
push eax
push esi
call near ptr sub_429520
push -1
call near ptr _Z16FindPlayerEntityi
push eax
push esi
call near ptr sub_42b270
add esp, 028h
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
