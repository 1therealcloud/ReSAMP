.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern fOne:byte
extern fZero:byte
public _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
public loc_542aa9
public loc_542abf
public loc_542ac3
public loc_542b3e
.text segment byte public use32 'CODE'
_ZN9CPhysical14ApplyTurnForceE7CVectorS0_:
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test al, 010h
jne near ptr loc_542b3e
test al, 040h
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
jne short loc_542aa9
mov eax, dword ptr [esi + 014h]
lea ecx, [esi + 0A4h]
push ecx
push eax
lea edx, [esp + 018h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
loc_542aa9:
test byte ptr [esi + 040h], 020h
je short loc_542abf
fld dword ptr ds:[fZero]
mov dword ptr [esp + 028h], 0
jmp short loc_542ac3
loc_542abf:
fld dword ptr [esp + 034h]
loc_542ac3:
fld dword ptr [esp + 02Ch]
mov ecx, dword ptr [esi + 090h]
fsub dword ptr [esp + 4]
lea edx, [esp + 020h]
push edx
lea eax, [esp + 014h]
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 030h], ecx
fld dword ptr [esp + 034h]
push eax
fsub dword ptr [esp + 010h]
lea ecx, [esp + 0Ch]
push ecx
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 038h]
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
loc_542b3e:
pop esi
add esp, 018h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
