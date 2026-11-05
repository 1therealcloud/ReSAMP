.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
public sub_542e20
public loc_542e3e
public loc_542fd2
.text segment byte public use32 'CODE'
sub_542e20:
sub esp, 03Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test ah, 020h
je short loc_542e3e
xor eax, eax
mov dword ptr [esi + 058h], eax
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 050h], eax
pop esi
add esp, 03Ch
ret
loc_542e3e:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [esi + 050h]
push eax
lea ecx, [esp + 014h]
push ecx
fstp dword ptr [esp + 018h]
lea edx, [esp + 0Ch]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push edx
fmul dword ptr [esi + 054h]
fstp dword ptr [esp + 020h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 058h]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
fadd dword ptr [eax]
lea ecx, [esp + 028h]
fstp dword ptr [eax]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
add eax, 010h
push eax
lea eax, [esp + 020h]
push eax
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 024h], edx
fadd dword ptr [eax + 010h]
lea ecx, [esp + 034h]
fstp dword ptr [eax + 010h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 014h]
fstp dword ptr [eax + 014h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 018h]
fstp dword ptr [eax + 018h]
mov eax, dword ptr [esi + 014h]
add eax, 020h
push eax
lea eax, [esp + 02Ch]
push eax
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 030h], edx
fadd dword ptr [eax + 020h]
add esp, 024h
fstp dword ptr [eax + 020h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 024h]
fstp dword ptr [eax + 024h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 028h]
fstp dword ptr [eax + 028h]
mov al, byte ptr [esi + 040h]
test al, 060h
jne near ptr loc_542fd2
fld dword ptr [esi + 0A4h]
mov eax, dword ptr [esi + 014h]
fchs
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
push ecx
fld dword ptr [esi + 0A8h]
push eax
fchs
lea edx, [esp + 030h]
fstp dword ptr [esp + 028h]
fld dword ptr [esi + 0ACh]
push edx
fchs
fstp dword ptr [esp + 030h]
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
push eax
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 048h]
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
mov dword ptr [esp + 024h], edx
fadd dword ptr [eax + 030h]
add esp, 018h
fstp dword ptr [eax + 030h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
mov esi, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
loc_542fd2:
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
