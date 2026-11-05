.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern CVector__Sub:near
extern _Pi:byte
extern _ZN13CLocalisation15KickingWhenDownEv:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _minusPi:byte
extern _twoPi:byte
extern dotProduct:near
extern fMinusOne:byte
extern fZero:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_859ef8:byte
extern unk_8630f8:byte
extern unk_c1710c:byte
extern unk_c177ec:byte
public sub_61d6f0
public loc_61d706
public loc_61d795
public loc_61d798
public loc_61d7cd
public loc_61d80f
public loc_61d824
public loc_61d833
public loc_61d836
public loc_61d878
public loc_61d887
public loc_61d88a
public loc_61d8b0
public loc_61d8bb
public loc_61d8c3
public loc_61d8cb
public loc_61d901
public loc_61d932
public loc_61d935
public loc_61d94d
public loc_61d95a
public loc_61d967
public loc_61d9fb
public loc_61da0e
public loc_61da21
public loc_61da5c
public loc_61da67
public loc_61da79
public loc_61da7b
public loc_61daa3
public loc_61dac6
.text segment byte public use32 'CODE'
sub_61d6f0:
sub esp, 02Ch
push edi
mov edi, ecx
call near ptr _ZN13CLocalisation15KickingWhenDownEv
test al, al
jne short loc_61d706
pop edi
add esp, 02Ch
ret 4
loc_61d706:
movsx eax, byte ptr [edi + 024h]
fld dword ptr ds:[unk_c177ec]
sub eax, 4
imul eax, eax, 088h
push ebx
mov ebx, dword ptr [esp + 038h]
fadd dword ptr [eax + unk_c1710c]
push esi
fld dword ptr ds:[unk_858cc4]
mov esi, dword ptr [edi + 018h]
test esi, esi
fadd st(0), st(1)
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
fstp dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 0Ch]
je near ptr loc_61d8cb
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne near ptr loc_61d8bb
push 0
push 3
lea edx, [esp + 034h]
push edx
mov ecx, esi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov ecx, dword ptr [edi + 018h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_61d7cd
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_61d795
add eax, 030h
jmp short loc_61d798
loc_61d795:
lea eax, [ebx + 4]
loc_61d798:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858cc4]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
je short loc_61d7cd
mov esi, dword ptr [edi + 018h]
test dword ptr [esi + 046Ch], 04000000h
je near ptr loc_61d8c3
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 0Ch]
loc_61d7cd:
mov eax, dword ptr [edi + 018h]
mov eax, dword ptr [eax + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_61d80f
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0CFh
jne short loc_61d80f
mov esi, dword ptr [esi + 014h]
test esi, esi
je short loc_61d80f
fld dword ptr [esi + 020h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 010h]
fcompp
fnstsw ax
test ah, 041h
je near ptr loc_61dac6
loc_61d80f:
mov ecx, dword ptr [edi + 018h]
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_61d824
lea edx, [ebx + 4]
loc_61d824:
mov esi, dword ptr [edi + 018h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_61d833
add ecx, 030h
jmp short loc_61d836
loc_61d833:
lea ecx, [esi + 4]
loc_61d836:
fld dword ptr [ecx]
fsub dword ptr [edx]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fabs
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_61d8c3
mov ecx, esi
call near ptr CPlaceable__GetMatrix
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_61d878
lea edx, [ebx + 4]
loc_61d878:
mov esi, dword ptr [edi + 018h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_61d887
add ecx, 030h
jmp short loc_61d88a
loc_61d887:
lea ecx, [esi + 4]
loc_61d88a:
push eax
push edx
push ecx
lea ecx, [esp + 02Ch]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
push eax
call near ptr dotProduct
fabs
fcomp dword ptr [esp + 018h]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_61d8c3
loc_61d8b0:
pop esi
pop ebx
mov al, 1
pop edi
add esp, 02Ch
ret 4
loc_61d8bb:
cmp esi, dword ptr [ebx + 0568h]
je short loc_61d8b0
loc_61d8c3:
test esi, esi
jne near ptr loc_61dac6
loc_61d8cb:
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_61dac6
push ebp
mov ebp, dword ptr [ebx + 047Ch]
add ebp, 0130h
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 01Ch], 040490FDBh
xor edi, edi
loc_61d901:
mov esi, dword ptr [ebp + edi*4]
test esi, esi
je near ptr loc_61da7b
push 0
push 3
lea edx, [esp + 038h]
push edx
mov ecx, esi
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
cmp dword ptr [esi + 0530h], 037h
je short loc_61d94d
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_61d932
add eax, 030h
jmp short loc_61d935
loc_61d932:
lea eax, [ebx + 4]
loc_61d935:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858cc4]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne near ptr loc_61da7b
loc_61d94d:
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_61d95a
lea edx, [ebx + 4]
loc_61d95a:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_61d967
lea eax, [esi + 4]
loc_61d967:
fld dword ptr [eax]
fsub dword ptr [edx]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fabs
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp near ptr loc_61da79
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_61da7b
fld dword ptr [esp + 024h]
fchs
fld dword ptr [esp + 028h]
fpatan
fstp dword ptr [esp + 018h]
fld dword ptr [ebx + 0558h]
fsubr dword ptr [esp + 018h]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_61d9fb
fadd dword ptr ds:[_twoPi]
jmp short loc_61da0e
loc_61d9fb:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_61da0e
fsub dword ptr ds:[_twoPi]
loc_61da0e:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_61da21
fmul dword ptr ds:[fMinusOne]
loc_61da21:
fcom dword ptr ds:[unk_8630f8]
fnstsw ax
test ah, 5
jp short loc_61da79
mov eax, dword ptr [esp + 040h]
test eax, eax
je short loc_61da67
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_61da5c
fld dword ptr [esi + 0540h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
je short loc_61da67
loc_61da5c:
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_61da79
loc_61da67:
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 040h], esi
mov dword ptr [esp + 020h], eax
jmp short loc_61da7b
loc_61da79:
fstp st(0)
loc_61da7b:
inc edi
cmp edi, 010h
jl near ptr loc_61d901
mov eax, dword ptr [esp + 040h]
test eax, eax
pop ebp
je short loc_61daa3
mov ecx, dword ptr [esp + 01Ch]
pop esi
mov dword ptr [ebx + 055Ch], ecx
pop ebx
mov al, 1
pop edi
add esp, 02Ch
ret 4
loc_61daa3:
mov eax, dword ptr [ebx + 0568h]
test eax, eax
je short loc_61dac6
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_61dac6
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
je near ptr loc_61d8b0
loc_61dac6:
pop esi
pop ebx
xor al, al
pop edi
add esp, 02Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
