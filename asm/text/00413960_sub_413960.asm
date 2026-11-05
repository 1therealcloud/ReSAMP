.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_40fc80:near
extern unk_858c10:byte
public sub_413960
public loc_413a79
public loc_413aab
public loc_413aad
.text segment byte public use32 'CODE'
sub_413960:
sub esp, 024h
push ebx
push esi
mov esi, dword ptr [esp + 030h]
push edi
mov edi, dword ptr [esp + 038h]
push esi
lea eax, [esp + 01Ch]
push edi
push eax
xor bl, bl
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
lea ecx, [esi + 010h]
push ecx
mov dword ptr [esp + 020h], edx
lea edx, [esp + 034h]
push edi
push edx
mov dword ptr [esp + 02Ch], eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
fmul dword ptr [ecx + 018h]
mov dword ptr [esp + 038h], eax
fld dword ptr [esp + 038h]
add esp, 018h
fmul dword ptr [ecx + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fabs
fcomp dword ptr ds:[unk_858c10]
fnstsw ax
test ah, 5
jp near ptr loc_413a79
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx]
fst dword ptr [esp + 03Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 4]
fst dword ptr [esp + 034h]
fld dword ptr [esp + 014h]
fsub dword ptr [ecx + 8]
fmul dword ptr [ecx + 01Ch]
fxch st(1)
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fabs
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 5
jp short loc_413a79
fld dword ptr [esp + 034h]
fld dword ptr [esp + 03Ch]
fld dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 048h]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
fsubp st(1), st(0)
fld st(2)
fmul st(0), st(3)
fsubp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fadd dword ptr [esp + 014h]
fld st(0)
fcomp dword ptr [ecx]
fnstsw ax
test ah, 1
jne short loc_413aab
mov edx, dword ptr [esp + 044h]
mov edi, dword ptr [esp + 04Ch]
mov byte ptr [edx], 1
fstp dword ptr [ecx]
push esi
mov ecx, edi
call near ptr sub_40fc80
fld dword ptr [esi + 028h]
fstp dword ptr [edi + 028h]
pop edi
pop esi
mov al, bl
pop ebx
add esp, 024h
ret
loc_413a79:
cmp byte ptr [ecx + 011h], 011h
jae short loc_413aad
mov edi, dword ptr [esp + 040h]
fld dword ptr [esi + 028h]
fcomp dword ptr [edi + 028h]
fnstsw ax
test ah, 041h
jne short loc_413aad
push esi
mov ecx, edi
call near ptr sub_40fc80
mov eax, dword ptr [esi + 028h]
mov dword ptr [edi + 028h], eax
mov byte ptr [edi + 023h], 03Ch
pop edi
pop esi
mov al, 1
pop ebx
add esp, 024h
ret
loc_413aab:
fstp st(0)
loc_413aad:
pop edi
pop esi
mov al, bl
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
