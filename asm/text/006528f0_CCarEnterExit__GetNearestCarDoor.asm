.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__IsRoomForPedToLeaveCar:near
extern _Pi:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _minusPi:byte
extern _twoPi:byte
extern sub_5f7f40:near
extern sub_64e740:near
extern sub_651210:near
extern unk_858b1c:byte
extern unk_858ce8:byte
extern unk_858f20:byte
extern unk_c18c48:byte
public CCarEnterExit__GetNearestCarDoor
public loc_652950
public loc_65295d
public loc_6529a4
public loc_6529b0
public loc_6529b3
public loc_6529d5
public loc_6529d8
public loc_6529ef
public loc_652a02
public loc_652a3f
public loc_652a76
public loc_652a7f
public loc_652ac8
public loc_652ad5
public loc_652ae2
public loc_652af6
public loc_652b0b
public loc_652b1e
public loc_652b21
public loc_652b88
public loc_652bab
public loc_652c25
public loc_652c73
public loc_652cb9
public loc_652ce4
public loc_652d16
public loc_652db8
public loc_652dc8
public loc_652de1
public loc_652e0d
public loc_652e39
public loc_652e75
public loc_652ec5
.text segment byte public use32 'CODE'
CCarEnterExit__GetNearestCarDoor:
sub esp, 02Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 040h]
mov ebp, dword ptr [esi + 0464h]
push edi
mov edi, dword ptr [esi + 0460h]
neg edi
sbb edi, edi
push 0Ah
and edi, offset unk_c18c48
neg ebp
lea eax, [esp + 028h]
sbb ebp, ebp
push esi
push eax
and ebp, offset unk_c18c48
call near ptr sub_64e740
push 8
lea ecx, [esp + 040h]
push esi
push ecx
call near ptr sub_64e740
mov eax, dword ptr [esi + 0590h]
mov ebx, dword ptr [esp + 058h]
add esp, 018h
cmp eax, 9
jne short loc_652950
cmp dword ptr [esi + 0594h], 0Ah
jne short loc_65295d
loc_652950:
cmp dword ptr [esi + 0594h], 2
jne near ptr loc_652ac8
loc_65295d:
mov eax, dword ptr [ebx + 047Ch]
lea ecx, [eax + 4]
xor edi, edi
xor ebp, ebp
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 02BCh
je near ptr loc_652ad5
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 8]
fabs
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp near ptr loc_652ad5
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_6529a4
lea edx, [esi + 4]
loc_6529a4:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_6529b0
add eax, 030h
jmp short loc_6529b3
loc_6529b0:
lea eax, [ebx + 4]
loc_6529b3:
test ecx, ecx
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fxch st(1)
fchs
fxch st(1)
fpatan
je short loc_6529d5
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_6529d8
loc_6529d5:
fld dword ptr [esi + 010h]
loc_6529d8:
fsubp st(1), st(0)
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_6529ef
fsub dword ptr ds:[_twoPi]
jmp short loc_652a02
loc_6529ef:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_652a02
fadd dword ptr ds:[_twoPi]
loc_652a02:
fabs
fcomp dword ptr ds:[unk_858f20]
fnstsw ax
test ah, 5
jp near ptr loc_652ad5
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_652a3f
mov eax, dword ptr [ebx + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858ce8]
fnstsw ax
test ah, 041h
jne short loc_652a3f
mov ecx, dword ptr [esp + 04Ch]
cmp dword ptr [ecx], 0
je short loc_652a7f
loc_652a3f:
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_652a76
mov ecx, dword ptr [ebx + 0598h]
mov eax, 6
cmp ecx, eax
je short loc_652a76
cmp dword ptr [ebx + 0534h], eax
jne short loc_652a76
mov edx, dword ptr [ebx + 059Ch]
cmp byte ptr [edx + 025h], 041h
jle short loc_652a76
mov eax, dword ptr [esp + 04Ch]
cmp dword ptr [eax], 0
je short loc_652a7f
loc_652a76:
mov ecx, dword ptr [esp + 04Ch]
cmp dword ptr [ecx], 012h
jne short loc_652ad5
loc_652a7f:
push 0
push 012h
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652ad5
mov edx, dword ptr [esp + 04Ch]
push 012h
lea eax, [esp + 01Ch]
push esi
push eax
mov dword ptr [edx], 012h
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 054h]
add esp, 0Ch
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
pop edi
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
pop esi
pop ebp
mov dword ptr [ecx + 8], eax
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652ac8:
test byte ptr [esi + 0429h], 0Ah
je short loc_652ad5
xor edi, edi
xor ebp, ebp
loc_652ad5:
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_652ae2
lea ecx, [ebx + 4]
loc_652ae2:
test eax, eax
fld dword ptr [esp + 024h]
fsub dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 010h]
jne short loc_652af6
lea ecx, [ebx + 4]
loc_652af6:
test eax, eax
fld dword ptr [esp + 028h]
fsub dword ptr [ecx + 4]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 014h]
jne short loc_652b0b
lea ecx, [ebx + 4]
loc_652b0b:
test eax, eax
fld dword ptr [esp + 030h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 018h]
je short loc_652b1e
add eax, 030h
jmp short loc_652b21
loc_652b1e:
lea eax, [ebx + 4]
loc_652b21:
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esi + 04C8h]
test ecx, ecx
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
je short loc_652bab
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fcompp
fnstsw ax
test ah, 041h
jne short loc_652b88
lea edx, [esp + 024h]
push edx
push ecx
push ebx
call near ptr sub_651210
add esp, 0Ch
test al, al
je short loc_652bab
mov dword ptr [esp + 010h], 04479F99Ah
mov dword ptr [esp + 014h], 04479F99Ah
jmp short loc_652bab
loc_652b88:
lea eax, [esp + 030h]
push eax
push ecx
push ebx
call near ptr sub_651210
add esp, 0Ch
test al, al
je short loc_652bab
mov dword ptr [esp + 018h], 04479F99Ah
mov dword ptr [esp + 01Ch], 04479F99Ah
loc_652bab:
mov ecx, dword ptr [esi + 0384h]
mov eax, dword ptr [ecx + 0CCh]
test ah, ah
jns near ptr loc_652c73
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_652c73
mov eax, dword ptr [esi + 0670h]
test eax, eax
je short loc_652c25
mov ecx, dword ptr [esi + 0668h]
test ecx, ecx
jne near ptr loc_652c73
test eax, eax
je short loc_652c25
push edi
push 0Ah
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652c25
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx], 0Ah
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
pop edi
pop esi
mov dword ptr [eax + 4], edx
pop ebp
mov dword ptr [eax + 8], ecx
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652c25:
mov eax, dword ptr [esi + 0668h]
test eax, eax
je near ptr loc_652ec5
push edi
push 8
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je near ptr loc_652ec5
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx], 8
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
pop edi
pop esi
mov dword ptr [eax + 4], edx
pop ebp
mov dword ptr [eax + 8], ecx
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652c73:
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [edx]
test eax, eax
je short loc_652ce4
push edi
push eax
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652ce4
mov eax, dword ptr [esp + 04Ch]
mov eax, dword ptr [eax]
cmp eax, 0Ah
jne short loc_652cb9
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 028h]
pop edi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
pop esi
mov dword ptr [ecx + 4], eax
pop ebp
mov dword ptr [ecx + 8], edx
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652cb9:
cmp eax, 8
jne near ptr loc_652ec5
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
mov dword ptr [eax + 4], edx
pop ebp
mov dword ptr [eax + 8], ecx
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652ce4:
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_652d16
push ebx
push eax
call near ptr sub_5f7f40
add esp, 8
test al, al
jne near ptr loc_652ec5
mov edx, dword ptr [esi + 0460h]
test dword ptr [edx + 046Ch], 020000000h
jne near ptr loc_652ec5
loc_652d16:
test byte ptr [esi + 0429h], 2
jne near ptr loc_652e75
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fcompp
fnstsw ax
test ah, 041h
je near ptr loc_652e75
push ebp
push 8
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je near ptr loc_652e39
mov eax, dword ptr [esi + 0464h]
test eax, eax
je short loc_652dc8
cmp dword ptr [esi + 0590h], 9
je short loc_652dc8
mov ecx, dword ptr [esi + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
jne short loc_652dc8
push ebx
push eax
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_652db8
mov eax, dword ptr [esi + 0464h]
test dword ptr [eax + 046Ch], 020000000h
jne short loc_652db8
cmp byte ptr [esi + 04A4h], 2
jne short loc_652dc8
loc_652db8:
push edi
push 0Ah
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
jne short loc_652de1
loc_652dc8:
test byte ptr [esi + 0486h], 4
je short loc_652e0d
push edi
push 0Ah
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652e0d
loc_652de1:
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx], 0Ah
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 02Ch]
pop edi
pop esi
mov dword ptr [edx + 4], ecx
pop ebp
mov dword ptr [edx + 8], eax
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652e0d:
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx], 8
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
pop edi
pop esi
mov dword ptr [edx + 4], ecx
pop ebp
mov dword ptr [edx + 8], eax
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652e39:
push edi
push 0Ah
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652ec5
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx], 0Ah
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 02Ch]
pop edi
pop esi
mov dword ptr [edx + 4], ecx
pop ebp
mov dword ptr [edx + 8], eax
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652e75:
push edi
push 0Ah
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
jne near ptr loc_652de1
push ebp
push 8
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_652ec5
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx], 8
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
pop edi
pop esi
mov dword ptr [edx + 4], ecx
pop ebp
mov dword ptr [edx + 8], eax
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_652ec5:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 02Ch
ret
db 090h
.text ends
end
