.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
public sub_543220
public loc_54324d
public loc_543291
public loc_5432e4
public loc_543310
public loc_543326
public loc_54332a
public loc_54339b
.text segment byte public use32 'CODE'
sub_543220:
sub esp, 01Ch
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 028h]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esi + 040h]
test al, al
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
jns short loc_54324d
mov dword ptr [esp + 010h], 0
loc_54324d:
test al, 060h
jne short loc_543291
fld dword ptr [esi + 08Ch]
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fadd dword ptr [esi + 05Ch]
fstp dword ptr [esi + 05Ch]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 060h]
fstp dword ptr [esi + 060h]
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 064h]
fstp dword ptr [esi + 064h]
loc_543291:
mov eax, dword ptr [esi + 040h]
test al, 010h
jne near ptr loc_54339b
test al, 040h
mov ecx, dword ptr [esi + 090h]
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 4], ecx
je short loc_5432e4
fld dword ptr [esi + 0ACh]
fld st(0)
fmul dword ptr [esi + 08Ch]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fstp st(0)
jmp short loc_543310
loc_5432e4:
mov eax, dword ptr [esi + 014h]
lea edx, [esi + 0A4h]
push edx
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], eax
loc_543310:
test byte ptr [esi + 040h], 020h
je short loc_543326
fld dword ptr ds:[fZero]
mov dword ptr [esp + 02Ch], 0
jmp short loc_54332a
loc_543326:
fld dword ptr [esp + 038h]
loc_54332a:
fld dword ptr [esp + 030h]
lea ecx, [esp + 024h]
fsub dword ptr [esp + 8]
push ecx
lea edx, [esp + 018h]
push edx
fstp dword ptr [esp + 01Ch]
lea eax, [esp + 010h]
fld dword ptr [esp + 03Ch]
push eax
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 010h]
add esp, 0Ch
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 038h]
fadd dword ptr [esi + 068h]
fstp dword ptr [esi + 068h]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esi + 06Ch]
fld dword ptr [esp + 038h]
fadd dword ptr [esi + 070h]
fstp dword ptr [esi + 070h]
loc_54339b:
pop esi
add esp, 01Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
