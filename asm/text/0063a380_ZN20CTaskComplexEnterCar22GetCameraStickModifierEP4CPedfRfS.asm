.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad15AimWeaponUpDownEP4CPed:near
extern _ZN4CPad18AimWeaponLeftRightEP4CPed:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _twoPi:byte
extern fMinusOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858fe4:byte
extern unk_859998:byte
extern unk_86e678:byte
extern unk_86e684:byte
extern unk_86e690:byte
extern unk_86e694:byte
extern unk_8d2ecc:byte
public _ZN20CTaskComplexEnterCar22GetCameraStickModifierEP4CPedfRfS2_S2_S2_
public loc_63a3c7
public loc_63a458
public loc_63a4ae
public loc_63a4c0
public loc_63a4c4
public loc_63a4e4
public loc_63a4e7
public loc_63a500
public loc_63a50c
public loc_63a50f
public loc_63a571
public loc_63a587
public loc_63a58b
public loc_63a5aa
public loc_63a5c3
public loc_63a5db
public loc_63a5e8
public loc_63a5ee
public loc_63a60b
public loc_63a610
public loc_63a61f
public loc_63a63c
public loc_63a678
public loc_63a67a
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar22GetCameraStickModifierEP4CPedfRfS2_S2_S2_:
sub esp, 8
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_63a67a
cmp dword ptr [eax + 0594h], 3
je near ptr loc_63a67a
push ebp
push edi
push 0
call near ptr _ZN4CPad6GetPadEi
mov ebp, dword ptr [esp + 01Ch]
mov edi, eax
mov eax, dword ptr [ebp + 0598h]
add esp, 4
cmp eax, 1
jne short loc_63a3c7
push 1
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov edi, eax
loc_63a3c7:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
test eax, eax
je near ptr loc_63a678
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0322h
je short loc_63a458
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0322h
je short loc_63a458
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0324h
je short loc_63a458
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0334h
je short loc_63a458
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0327h
je short loc_63a458
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0328h
jne near ptr loc_63a678
loc_63a458:
push ebp
mov ecx, edi
call near ptr _ZN4CPad18AimWeaponLeftRightEP4CPed
movsx eax, ax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
je short loc_63a4c0
push ebp
mov ecx, edi
call near ptr _ZN4CPad15AimWeaponUpDownEP4CPed
movsx ecx, ax
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
je short loc_63a4c0
mov ecx, edi
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
je short loc_63a4ae
mov byte ptr [esi + 029h], 2
jmp short loc_63a4c4
loc_63a4ae:
mov ecx, edi
call near ptr _ZN4CPad8GetBrakeEv
test ax, ax
je short loc_63a4c4
mov byte ptr [esi + 029h], 1
jmp short loc_63a4c4
loc_63a4c0:
mov byte ptr [esi + 029h], 3
loc_63a4c4:
cmp byte ptr [esi + 029h], 3
je near ptr loc_63a678
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_63a4e4
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_63a4e7
loc_63a4e4:
fld dword ptr [ecx + 010h]
loc_63a4e7:
mov edi, dword ptr [ecx + 014h]
fsub dword ptr ds:[unk_858fe4]
mov eax, edi
test eax, eax
fstp dword ptr [esp + 0Ch]
lea edx, [eax + 030h]
jne short loc_63a500
lea edx, [ecx + 4]
loc_63a500:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_63a50c
add eax, 030h
jmp short loc_63a50f
loc_63a50c:
lea eax, [ebp + 4]
loc_63a50f:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fmul dword ptr [edi + 8]
fxch st(1)
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [edi]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fld dword ptr [esp + 01Ch]
fpatan
fmul dword ptr ds:[unk_86e690]
fstp dword ptr [esp + 018h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 4]
fchs
fcomp dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_63a571
fcomp dword ptr ds:[fZero]
fld dword ptr ds:[unk_86e694]
fnstsw ax
test ah, 041h
jne short loc_63a571
fchs
loc_63a571:
mov cl, byte ptr [esi + 029h]
cmp cl, 1
jne short loc_63a587
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[_Pi]
faddp st(1), st(0)
jmp short loc_63a58b
loc_63a587:
fsubr dword ptr [esp + 0Ch]
loc_63a58b:
mov edx, dword ptr [esp + 024h]
fld dword ptr [edx]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_63a5aa
fsub dword ptr ds:[_twoPi]
jmp short loc_63a5c3
loc_63a5aa:
fld dword ptr [edx]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_63a5c3
fadd dword ptr ds:[_twoPi]
loc_63a5c3:
fsub dword ptr [edx]
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_63a60b
cmp cl, 1
jne short loc_63a610
loc_63a5db:
fcom dword ptr ds:[unk_859998]
fnstsw ax
test ah, 041h
jp short loc_63a5ee
loc_63a5e8:
fmul dword ptr ds:[fMinusOne]
loc_63a5ee:
movzx ecx, cl
shl ecx, 2
fcom dword ptr [ecx + unk_86e684]
fnstsw ax
test ah, 041h
jne short loc_63a61f
fstp st(0)
fld dword ptr [ecx + unk_86e684]
jmp short loc_63a63c
loc_63a60b:
cmp cl, 1
jne short loc_63a5db
loc_63a610:
fcom dword ptr ds:[unk_858fe4]
fnstsw ax
test ah, 1
jne short loc_63a5ee
jmp short loc_63a5e8
loc_63a61f:
fld dword ptr [ecx + unk_86e684]
fchs
fstp dword ptr [esp + 01Ch]
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_63a63c
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_63a63c:
fmul dword ptr [ecx + unk_86e678]
mov eax, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 020h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [edx]
fcomp dword ptr ds:[unk_8d2ecc]
fnstsw ax
test ah, 041h
jne short loc_63a678
movzx eax, byte ptr [esi + 029h]
shl eax, 2
fld dword ptr [eax + unk_86e678]
fmul dword ptr [eax + unk_86e684]
mov eax, dword ptr [esp + 028h]
fsubr dword ptr [eax]
fstp dword ptr [eax]
loc_63a678:
pop edi
pop ebp
loc_63a67a:
pop esi
add esp, 8
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
