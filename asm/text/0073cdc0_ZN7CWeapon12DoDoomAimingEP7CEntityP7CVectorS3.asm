.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fZero:byte
extern sub_5e0730:near
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858ce8:byte
extern unk_872c30:byte
public _ZN7CWeapon12DoDoomAimingEP7CEntityP7CVectorS3_
public loc_73ce45
public loc_73cea7
public loc_73ceca
public loc_73ceeb
public loc_73cf0e
public loc_73cf2f
public loc_73cf52
public loc_73cf73
public loc_73cf92
public loc_73cfeb
public loc_73d00a
public loc_73d03a
public loc_73d04e
public loc_73d091
public loc_73d093
public loc_73d0d5
public loc_73d0d8
public loc_73d138
public loc_73d145
public loc_73d152
public loc_73d15e
public loc_73d161
public loc_73d189
public loc_73d18c
public loc_73d1b2
public loc_73d1c7
public loc_73d1ca
.text segment byte public use32 'CODE'
_ZN7CWeapon12DoDoomAimingEP7CEntityP7CVectorS3_:
sub esp, 094h
mov eax, dword ptr [esp + 0A0h]
fld dword ptr [eax]
push edi
mov edi, dword ptr [esp + 0A0h]
fsub dword ptr [edi]
push 0
fld dword ptr [eax + 4]
push 0
fsub dword ptr [edi + 4]
push 1
fld dword ptr [eax + 8]
push 1
fsub dword ptr [edi + 8]
push 0
fld st(0)
lea eax, [esp + 040h]
fmul st(0), st(1)
push eax
fld st(2)
push 0Fh
fmul st(0), st(3)
lea ecx, [esp + 020h]
push ecx
push 1
faddp st(1), st(0)
push ecx
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp]
push edi
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
xor eax, eax
add esp, 02Ch
cmp word ptr [esp + 4], ax
mov dword ptr [esp + 010h], 0461C4000h
mov dword ptr [esp + 0Ch], eax
jle near ptr loc_73d1ca
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0A8h]
loc_73ce45:
movsx ebx, ax
mov eax, dword ptr [esp + ebx*4 + 038h]
cmp esi, eax
lea ebx, [esp + ebx*4 + 038h]
je near ptr loc_73d093
push 03EC90FDBh
push eax
mov ecx, esi
call near ptr sub_5e0730
test al, al
je near ptr loc_73d093
mov edx, dword ptr [ebx]
mov al, byte ptr [edx + 036h]
shr al, 3
cmp al, 6
je near ptr loc_73d093
cmp al, 7
je near ptr loc_73d093
cmp al, 5
je near ptr loc_73d093
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_73cea7
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cea7:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 024h], ecx
jne short loc_73ceca
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73ceca:
mov eax, dword ptr [edi + 014h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_73ceeb
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73ceeb:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov edx, dword ptr [esi + 014h]
mov dword ptr [esp + 014h], edx
jne short loc_73cf0e
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cf0e:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esp + 02Ch], ecx
jne short loc_73cf2f
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cf2f:
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [ebx]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_73cf52
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cf52:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov edx, dword ptr [edi + 014h]
mov dword ptr [esp + 028h], edx
jne short loc_73cf73
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cf73:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebp, dword ptr [esi + 014h]
jne short loc_73cf92
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cf92:
mov edx, dword ptr [esp + 014h]
fld dword ptr [edx + 030h]
mov eax, dword ptr [esp + 02Ch]
fsub dword ptr [eax + 030h]
mov ecx, dword ptr [esp + 024h]
fld dword ptr [ecx + 030h]
mov edx, dword ptr [esp + 034h]
fsub dword ptr [edx + 030h]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 028h]
fmulp st(1), st(0)
fld dword ptr [ebp + 034h]
fsub dword ptr [eax + 034h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld dword ptr [ecx + 034h]
fsub dword ptr [edx + 034h]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 014h]
jne short loc_73cfeb
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73cfeb:
mov edi, dword ptr [ebx]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebp, dword ptr [esi + 014h]
jne short loc_73d00a
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_73d00a:
mov edx, dword ptr [edi + 014h]
fld dword ptr [ebp + 038h]
fsub dword ptr [edx + 038h]
mov ecx, esi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_73d03a
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [ebx]
mov edi, eax
call near ptr CPlaceable__GetMatrix
fld dword ptr [edi + 038h]
fsub dword ptr [eax + 038h]
fchs
jmp short loc_73d04e
loc_73d03a:
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [ebx]
mov edi, eax
call near ptr CPlaceable__GetMatrix
fld dword ptr [edi + 038h]
fsub dword ptr [eax + 038h]
loc_73d04e:
fld dword ptr ds:[unk_858ce8]
mov edi, dword ptr [esp + 0ACh]
fmul st(0), st(1)
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_73d091
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fsqrt
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_73d091
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], eax
jmp short loc_73d093
loc_73d091:
fstp st(0)
loc_73d093:
mov eax, dword ptr [esp + 018h]
inc eax
cmp ax, word ptr [esp + 010h]
mov dword ptr [esp + 018h], eax
jl near ptr loc_73ce45
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_872c30]
fnstsw ax
test ah, 5
jp near ptr loc_73d1c7
movsx esi, word ptr [esp + 020h]
mov eax, dword ptr [esp + esi*4 + 038h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [esp + esi*4 + 038h]
je short loc_73d0d5
lea eax, [ecx + 030h]
jmp short loc_73d0d8
loc_73d0d5:
add eax, 4
loc_73d0d8:
push 1
push 0
push 0
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 09Ch]
push edx
push eax
push edi
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
jne near ptr loc_73d1c7
mov ebp, dword ptr [esp + 0B0h]
fld dword ptr [ebp + 4]
mov eax, dword ptr [esi]
fsub dword ptr [edi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fld dword ptr [ebp]
fsub dword ptr [edi]
lea ebx, [ecx + 030h]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
jne short loc_73d138
lea ebx, [eax + 4]
loc_73d138:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_73d145
lea esi, [eax + 4]
loc_73d145:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_73d152
lea edx, [eax + 4]
loc_73d152:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_73d15e
add ecx, 030h
jmp short loc_73d161
loc_73d15e:
lea ecx, [eax + 4]
loc_73d161:
fld dword ptr [ecx + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fsub dword ptr [edi + 4]
fld dword ptr [edx + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [esi]
fsub dword ptr [edi]
fld dword ptr [ebx]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
je short loc_73d189
add ecx, 030h
jmp short loc_73d18c
loc_73d189:
lea ecx, [eax + 4]
loc_73d18c:
fld dword ptr [ecx + 8]
mov cl, byte ptr [eax + 036h]
fadd dword ptr ds:[unk_858c24]
and cl, 7
cmp cl, 3
jne short loc_73d1b2
test dword ptr [eax + 046Ch], 04000000h
je short loc_73d1b2
fsub dword ptr ds:[unk_858c98]
loc_73d1b2:
fxch st(2)
fdiv st(0), st(1)
fxch st(2)
fsub dword ptr [edi + 8]
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [edi + 8]
fstp dword ptr [ebp + 8]
fstp st(0)
loc_73d1c7:
pop esi
pop ebp
pop ebx
loc_73d1ca:
pop edi
add esp, 094h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
