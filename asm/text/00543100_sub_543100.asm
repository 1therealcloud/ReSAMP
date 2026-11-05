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
public _sub_543100
public loc_543159
public loc_543185
public loc_54319b
public loc_54319f
public loc_543210
.text segment byte public use32 'CODE'
_sub_543100:
sub esp, 01Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test al, 010h
jne near ptr loc_543210
test al, 040h
mov ecx, dword ptr [esi + 090h]
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 4], ecx
je short loc_543159
fld dword ptr [esi + 0ACh]
fld st(0)
fmul dword ptr [esi + 08Ch]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fstp st(0)
jmp short loc_543185
loc_543159:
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
loc_543185:
test byte ptr [esi + 040h], 020h
je short loc_54319b
fld dword ptr ds:[fZero]
mov dword ptr [esp + 02Ch], 0
jmp short loc_54319f
loc_54319b:
fld dword ptr [esp + 038h]
loc_54319f:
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
loc_543210:
pop esi
add esp, 01Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
