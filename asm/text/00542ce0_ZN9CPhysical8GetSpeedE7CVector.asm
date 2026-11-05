.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
public _ZN9CPhysical8GetSpeedE7CVector
public loc_542d30
.text segment byte public use32 'CODE'
_ZN9CPhysical8GetSpeedE7CVector:
sub esp, 024h
push esi
mov esi, ecx
test byte ptr [esi + 040h], 040h
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
jne short loc_542d30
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
loc_542d30:
fld dword ptr [esp + 030h]
lea ecx, [esp + 010h]
fsub dword ptr [esp + 4]
push ecx
lea edx, [esp + 034h]
push edx
fstp dword ptr [esp + 018h]
lea eax, [esp + 024h]
fld dword ptr [esp + 03Ch]
push eax
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 044h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esi + 050h]
fadd dword ptr [esi + 068h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esi + 054h]
fadd dword ptr [esi + 06Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esi + 058h]
fadd dword ptr [esi + 070h]
fstp dword ptr [esp + 044h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esi + 044h]
fadd dword ptr [eax]
add esp, 0Ch
fstp dword ptr [esp + 4]
fld dword ptr [eax + 4]
fadd dword ptr [esi + 048h]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 02Ch]
fadd dword ptr [esi + 04Ch]
fadd dword ptr [esi + 064h]
fld dword ptr [esp + 8]
fadd dword ptr [esi + 060h]
fld dword ptr [esp + 4]
fadd dword ptr [esi + 05Ch]
pop esi
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
add esp, 024h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
