.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__IsRoomForPedToLeaveCar:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern sub_64e740:near
public CCarEnterExit__GetNearestCarPassengerDoor
public loc_650c46
public loc_650c5b
public loc_650c78
public loc_650ca9
public loc_650cca
public loc_650cdd
public loc_650cf3
public loc_650d04
public loc_650d1d
public loc_650d4e
public loc_650d61
public loc_650d64
public loc_650d71
public loc_650d83
public loc_650d87
public loc_650d98
public loc_650db1
public loc_650de2
public loc_650df5
public loc_650df8
public loc_650e03
public loc_650e05
public loc_650e46
public loc_650e58
public loc_650e69
public loc_650e82
public loc_650eb3
public loc_650ec6
public loc_650ec9
public loc_650ed6
public loc_650f02
public loc_650f14
public loc_650f25
public loc_650f3e
public loc_650f6f
public loc_650f82
public loc_650f85
public loc_650f92
public loc_651014
public loc_651057
public loc_65105f
public loc_651070
public loc_651089
public loc_6510bf
.text segment byte public use32 'CODE'
CCarEnterExit__GetNearestCarPassengerDoor:
sub esp, 048h
push ebx
push esi
mov esi, dword ptr [esp + 058h]
mov ecx, dword ptr [esi + 0384h]
movzx eax, byte ptr [ecx + 0DEh]
add eax, 058h
xor bl, bl
cmp eax, 067h
mov dword ptr [esp + 010h], 04479C000h
mov dword ptr [esp + 014h], 04479C000h
mov dword ptr [esp + 8], 04479C000h
mov dword ptr [esp + 0Ch], 04479C000h
mov dword ptr [esp + 018h], 04479C000h
mov dword ptr [esp + 01Ch], 04479C000h
je near ptr loc_65105f
cmp eax, 068h
je near ptr loc_65105f
cmp dword ptr [esi + 0590h], 9
push edi
mov edi, dword ptr [esp + 058h]
je near ptr loc_650cdd
mov eax, dword ptr [ecx + 0CCh]
shr eax, 9
test al, 1
jne near ptr loc_650cdd
mov al, byte ptr [esp + 068h]
test al, al
je short loc_650c46
mov eax, dword ptr [esi + 0464h]
test eax, eax
jne near ptr loc_650e05
loc_650c46:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_650c5b
test byte ptr [esi + 0486h], 4
jne near ptr loc_650e05
loc_650c5b:
mov al, byte ptr [esp + 070h]
test al, al
je short loc_650c78
push 0
push 8
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je near ptr loc_650e05
loc_650c78:
push 8
lea ecx, [esp + 034h]
push esi
push ecx
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 048h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 044h], edx
lea ecx, [eax + 030h]
jne short loc_650ca9
lea ecx, [edi + 4]
loc_650ca9:
test eax, eax
fld dword ptr [esp + 03Ch]
fsub dword ptr [ecx]
fstp dword ptr [esp + 014h]
je short loc_650cca
fld dword ptr [esp + 040h]
add eax, 030h
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
jmp near ptr loc_650e03
loc_650cca:
fld dword ptr [esp + 040h]
lea eax, [edi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
jmp near ptr loc_650e03
loc_650cdd:
mov al, byte ptr [esp + 068h]
test al, al
je short loc_650cf3
mov ecx, dword ptr [esi + 0464h]
test ecx, ecx
jne near ptr loc_650d83
loc_650cf3:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_650d04
test byte ptr [esi + 0486h], 2
jne short loc_650d71
loc_650d04:
mov al, byte ptr [esp + 070h]
test al, al
je short loc_650d1d
push 0
push 0Bh
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_650d71
loc_650d1d:
push 0Bh
lea eax, [esp + 040h]
push esi
push eax
call near ptr sub_64e740
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
lea ecx, [eax + 030h]
jne short loc_650d4e
lea ecx, [edi + 4]
loc_650d4e:
test eax, eax
fld dword ptr [esp + 024h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 0Ch]
je short loc_650d61
add eax, 030h
jmp short loc_650d64
loc_650d61:
lea eax, [edi + 4]
loc_650d64:
fld dword ptr [esp + 028h]
mov bl, 1
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
loc_650d71:
mov al, byte ptr [esp + 068h]
test al, al
je short loc_650d87
mov ecx, dword ptr [esi + 0464h]
test ecx, ecx
je short loc_650d87
loc_650d83:
test al, al
jne short loc_650e05
loc_650d87:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_650d98
test byte ptr [esi + 0486h], 8
jne short loc_650e05
loc_650d98:
mov al, byte ptr [esp + 070h]
test al, al
je short loc_650db1
push 0
push 9
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_650e05
loc_650db1:
push 9
lea ecx, [esp + 040h]
push esi
push ecx
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 038h], edx
lea ecx, [eax + 030h]
jne short loc_650de2
lea ecx, [edi + 4]
loc_650de2:
test eax, eax
fld dword ptr [esp + 030h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 01Ch]
je short loc_650df5
add eax, 030h
jmp short loc_650df8
loc_650df5:
lea eax, [edi + 4]
loc_650df8:
fld dword ptr [esp + 034h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
loc_650e03:
mov bl, 1
loc_650e05:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp byte ptr [ecx + 04Ch], 2
jle near ptr loc_650f92
mov edx, dword ptr [esi + 0384h]
mov eax, dword ptr [edx + 0CCh]
test ah, ah
jns short loc_650e46
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_650ed6
mov eax, dword ptr [esi + 0674h]
test eax, eax
je near ptr loc_650ed6
loc_650e46:
mov al, byte ptr [esp + 068h]
test al, al
je short loc_650e58
mov eax, dword ptr [esi + 0468h]
test eax, eax
jne short loc_650ed6
loc_650e58:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_650e69
test byte ptr [esi + 0486h], 2
jne short loc_650ed6
loc_650e69:
mov al, byte ptr [esp + 070h]
test al, al
je short loc_650e82
push 0
push 0Bh
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_650ed6
loc_650e82:
push 0Bh
lea eax, [esp + 04Ch]
push esi
push eax
call near ptr sub_64e740
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
lea ecx, [eax + 030h]
jne short loc_650eb3
lea ecx, [edi + 4]
loc_650eb3:
test eax, eax
fld dword ptr [esp + 024h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 0Ch]
je short loc_650ec6
add eax, 030h
jmp short loc_650ec9
loc_650ec6:
lea eax, [edi + 4]
loc_650ec9:
fld dword ptr [esp + 028h]
mov bl, 1
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
loc_650ed6:
mov ecx, dword ptr [esi + 0384h]
mov eax, dword ptr [ecx + 0CCh]
test ah, ah
jns short loc_650f02
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_650f92
mov eax, dword ptr [esi + 066Ch]
test eax, eax
je near ptr loc_650f92
loc_650f02:
mov al, byte ptr [esp + 068h]
test al, al
je short loc_650f14
mov eax, dword ptr [esi + 046Ch]
test eax, eax
jne short loc_650f92
loc_650f14:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_650f25
test byte ptr [esi + 0486h], 8
jne short loc_650f92
loc_650f25:
mov al, byte ptr [esp + 070h]
test al, al
je short loc_650f3e
push 0
push 9
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_650f92
loc_650f3e:
push 9
lea edx, [esp + 04Ch]
push esi
push edx
call near ptr sub_64e740
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [edi + 014h]
add esp, 0Ch
test eax, eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], edx
lea ecx, [eax + 030h]
jne short loc_650f6f
lea ecx, [edi + 4]
loc_650f6f:
test eax, eax
fld dword ptr [esp + 030h]
fsub dword ptr [ecx]
fstp dword ptr [esp + 01Ch]
je short loc_650f82
add eax, 030h
jmp short loc_650f85
loc_650f82:
lea eax, [edi + 4]
loc_650f85:
fld dword ptr [esp + 034h]
mov bl, 1
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
loc_650f92:
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 060h]
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 03Ch]
fld dword ptr [esp + 010h]
mov edx, ecx
fmul dword ptr [esp + 010h]
mov dword ptr [edx], eax
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 040h]
fmul dword ptr [esp + 0Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 064h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
mov dword ptr [edx], 8
fmul dword ptr [esp + 018h]
pop edi
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fcompp
fnstsw ax
test ah, 041h
jne short loc_651014
mov esi, dword ptr [esp + 020h]
fstp st(0)
mov dword ptr [edx], 0Bh
fstp st(0)
fld dword ptr [esp + 8]
mov eax, ecx
fld dword ptr [esp + 0Ch]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 024h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 028h]
mov dword ptr [eax + 8], esi
loc_651014:
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_651057
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx], 9
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_651057:
pop esi
mov al, bl
pop ebx
add esp, 048h
ret
loc_65105f:
mov al, byte ptr [esp + 068h]
test al, al
je short loc_651070
test byte ptr [esi + 0486h], 4
jne short loc_6510bf
loc_651070:
mov al, byte ptr [esp + 06Ch]
test al, al
je short loc_651089
push 0
push 8
push esi
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_6510bf
loc_651089:
push 8
lea eax, [esp + 048h]
push esi
push eax
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 068h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 060h]
pop esi
mov dword ptr [ecx], 8
mov al, 1
pop ebx
add esp, 048h
ret
loc_6510bf:
pop esi
xor al, al
pop ebx
add esp, 048h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
