.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern _Pi:byte
extern _Z13FindPlayerPedi:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern __ftol2:near
extern _rand:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern g_waterCreatureMan:byte
extern random:near
extern randomf:near
extern sub_6e45b0:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b14:byte
extern unk_858b1c:byte
extern unk_858c4c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858cc4:byte
extern unk_858f14:byte
extern unk_8599b8:byte
extern unk_8d3698:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_6e4670
public loc_6e46af
public loc_6e46b2
public loc_6e46da
public loc_6e46dd
public loc_6e474f
public loc_6e4756
public loc_6e47ac
public loc_6e47be
public loc_6e47e1
public loc_6e47f0
public loc_6e47f3
public loc_6e482c
public loc_6e4834
public loc_6e485f
public loc_6e4865
public loc_6e488d
public loc_6e48a1
public loc_6e48fb
public loc_6e490c
public loc_6e492d
public loc_6e4973
public loc_6e4982
public loc_6e4985
public loc_6e49f5
public loc_6e4a2d
public loc_6e4a30
public loc_6e4aa9
public loc_6e4aaf
public loc_6e4ab1
public loc_6e4acb
public loc_6e4ad2
public loc_6e4af1
public loc_6e4b0e
public loc_6e4b11
public loc_6e4b29
public loc_6e4b4f
public loc_6e4b5d
public loc_6e4b5f
public loc_6e4b72
public loc_6e4b79
public loc_6e4b99
public loc_6e4b9c
public loc_6e4c2d
public loc_6e4c47
public loc_6e4c50
public loc_6e4c92
public loc_6e4c94
public loc_6e4ced
public loc_6e4d0f
public loc_6e4d12
public loc_6e4d3a
public loc_6e4d52
public loc_6e4dc9
public loc_6e4dd6
public loc_6e4de1
public loc_6e4df0
public loc_6e4df3
public loc_6e4e47
public loc_6e4e58
public loc_6e4e77
public loc_6e4e7f
public loc_6e4ead
public loc_6e4ebc
public loc_6e4ebf
public loc_6e4efd
.text segment byte public use32 'CODE'
sub_6e4670:
sub esp, 094h
push ebp
push esi
mov ebp, ecx
movzx esi, byte ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 01Ch]
imul esi, esi, 02Ch
push edi
add esi, offset unk_8d3698
mov ecx, 0Bh
lea edi, [esp + 048h]
rep movsd
xor esi, esi
cmp eax, esi
je near ptr loc_6e492d
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e46af
lea eax, [ecx + 030h]
jmp short loc_6e46b2
loc_6e46af:
add eax, 4
loc_6e46b2:
fld dword ptr [ebp + 020h]
fadd dword ptr [eax]
fstp dword ptr [esp + 014h]
fld dword ptr [ebp + 024h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [ebp + 028h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e46da
lea eax, [ecx + 030h]
jmp short loc_6e46dd
loc_6e46da:
add eax, 4
loc_6e46dd:
fsub dword ptr [eax + 8]
lea ecx, [esp + 03Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 014h]
fsub dword ptr [eax]
fstp dword ptr [esp + 03Ch]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
call near ptr _ZN7CVector15NormaliseAndMagEv
fst dword ptr [esp + 02Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6e4756
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 03Ch]
push esi
push esi
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 024h]
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
add esp, 014h
cmp ecx, esi
je short loc_6e474f
mov eax, dword ptr [esp + 010h]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6e4756
loc_6e474f:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 010h], ecx
loc_6e4756:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 5
jge short loc_6e47ac
mov edx, dword ptr [ebp + 01Ch]
mov eax, dword ptr [edx + 014h]
mov dword ptr [esp + 010h], eax
call near ptr _rand
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 060h]
fmulp st(1), st(0)
fadd dword ptr [esp + 060h]
fstp dword ptr [ebp + 014h]
loc_6e47ac:
mov eax, dword ptr [ebp + 01Ch]
fld dword ptr [ebp + 014h]
mov cl, byte ptr [eax + 0Eh]
test cl, cl
jle short loc_6e47be
fstp st(0)
fld dword ptr [eax + 018h]
loc_6e47be:
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_6e47e1
fld dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_858ca0]
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858f14]
loc_6e47e1:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 014h]
cmp eax, esi
je short loc_6e47f0
add eax, 030h
jmp short loc_6e47f3
loc_6e47f0:
lea eax, [ecx + 4]
loc_6e47f3:
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [eax]
fsub dword ptr ds:[unk_858c58]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fst dword ptr [esp + 010h]
mov dword ptr [esp + 028h], eax
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 024h], edx
fnstsw ax
test ah, 041h
jne short loc_6e482c
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], edx
jmp short loc_6e4834
loc_6e482c:
mov dword ptr [esp + 0Ch], 0
loc_6e4834:
fmul dword ptr [esp + 0A4h]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_6e4865
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6e485f
fld dword ptr [esp + 010h]
jmp short loc_6e4865
loc_6e485f:
fld dword ptr ds:[fZero]
loc_6e4865:
mov eax, dword ptr [ecx + 014h]
cmp eax, esi
je short loc_6e488d
add eax, 010h
mov edx, dword ptr [eax]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
mov dword ptr [esp + 038h], eax
jmp short loc_6e48a1
loc_6e488d:
fld dword ptr [ecx + 010h]
mov dword ptr [esp + 038h], 0
fsin
fchs
fld dword ptr [ecx + 010h]
fcos
loc_6e48a1:
fxch st(1)
mov eax, dword ptr [ecx + 014h]
cmp eax, esi
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
je short loc_6e48fb
fstp dword ptr [eax + 030h]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 038h], edx
jmp short loc_6e490c
loc_6e48fb:
mov eax, dword ptr [esp + 024h]
fstp dword ptr [ecx + 4]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
loc_6e490c:
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858c80]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6e4dd6
mov dword ptr [ebp + 01Ch], esi
jmp near ptr loc_6e4dd6
loc_6e492d:
mov al, byte ptr [ebp + 030h]
push ebx
xor bl, bl
test al, al
jne short loc_6e4973
mov al, byte ptr [ebp + 0Eh]
test al, al
jne short loc_6e4973
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 5
jp short loc_6e4973
push 040490FDBh
push 0C0490FDBh
call near ptr randomf
fstp dword ptr [ebp + 02Ch]
add esp, 8
mov bl, 1
loc_6e4973:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e4982
lea eax, [ecx + 030h]
jmp short loc_6e4985
loc_6e4982:
add eax, 4
loc_6e4985:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fld dword ptr [esp + 074h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6e4aaf
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jnp short loc_6e49f5
test bl, bl
jne short loc_6e49f5
mov al, byte ptr [ebp + 030h]
test al, al
je near ptr loc_6e4ab1
loc_6e49f5:
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr [ebp + 8]
call near ptr CPlaceable__getTopVector
fld dword ptr [esp + 074h]
fmul dword ptr [eax]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 074h]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 074h]
fmul dword ptr [eax + 8]
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e4a2d
lea eax, [ecx + 030h]
jmp short loc_6e4a30
loc_6e4a2d:
add eax, 4
loc_6e4a30:
fadd dword ptr [eax + 8]
push esi
fld dword ptr [esp + 020h]
push esi
fadd dword ptr [eax + 4]
push esi
fld dword ptr [esp + 024h]
push esi
fadd dword ptr [eax]
push esi
push esi
push esi
push 1
fstp dword ptr [esp + 060h]
lea edx, [esp + 050h]
push edx
fstp dword ptr [esp + 068h]
lea eax, [esp + 09Ch]
push eax
fstp dword ptr [esp + 070h]
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 050h]
push edx
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
je short loc_6e4aa9
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push esi
push esi
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [ebp + 02Ch]
add esp, 014h
mov byte ptr [ebp + 030h], 1
jmp short loc_6e4ab1
loc_6e4aa9:
mov byte ptr [ebp + 030h], 0
jmp short loc_6e4ab1
loc_6e4aaf:
fstp st(0)
loc_6e4ab1:
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 014h]
cmp eax, esi
je short loc_6e4acb
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
fstp dword ptr [esp + 014h]
jmp short loc_6e4ad2
loc_6e4acb:
mov eax, dword ptr [edx + 010h]
mov dword ptr [esp + 014h], eax
loc_6e4ad2:
fld dword ptr [esp + 014h]
fadd dword ptr ds:[_Pi]
fcomp dword ptr [ebp + 02Ch]
fnstsw ax
test ah, 5
jp short loc_6e4af1
fld dword ptr [ebp + 02Ch]
fsub dword ptr ds:[_twoPi]
jmp short loc_6e4b0e
loc_6e4af1:
fld dword ptr [esp + 014h]
fsub dword ptr ds:[_Pi]
fcomp dword ptr [ebp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_6e4b11
fld dword ptr [ebp + 02Ch]
fadd dword ptr ds:[_twoPi]
loc_6e4b0e:
fstp dword ptr [ebp + 02Ch]
loc_6e4b11:
fld dword ptr [ebp + 02Ch]
fsub dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_6e4b29
fchs
loc_6e4b29:
fcomp dword ptr [esp + 06Ch]
fnstsw ax
test ah, 041h
jne short loc_6e4b5d
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6e4b4f
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
jmp short loc_6e4b5f
loc_6e4b4f:
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 06Ch]
fstp dword ptr [esp + 014h]
jmp short loc_6e4b5f
loc_6e4b5d:
fstp st(0)
loc_6e4b5f:
mov ecx, dword ptr [edx + 014h]
cmp ecx, esi
je short loc_6e4b72
mov edx, dword ptr [esp + 014h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6e4b79
loc_6e4b72:
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 010h], eax
loc_6e4b79:
mov al, byte ptr [ebp + 030h]
test al, al
jne near ptr loc_6e4c50
push esi
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
cmp ecx, esi
je short loc_6e4b99
lea eax, [ecx + 030h]
jmp short loc_6e4b9c
loc_6e4b99:
add eax, 4
loc_6e4b9c:
fld dword ptr [esp + 02Ch]
lea ecx, [esp + 018h]
fsub dword ptr [eax + 8]
fld dword ptr [esp + 028h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fsub dword ptr [eax]
fstp dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
call near ptr _ZN7CVector15NormaliseAndMagEv
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_6e4c94
push 032h
push 023h
call near ptr random
push 01194h
push 07D0h
mov byte ptr [ebp + 0Eh], al
mov word ptr [ebp + 010h], si
call near ptr random
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
push esi
push esi
push ecx
push edx
mov word ptr [ebp + 012h], ax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [ebp + 02Ch]
mov al, byte ptr [ebp + 0Ch]
add esp, 024h
test al, al
je short loc_6e4c2d
cmp al, 1
je short loc_6e4c2d
cmp al, 2
jne short loc_6e4c92
loc_6e4c2d:
mov eax, dword ptr [ebp + 8]
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e4c47
mov edx, dword ptr [esp + 010h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_6e4c94
loc_6e4c47:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 010h], ecx
jmp short loc_6e4c94
loc_6e4c50:
mov al, byte ptr [ebp + 0Eh]
test al, al
jne short loc_6e4c94
push 03E8h
push esi
call near ptr random
add esp, 8
cmp eax, 8
jge short loc_6e4c94
push 0Fh
push 5
call near ptr random
push 09C4h
push 03E8h
mov byte ptr [ebp + 0Eh], al
mov word ptr [ebp + 010h], si
call near ptr random
add esp, 010h
mov word ptr [ebp + 012h], ax
jmp short loc_6e4c94
loc_6e4c92:
fstp st(0)
loc_6e4c94:
mov bl, byte ptr [ebp + 0Eh]
fld dword ptr [ebp + 014h]
test bl, bl
jle short loc_6e4d12
fld dword ptr [esp + 0A8h]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add word ptr [ebp + 010h], ax
mov cx, word ptr [ebp + 010h]
mov dx, word ptr [ebp + 012h]
movzx eax, cx
mov dword ptr [esp + 010h], eax
movzx eax, dx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
fidiv dword ptr [esp + 010h]
fsubr dword ptr ds:[fOne]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6e4ced
fstp st(0)
fld dword ptr ds:[fZero]
loc_6e4ced:
cmp cx, dx
movsx eax, bl
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b1c]
fmul st(0), st(1)
fmul st(0), st(2)
faddp st(2), st(0)
fstp st(0)
jb short loc_6e4d0f
mov byte ptr [ebp + 0Eh], 0
loc_6e4d0f:
fst dword ptr [ebp + 018h]
loc_6e4d12:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
pop ebx
je short loc_6e4d3a
add ecx, 010h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 038h], ecx
jmp short loc_6e4d52
loc_6e4d3a:
fld dword ptr [eax + 010h]
mov dword ptr [esp + 038h], 0
fsin
fchs
fld dword ptr [eax + 010h]
fcos
fstp dword ptr [esp + 034h]
loc_6e4d52:
fmul dword ptr [esp + 0A4h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 0A4h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 0A4h]
fstp dword ptr [esp + 044h]
fxch st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fmul st(0), st(1)
fld dword ptr [esp + 044h]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 028h]
fst dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
fld dword ptr [esp + 024h]
je short loc_6e4dc9
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 030h], edx
mov ecx, dword ptr [eax + 014h]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [eax + 014h]
fstp dword ptr [edx + 038h]
jmp short loc_6e4dd6
loc_6e4dc9:
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [eax + 8]
mov dword ptr [eax + 4], ecx
fstp dword ptr [eax + 0Ch]
loc_6e4dd6:
mov al, byte ptr [ebp + 0Ch]
cmp al, 3
je short loc_6e4de1
cmp al, 4
jne short loc_6e4e58
loc_6e4de1:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e4df0
lea eax, [ecx + 030h]
jmp short loc_6e4df3
loc_6e4df0:
add eax, 4
loc_6e4df3:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push 1
lea edi, [esp + 014h]
push edi
push eax
push edx
push ecx
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_6e4e58
mov eax, dword ptr [ebp + 8]
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 014h]
fsub dword ptr ds:[unk_858cc4]
cmp ecx, esi
je short loc_6e4e47
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 030h], edx
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 034h], edx
mov eax, dword ptr [eax + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_6e4e58
loc_6e4e47:
mov ecx, dword ptr [esp + 014h]
fstp dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
loc_6e4e58:
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [edx + 018h]
cmp eax, esi
je short loc_6e4e7f
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
cmp ecx, esi
push eax
je short loc_6e4e77
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_6e4e7f
loc_6e4e77:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_6e4e7f:
mov ecx, dword ptr [ebp + 8]
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [ebp + 8]
push ecx
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 8
cmp eax, esi
lea edx, [eax + 030h]
jne short loc_6e4ead
mov edx, offset unk_b6f02c
loc_6e4ead:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax + 014h]
cmp ecx, esi
je short loc_6e4ebc
lea eax, [ecx + 030h]
jmp short loc_6e4ebf
loc_6e4ebc:
add eax, 4
loc_6e4ebf:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8599b8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_6e4efd
push ebp
mov ecx, offset g_waterCreatureMan
call near ptr sub_6e45b0
loc_6e4efd:
pop edi
pop esi
pop ebp
add esp, 094h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
