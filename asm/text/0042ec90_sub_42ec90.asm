.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern dummy_6D0CC0:near
extern fMinusOne:byte
extern fOne:byte
extern sub_412aa0:near
extern sub_414d70:near
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_858ce8:byte
extern unk_858ef0:byte
extern unk_858f40:byte
extern unk_859004:byte
public sub_42ec90
public loc_42ece6
public loc_42ed25
public loc_42ed40
public loc_42ed43
public loc_42ee79
public loc_42eec3
public loc_42eecf
public loc_42eed2
public loc_42efd0
public loc_42f009
public loc_42f010
public loc_42f026
public loc_42f02e
public loc_42f031
public loc_42f0e9
public loc_42f12f
public loc_42f16a
public loc_42f176
public loc_42f181
public loc_42f2d6
public loc_42f2eb
public loc_42f335
public loc_42f356
.text segment byte public use32 'CODE'
sub_42ec90:
sub esp, 0110h
push esi
mov esi, dword ptr [esp + 0118h]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 054h], 040400000h
mov dword ptr [esp + 050h], 040400000h
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
mov al, byte ptr [esi + 03E1h]
cmp al, 010h
fmul dword ptr ds:[unk_858ef0]
fst dword ptr [esp + 048h]
jle short loc_42ece6
mov dword ptr [esp + 054h], 042C80000h
mov dword ptr [esp + 050h], 042C80000h
loc_42ece6:
mov eax, dword ptr [esi + 014h]
lea edx, [eax + 010h]
mov ecx, dword ptr [edx]
mov dword ptr [esp + 070h], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 074h], ecx
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 078h], edx
lea ecx, [eax + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push ebx
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 048h], ecx
push edi
mov dword ptr [esp + 048h], edx
lea ecx, [eax + 030h]
jne short loc_42ed25
lea ecx, [esi + 4]
loc_42ed25:
cmp eax, ebx
fld dword ptr [esp + 044h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ecx]
fstp dword ptr [esp + 018h]
je short loc_42ed40
add eax, 030h
jmp short loc_42ed43
loc_42ed40:
lea eax, [esi + 4]
loc_42ed43:
fld dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 018h]
fmul st(0), st(1)
mov dword ptr [esp + 040h], 0
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
mov eax, dword ptr [esp + 0124h]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
fst dword ptr [esp + 01Ch]
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 048h]
mov edx, ecx
fld dword ptr [esp + 044h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858ce8]
mov eax, dword ptr [esp + 02Ch]
fxch st(1)
mov dword ptr [esp + 028h], ecx
fmul dword ptr ds:[unk_858ce8]
mov dword ptr [esp + 0C4h], edx
mov dword ptr [esp + 030h], 0
mov ecx, dword ptr [esp + 030h]
fstp dword ptr [esp + 070h]
mov dword ptr [esp + 0C8h], eax
fadd dword ptr [esp + 018h]
mov dword ptr [esp + 0CCh], ecx
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 0DCh], ecx
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
fld dword ptr [esp + 070h]
mov dword ptr [esp + 0D4h], edx
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 0Ch]
mov ecx, edx
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esp + 0D8h], eax
fstp dword ptr [esp + 0BCh]
mov eax, dword ptr [esp + 010h]
mov edx, eax
mov dword ptr [esp + 0B0h], ecx
mov dword ptr [esp + 03Ch], eax
lea ecx, [esp + 068h]
push ecx
mov dword ptr [esp + 044h], 0
mov eax, dword ptr [esp + 044h]
mov dword ptr [esp + 0B8h], edx
lea edx, [esp + 0F4h]
mov dword ptr [esp + 0BCh], eax
push edx
lea eax, [esp + 0B8h]
push eax
lea ecx, [esp + 0D0h]
push ecx
mov dword ptr [esp + 078h], 03F800000h
call near ptr sub_412aa0
add esp, 010h
test al, al
je short loc_42ee79
mov edx, dword ptr [esp + 0F0h]
mov eax, dword ptr [esp + 0F4h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
jmp short loc_42eec3
loc_42ee79:
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fdivr dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 0Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
fstp st(0)
loc_42eec3:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_42eecf
add eax, 030h
jmp short loc_42eed2
loc_42eecf:
lea eax, [esi + 4]
loc_42eed2:
fld dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 010h]
fmul dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 0Ch]
lea edi, [esi + 051Ch]
push edi
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 068h]
fadd dword ptr [eax + 8]
mov dword ptr [esp + 030h], edx
mov dl, byte ptr [esi + 03E1h]
mov dword ptr [esp + 02Ch], ecx
fst dword ptr [esp + 028h]
inc dl
fsub dword ptr [esp + 05Ch]
lea ecx, [esp + 088h]
push ecx
mov byte ptr [esi + 03E1h], dl
fst dword ptr [esp + 068h]
lea edx, [esp + 030h]
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
push eax
fadd dword ptr [esp + 068h]
mov dword ptr [esp + 03Ch], eax
push edx
fst dword ptr [esp + 064h]
fstp dword ptr [esp + 040h]
call near ptr sub_414d70
add esp, 010h
test al, al
jne near ptr loc_42f009
fld dword ptr [esp + 024h]
push edi
fadd dword ptr ds:[unk_858ce8]
push ebx
push ebx
push ebx
push ebx
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 038h]
push ebx
fsub dword ptr ds:[unk_858ca0]
push 1
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 0A4h]
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
push ecx
push edx
lea eax, [esp + 050h]
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
jne short loc_42efd0
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 060h]
push edi
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
lea edx, [esp + 050h]
push edx
mov dword ptr [esp + 050h], eax
lea eax, [esp + 0A4h]
push eax
push ecx
lea edx, [esp + 050h]
push edx
mov dword ptr [esp + 040h], ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42f026
loc_42efd0:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], eax
xor ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [esi + 01Ch]
and ecx, 040000000h
xor edx, ecx
mov dword ptr [esi + 01Ch], edx
mov ecx, edx
mov edx, dword ptr [eax + 01Ch]
xor edx, ecx
mov ecx, dword ptr [eax + 01Ch]
and edx, 07FFFFFFFh
xor edx, ecx
mov dword ptr [esi + 01Ch], edx
mov byte ptr [esi + 03E1h], bl
loc_42f009:
fld dword ptr [esp + 08Ch]
loc_42f010:
mov eax, dword ptr [esi + 014h]
fst dword ptr [esp + 014h]
cmp eax, ebx
fstp dword ptr [esi + 04E4h]
je short loc_42f02e
add eax, 030h
jmp short loc_42f031
loc_42f026:
fld dword ptr [esi + 04E4h]
jmp short loc_42f010
loc_42f02e:
lea eax, [esi + 4]
loc_42f031:
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 018h]
fsub dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 01Ch]
lea edi, [esi + 0548h]
push edi
fst dword ptr [esp + 028h]
mov dword ptr [esp + 02Ch], eax
fsub dword ptr [esp + 05Ch]
lea edx, [esp + 088h]
push edx
mov dword ptr [esp + 034h], ecx
fst dword ptr [esp + 068h]
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 038h], eax
fadd dword ptr [esp + 064h]
push eax
lea eax, [esp + 034h]
push eax
fst dword ptr [esp + 064h]
fstp dword ptr [esp + 040h]
call near ptr sub_414d70
add esp, 010h
test al, al
jne near ptr loc_42f176
fld dword ptr [esp + 024h]
push edi
fsub dword ptr ds:[unk_858ca0]
push ebx
push ebx
push ebx
push ebx
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
mov eax, dword ptr [esp + 034h]
fadd dword ptr ds:[unk_858ce8]
push ebx
push 1
lea ecx, [esp + 050h]
push ecx
fstp dword ptr [esp + 050h]
lea edx, [esp + 0A4h]
push edx
push eax
lea ecx, [esp + 050h]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42f0e9
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 020h], edx
jmp short loc_42f12f
loc_42f0e9:
mov eax, dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 054h]
push edi
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
mov dword ptr [esp + 03Ch], eax
lea edx, [esp + 050h]
push edx
lea eax, [esp + 0A4h]
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [esp + 040h]
push eax
push ecx
lea edx, [esp + 050h]
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42f16a
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [esp + 020h], eax
loc_42f12f:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], eax
xor ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [esi + 01Ch]
and ecx, 040000000h
xor edx, ecx
mov dword ptr [esi + 01Ch], edx
mov ecx, edx
mov edx, dword ptr [eax + 01Ch]
xor edx, ecx
mov ecx, dword ptr [eax + 01Ch]
and edx, 07FFFFFFFh
xor edx, ecx
mov dword ptr [esi + 01Ch], edx
mov byte ptr [esi + 03E1h], bl
jmp short loc_42f181
loc_42f16a:
mov eax, dword ptr [esi + 04E8h]
mov dword ptr [esp + 020h], eax
jmp short loc_42f181
loc_42f176:
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 020h], ecx
loc_42f181:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esi + 014h]
fdiv dword ptr [esp + 050h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 04E8h], edx
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fmul st(0), st(1)
fld1
fpatan
fld st(0)
fcos
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(3)
fstp dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 018h]
fld dword ptr ds:[fMinusOne]
fdiv dword ptr [esp + 050h]
fmulp st(1), st(0)
fstp dword ptr [ecx + 4]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 8], ebx
mov eax, dword ptr [esi + 014h]
fld st(0)
fmul dword ptr [eax + 4]
lea edx, [esp + 06Ch]
fchs
fstp dword ptr [eax + 010h]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax]
fstp dword ptr [eax + 014h]
mov eax, dword ptr [esi + 014h]
fsin
fstp st(1)
fstp dword ptr [eax + 018h]
mov eax, dword ptr [esi + 014h]
lea ecx, [eax + 010h]
push ecx
push eax
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 024h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 028h]
mov eax, dword ptr [eax + 8]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 044h], ecx
fadd dword ptr [esp + 020h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 048h], edx
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 080h]
mov dword ptr [ecx + 020h], edx
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 024h], ecx
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
add esp, 0Ch
mov dword ptr [edx + 028h], eax
mov ecx, dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 074h]
mov edx, dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [esi]
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov ecx, esi
mov dword ptr [esp + 014h], eax
call dword ptr [edx + 0D4h]
fadd dword ptr [esp + 04Ch]
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr dummy_6D0CC0
mov eax, dword ptr [esi + 014h]
pop edi
cmp eax, ebx
pop ebx
je short loc_42f2d6
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 038h], edx
jmp short loc_42f2eb
loc_42f2d6:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_42f2eb:
mov ecx, dword ptr [esi + 014h]
lea eax, [esp + 070h]
push eax
add ecx, 010h
push ecx
lea edx, [esp + 0E4h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 0F0h]
fmul dword ptr ds:[unk_859004]
add esp, 0Ch
fcom dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jnp short loc_42f335
mov dword ptr [esi + 0494h], 03F000000h
fstp st(0)
pop esi
add esp, 0110h
ret
loc_42f335:
fcom dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 041h
je short loc_42f356
mov dword ptr [esi + 0494h], 0BF000000h
fstp st(0)
pop esi
add esp, 0110h
ret
loc_42f356:
fstp dword ptr [esi + 0494h]
pop esi
add esp, 0110h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
