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
public _ZN9CPhysical10ApplyForceE7CVectorS0_b
public loc_542b7d
public loc_542bc1
public loc_542c20
public loc_542c4c
public loc_542c62
public loc_542c66
public loc_542cd7
.text segment byte public use32 'CODE'
_ZN9CPhysical10ApplyForceE7CVectorS0_b:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 024h]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esi + 040h]
test al, al
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
jns short loc_542b7d
mov dword ptr [esp + 0Ch], 0
loc_542b7d:
test al, 060h
jne short loc_542bc1
fld dword ptr [esi + 08Ch]
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fld dword ptr [esp + 8]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld dword ptr [esp + 8]
fadd dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
loc_542bc1:
mov eax, dword ptr [esi + 040h]
test al, 010h
jne near ptr loc_542cd7
mov cl, byte ptr [esp + 038h]
test cl, cl
je near ptr loc_542cd7
test al, 040h
mov ecx, dword ptr [esi + 090h]
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 038h], ecx
je short loc_542c20
fld dword ptr [esi + 0ACh]
fld st(0)
fmul dword ptr [esi + 08Ch]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fstp st(0)
jmp short loc_542c4c
loc_542c20:
mov eax, dword ptr [esi + 014h]
lea edx, [esi + 0A4h]
push edx
push eax
lea eax, [esp + 018h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
loc_542c4c:
test byte ptr [esi + 040h], 020h
je short loc_542c62
fld dword ptr ds:[fZero]
mov dword ptr [esp + 028h], 0
jmp short loc_542c66
loc_542c62:
fld dword ptr [esp + 034h]
loc_542c66:
fld dword ptr [esp + 02Ch]
lea ecx, [esp + 020h]
fsub dword ptr [esp + 4]
push ecx
lea edx, [esp + 014h]
push edx
fstp dword ptr [esp + 018h]
lea eax, [esp + 0Ch]
fld dword ptr [esp + 038h]
push eax
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 044h]
add esp, 0Ch
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 034h]
fadd dword ptr [esi + 050h]
fstp dword ptr [esi + 050h]
fld dword ptr [esp + 030h]
fadd dword ptr [esi + 054h]
fstp dword ptr [esi + 054h]
fld dword ptr [esp + 034h]
fadd dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
loc_542cd7:
pop esi
add esp, 018h
ret 01Ch
db 090h,090h
.text ends
end
