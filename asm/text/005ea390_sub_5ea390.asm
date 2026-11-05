.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _eh_handler_5ea390:near
extern sub_616920:near
public sub_5ea390
public loc_5ea3dc
public loc_5ea3f4
public loc_5ea401
public loc_5ea548
public loc_5ea55d
public loc_5ea5a6
public loc_5ea5ad
.text segment byte public use32 'CODE'
sub_5ea390:
push -1
push offset _eh_handler_5ea390
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A0h
push ebx
push ebp
xor eax, eax
push esi
push edi
mov dword ptr [esp + 09Ch], eax
mov dword ptr [esp + 0A0h], eax
mov esi, dword ptr [esp + 0C4h]
cmp esi, eax
mov dword ptr [esp + 0B8h], eax
jne short loc_5ea3dc
lea ecx, [esp + 05Ch]
call near ptr _ZN7CMatrix8SetUnityEv
jmp short loc_5ea401
loc_5ea3dc:
cmp dword ptr [esi + 014h], eax
jne short loc_5ea3f4
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5ea3f4:
mov esi, dword ptr [esi + 014h]
push esi
lea ecx, [esp + 060h]
call near ptr _ZN7CMatrixaSERKS_
loc_5ea401:
mov esi, dword ptr [esp + 0C0h]
push esi
lea ecx, [esp + 060h]
push ecx
lea ecx, [esp + 04Ch]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
lea edx, [esi + 01Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], eax
lea eax, [esp + 014h]
mov dword ptr [esp + 018h], ecx
push eax
lea ecx, [esp + 060h]
mov dword ptr [esp + 020h], edx
push ecx
lea edx, [esp + 058h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 048h], edx
lea ecx, [esi + 028h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 04Ch], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], edx
lea edx, [esp + 020h]
mov dword ptr [esp + 024h], eax
push edx
lea eax, [esp + 06Ch]
mov dword ptr [esp + 02Ch], ecx
push eax
lea ecx, [esp + 040h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edi, dword ptr [eax]
mov ebx, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
add esi, 010h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 044h], edx
lea edx, [esp + 044h]
mov dword ptr [esp + 048h], eax
push edx
lea eax, [esp + 078h]
mov dword ptr [esp + 050h], ecx
push eax
lea ecx, [esp + 0C4h]
push ecx
mov dword ptr [esp + 074h], edi
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 074h]
fmul dword ptr [esp + 0F0h]
mov dword ptr [esp + 03Ch], ebx
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], ebp
fmul dword ptr [esp + 0F0h]
lea edx, [esp + 044h]
fld dword ptr [esp + 040h]
mov dword ptr [esp + 038h], edi
fmul dword ptr [esp + 0F0h]
push edx
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 06Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 070h]
fadd st(0), st(1)
fstp dword ptr [esp + 04Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 050h]
call near ptr sub_616920
fld dword ptr [esp + 050h]
mov esi, dword ptr [esp + 0F0h]
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 048h]
add esp, 028h
test eax, eax
je short loc_5ea548
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_5ea55d
loc_5ea548:
mov edx, dword ptr [esp + 024h]
fstp st(0)
mov eax, dword ptr [esp + 028h]
fstp st(0)
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], eax
loc_5ea55d:
mov ebx, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 038h]
push 0
push 0
push ebx
push edi
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 014h]
add esp, 014h
test ecx, ecx
mov eax, edx
mov dword ptr [esi + 055Ch], edx
mov dword ptr [esi + 0558h], eax
je short loc_5ea5a6
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_5ea5ad
loc_5ea5a6:
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 010h], eax
loc_5ea5ad:
push 0
push 0
push ebx
push edi
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esi + 055Ch]
add esp, 014h
fstp dword ptr [esi + 0558h]
lea ecx, [esp + 05Ch]
mov dword ptr [esp + 0B8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 0B0h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0ACh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
