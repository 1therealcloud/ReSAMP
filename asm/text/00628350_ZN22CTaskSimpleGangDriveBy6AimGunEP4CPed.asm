.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Pi:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __CIasin:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_5fdc00:near
extern unk_858cb0:byte
extern unk_858fe4:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f338:byte
extern unk_b6f33c:byte
extern unk_b6f340:byte
public _ZN22CTaskSimpleGangDriveBy6AimGunEP4CPed
public loc_6283c8
public loc_6283cb
public loc_628409
public loc_628413
public loc_62841f
public loc_628422
public loc_628473
public loc_6284d1
public loc_6284dd
public loc_6284e2
public loc_6284fc
public loc_62850e
public loc_628520
public loc_628550
public loc_628561
public loc_628565
public loc_62859a
public loc_6285a9
public loc_6285ac
public loc_628645
public loc_628648
public loc_62866f
public loc_628672
public loc_6286ad
public loc_6286c7
public loc_6286ce
public loc_6286e3
public loc_628713
public loc_62871f
public loc_628734
public loc_628743
public loc_628755
public loc_628772
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy6AimGunEP4CPed:
sub esp, 034h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 048h]
mov edx, dword ptr [edi + 0528h]
lea eax, [edi + 050Ch]
mov ebp, ecx
and edx, 0FFFFFFFBh
mov ecx, edi
mov dword ptr [esp + 01Ch], eax
mov dword ptr [eax + 01Ch], edx
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_628473
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cx, word ptr [eax + unk_b6f1a8]
cmp cx, 031h
mov dword ptr [esp + 048h], 041A00000h
jne short loc_628409
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_6283c8
add ecx, 030h
jmp short loc_6283cb
loc_6283c8:
lea ecx, [edi + 4]
loc_6283cb:
fld dword ptr [ecx]
fsub dword ptr [eax + unk_b6f338]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + unk_b6f33c]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + unk_b6f340]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fadd dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 048h]
jmp short loc_628413
loc_628409:
cmp cx, 037h
jne near ptr loc_628772
loc_628413:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62841f
add eax, 030h
jmp short loc_628422
loc_62841f:
lea eax, [edi + 4]
loc_628422:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 038h], ecx
fld dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [eax + 8]
lea edx, [esp + 020h]
fadd dword ptr ds:[unk_858cb0]
push edx
mov edx, dword ptr [esp + 03Ch]
lea eax, [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 05Ch]
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, offset TheCamera
call near ptr _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_
jmp near ptr loc_628565
loc_628473:
mov esi, dword ptr [ebp + 034h]
test esi, esi
je near ptr loc_628520
fld dword ptr [ebp + 038h]
lea ebx, [ebp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6284e2
fld dword ptr [ebp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6284e2
fld dword ptr [ebp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6284e2
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne short loc_6284d1
push 0
push 3
lea edx, [esp + 028h]
push edx
mov ecx, esi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
jmp near ptr loc_628565
loc_6284d1:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6284dd
add eax, 030h
jmp short loc_62850e
loc_6284dd:
lea eax, [esi + 4]
jmp short loc_62850e
loc_6284e2:
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_6284fc
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6284fc:
mov esi, dword ptr [esi + 014h]
push ebx
lea edx, [esp + 03Ch]
push esi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
loc_62850e:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
jmp short loc_628561
loc_628520:
fld dword ptr [ebp + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_628550
fld dword ptr [ebp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_628550
fld dword ptr [ebp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_628565
loc_628550:
mov ecx, dword ptr [ebp + 038h]
mov edx, dword ptr [ebp + 03Ch]
mov eax, dword ptr [ebp + 040h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
loc_628561:
mov dword ptr [esp + 028h], eax
loc_628565:
push 0
push 016h
lea ecx, [esp + 034h]
push ecx
mov ecx, edi
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_62859a
lea ecx, [edi + 4]
loc_62859a:
test eax, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 02Ch], edx
je short loc_6285a9
add eax, 030h
jmp short loc_6285ac
loc_6285a9:
lea eax, [edi + 4]
loc_6285ac:
mov eax, dword ptr [eax + 4]
mov edx, dword ptr [esp + 02Ch]
mov ecx, eax
push ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esp + 028h]
push edx
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 058h]
mov eax, dword ptr [edi + 058Ch]
add esp, 010h
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_6286e3
cmp dword ptr [eax + 0590h], 9
jne near ptr loc_6286e3
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 034h]
fsub dword ptr [esp + 020h]
mov eax, dword ptr [esp + 028h]
fld dword ptr [esp + 030h]
push 0
fsub dword ptr [esp + 028h]
push edx
push ecx
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp]
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
mov eax, dword ptr [edi + 058Ch]
mov ecx, dword ptr [eax + 014h]
add esp, 010h
test ecx, ecx
je short loc_628645
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_628648
loc_628645:
fld dword ptr [eax + 010h]
loc_628648:
fsubr dword ptr [esp + 048h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fsin
fmul dword ptr [eax + 0648h]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
je short loc_62866f
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_628672
loc_62866f:
fld dword ptr [eax + 010h]
loc_628672:
fsubr dword ptr [esp + 048h]
mov ecx, dword ptr [eax + 014h]
fcos
fstp dword ptr [esp + 018h]
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [ecx + 018h]
fnstsw ax
test ah, 041h
je short loc_6286ad
fld dword ptr [ecx + 018h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6286ad
mov dword ptr [esp + 014h], 03F800000h
jmp short loc_6286ce
loc_6286ad:
fld dword ptr ds:[fMinusOne]
fcomp dword ptr [ecx + 018h]
fnstsw ax
test ah, 041h
jne short loc_6286c7
mov dword ptr [esp + 014h], 0BF800000h
jmp short loc_6286ce
loc_6286c7:
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [esp + 014h], ecx
loc_6286ce:
fld dword ptr [esp + 014h]
call near ptr __CIasin
fmul dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_6286e3:
mov edx, dword ptr [ebp + 02Ch]
mov ax, word ptr [edx + 02Ch]
cmp ax, 0E7h
mov byte ptr [esp + 014h], 0
je short loc_628734
cmp ax, 0ECh
je short loc_628734
cmp ax, 0EBh
je short loc_62871f
cmp ax, 0E8h
je short loc_62871f
cmp ax, 0EAh
je short loc_628713
cmp ax, 0EEh
jne short loc_628755
loc_628713:
fld dword ptr [esp + 048h]
fsub dword ptr ds:[_Pi]
jmp short loc_628743
loc_62871f:
fld dword ptr [esp + 048h]
mov byte ptr [esp + 014h], 1
fadd dword ptr ds:[unk_858fe4]
fstp dword ptr [esp + 048h]
jmp short loc_628755
loc_628734:
fld dword ptr [esp + 048h]
mov byte ptr [esp + 014h], 1
fsub dword ptr ds:[unk_858fe4]
loc_628743:
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 010h]
loc_628755:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 048h]
push 0BF800000h
push eax
push ecx
mov ecx, dword ptr [esp + 028h]
push edx
call near ptr sub_5fdc00
loc_628772:
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret 4
db 090h,090h,090h,090h
.text ends
end
