.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN7CEntity11GetColModelEv:near
extern unk_858b8c:byte
extern unk_858c80:byte
public _ZN5CBike19PlaceOnRoadProperlyEv
public loc_6beef6
public loc_6bef0e
public loc_6bef27
public loc_6bef3f
public loc_6bef58
public loc_6bef86
public loc_6bef89
public loc_6bf008
public loc_6bf014
public loc_6bf017
public loc_6bf01e
public loc_6bf02b
public loc_6bf059
public loc_6bf05c
public loc_6bf0db
public loc_6bf0e7
public loc_6bf0ea
public loc_6bf0f1
public loc_6bf20d
.text segment byte public use32 'CODE'
_ZN5CBike19PlaceOnRoadProperlyEv:
sub esp, 074h
push esi
mov esi, ecx
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 010h]
mov ecx, esi
mov dword ptr [esp + 0Ch], eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
fchs
test eax, eax
fstp dword ptr [esp + 8]
lea ecx, [eax + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 038h], edx
lea ecx, [eax + 030h]
jne short loc_6beef6
lea ecx, [esi + 4]
loc_6beef6:
test eax, eax
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 8]
fsubr dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 010h]
jne short loc_6bef0e
lea ecx, [esi + 4]
loc_6bef0e:
test eax, eax
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 8]
fsubr dword ptr [ecx + 4]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 014h]
jne short loc_6bef27
lea ecx, [esi + 4]
loc_6bef27:
test eax, eax
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 0Ch]
fadd dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 01Ch]
jne short loc_6bef3f
lea ecx, [esi + 4]
loc_6bef3f:
test eax, eax
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 4]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 020h]
jne short loc_6bef58
lea ecx, [esi + 4]
loc_6bef58:
test eax, eax
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858c80]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], ecx
fstp dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 030h], ecx
je short loc_6bef86
add eax, 030h
jmp short loc_6bef89
loc_6bef86:
lea eax, [esi + 4]
loc_6bef89:
fld dword ptr [eax + 8]
push 0
fadd dword ptr ds:[unk_858c80]
push 0
push 0
push 0
push 0
fstp dword ptr [esp + 044h]
push 0
push 1
lea edx, [esp + 020h]
push edx
lea eax, [esp + 06Ch]
push eax
push ecx
lea ecx, [esp + 050h]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6bf008
movzx eax, byte ptr [esp + 071h]
mov edx, dword ptr [esp + 054h]
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 024h], edx
mov dword ptr [esi + 0544h], eax
mov eax, dword ptr [esp + 4]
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
jmp short loc_6bf01e
loc_6bf008:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6bf014
add eax, 030h
jmp short loc_6bf017
loc_6bf014:
lea eax, [esi + 4]
loc_6bf017:
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
loc_6bf01e:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6bf02b
lea ecx, [esi + 4]
loc_6bf02b:
test eax, eax
fld dword ptr [ecx + 8]
fsub dword ptr ds:[unk_858c80]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 028h], ecx
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], ecx
je short loc_6bf059
add eax, 030h
jmp short loc_6bf05c
loc_6bf059:
lea eax, [esi + 4]
loc_6bf05c:
fld dword ptr [eax + 8]
push 0
fadd dword ptr ds:[unk_858c80]
push 0
push 0
push 0
push 0
fstp dword ptr [esp + 044h]
push 0
push 1
lea eax, [esp + 020h]
push eax
lea edx, [esp + 06Ch]
push edx
push ecx
lea eax, [esp + 050h]
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_6bf0db
movzx edx, byte ptr [esp + 071h]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esi + 0570h], edx
mov dword ptr [esp + 018h], ecx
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
jmp short loc_6bf0f1
loc_6bf0db:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6bf0e7
add eax, 030h
jmp short loc_6bf0ea
loc_6bf0e7:
lea eax, [esi + 4]
loc_6bf0ea:
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
loc_6bf0f1:
fld dword ptr [esp + 8]
mov ecx, dword ptr [esi + 014h]
fadd dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 018h]
fdiv st(0), st(1)
fld1
fpatan
fld st(0)
fcos
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
fdiv st(0), st(3)
fstp dword ptr [ecx]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
mov edx, dword ptr [esi + 014h]
fdiv st(0), st(3)
fchs
fstp dword ptr [edx + 4]
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 8], 0
mov eax, dword ptr [esi + 014h]
fld st(0)
fmul dword ptr [eax + 4]
fchs
fstp dword ptr [eax + 010h]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [eax]
fstp dword ptr [eax + 014h]
mov ecx, dword ptr [esi + 014h]
fsin
fstp st(1)
fstp dword ptr [ecx + 018h]
mov eax, dword ptr [esi + 014h]
lea edx, [eax + 010h]
push edx
push eax
lea eax, [esp + 048h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 020h]
mov eax, dword ptr [eax + 8]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 040h], ecx
fadd dword ptr [esp + 030h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 020h], edx
mov ecx, dword ptr [esp + 044h]
mov dword ptr [esp + 048h], eax
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 024h], ecx
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esi + 014h]
fstp dword ptr [esp + 048h]
fxch st(1)
add esp, 0Ch
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [edx + 028h], eax
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
mov edx, dword ptr [esi]
mov ecx, esi
fstp dword ptr [esp + 024h]
call dword ptr [edx + 0D4h]
fadd dword ptr [esp + 024h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6bf20d
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
pop esi
add esp, 074h
ret
loc_6bf20d:
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [esi + 0Ch]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
pop esi
add esp, 074h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
