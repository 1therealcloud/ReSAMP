.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CVector15NormaliseAndMagEv:near
extern _ZNK10CColSphere12IntersectRayERK7CVectorS2_RS0_S3_:near
extern fMinusOne:byte
extern sub_5f1670:near
extern sub_5f1fa0:near
extern sub_5f3c20:near
extern unk_858cdc:byte
extern unk_8d22b0:byte
public sub_5f5a30
public loc_5f5a4b
public loc_5f5a4e
public loc_5f5aee
public loc_5f5afa
public loc_5f5afd
public loc_5f5b70
public loc_5f5bc0
public loc_5f5bd4
public loc_5f5bec
public loc_5f5c00
public loc_5f5c7d
public loc_5f5cf8
public loc_5f5cfa
public loc_5f5d5c
.text segment byte public use32 'CODE'
sub_5f5a30:
sub esp, 0D0h
push esi
mov esi, dword ptr [esp + 0D8h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
je short loc_5f5a4b
add eax, 030h
jmp short loc_5f5a4e
loc_5f5a4b:
lea eax, [esi + 4]
loc_5f5a4e:
mov ecx, dword ptr [eax]
mov edi, dword ptr [esp + 0E4h]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 0E0h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], edx
lea edx, [esp + 064h]
push edx
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push edi
push esi
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 038h], ecx
call near ptr sub_5f3c20
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
add esp, 0Ch
lea ecx, [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
call near ptr _ZN7CVector15NormaliseAndMagEv
lea eax, [esp + 03Ch]
fstp st(0)
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esp + 014h]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 074h]
call near ptr _ZNK10CColSphere12IntersectRayERK7CVectorS2_RS0_S3_
test al, al
jne short loc_5f5aee
pop edi
mov al, 1
pop esi
add esp, 0D0h
ret
loc_5f5aee:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5f5afa
add eax, 030h
jmp short loc_5f5afd
loc_5f5afa:
lea eax, [esi + 4]
loc_5f5afd:
mov ecx, dword ptr [eax + 8]
push ebx
push ebp
lea edx, [esp + 080h]
push edx
mov esi, ecx
push edi
push esi
mov dword ptr [esp + 044h], ecx
call near ptr sub_5f1fa0
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 0C0h]
push ecx
lea edx, [esp + 094h]
push edx
push esi
call near ptr sub_5f1670
fld dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 010Ch]
fld dword ptr [esp + 040h]
mov ebp, dword ptr [esp + 034h]
fld dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 038h]
mov dword ptr [eax], 0
mov ecx, dword ptr ds:[unk_8d22b0]
add esp, 01Ch
mov dword ptr [esp + 03Ch], ecx
mov byte ptr [esp + 013h], 1
xor edi, edi
lea ecx, [esp + 0B4h]
mov edi, edi
loc_5f5b70:
fld st(2)
xor edx, edx
fmul dword ptr [ecx - 4]
fld st(2)
fmul dword ptr [ecx]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [esp + edi*4 + 05Ch]
fst dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ecx - 4]
fld dword ptr [esp + 030h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [esp + edi*4 + 05Ch]
fstp dword ptr [esp + 038h]
fcom dword ptr [esp + 03Ch]
fnstsw ax
test ah, 041h
jne short loc_5f5bc0
fstp st(0)
mov edx, 1
jmp short loc_5f5bd4
loc_5f5bc0:
fld dword ptr [esp + 03Ch]
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5f5bd4
or edx, 0FFFFFFFFh
loc_5f5bd4:
fld dword ptr [esp + 038h]
xor esi, esi
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 041h
jne short loc_5f5bec
mov esi, 1
jmp short loc_5f5c00
loc_5f5bec:
fld dword ptr [esp + 03Ch]
fchs
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jne short loc_5f5c00
or esi, 0FFFFFFFFh
loc_5f5c00:
test edx, edx
jl short loc_5f5c7d
test esi, esi
jge near ptr loc_5f5d5c
test edx, edx
jle short loc_5f5c7d
fld dword ptr [esp + 014h]
fmul dword ptr [ecx - 4]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fcom dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne near ptr loc_5f5cf8
fdivr dword ptr ds:[fMinusOne]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 054h], ebp
mov dword ptr [esp + 058h], ebx
mov dword ptr [esp + 050h], edx
fmul dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fld dword ptr [esp + 054h]
fmul st(0), st(2)
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fmul st(0), st(2)
fstp dword ptr [esp + 058h]
faddp st(4), st(0)
fstp st(0)
fld dword ptr [esp + 054h]
faddp st(2), st(0)
fadd dword ptr [esp + 058h]
jmp short loc_5f5cfa
loc_5f5c7d:
test esi, esi
jle short loc_5f5cfa
fld dword ptr [esp + 014h]
fmul dword ptr [ecx - 4]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fcom dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne short loc_5f5cf8
fdivr dword ptr ds:[fMinusOne]
mov dword ptr [esp + 048h], ebp
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 04Ch], ebx
mov dword ptr [esp + 044h], eax
fmul dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fld dword ptr [esp + 048h]
fmul st(0), st(2)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 04Ch]
fadd st(0), st(4)
fstp dword ptr [esp + 02Ch]
fstp st(0)
fld dword ptr [esp + 048h]
fadd st(0), st(2)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 04Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 034h]
jmp short loc_5f5cfa
loc_5f5cf8:
fstp st(0)
loc_5f5cfa:
inc edi
add ecx, 0Ch
cmp edi, 4
jl near ptr loc_5f5b70
fstp dword ptr [esp + 028h]
mov al, byte ptr [esp + 013h]
mov ecx, dword ptr [esp + 0F0h]
fstp dword ptr [esp + 024h]
pop ebp
xor edx, edx
fsubr dword ptr [esp + 028h]
test al, al
fld dword ptr [esp + 02Ch]
pop ebx
fsub dword ptr [esp + 01Ch]
sete dl
fld dword ptr [esp + 02Ch]
pop edi
fsub dword ptr [esp + 01Ch]
mov al, dl
pop esi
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
fstp dword ptr [ecx]
add esp, 0D0h
ret
loc_5f5d5c:
pop ebp
fstp dword ptr [esp + 024h]
xor al, al
xor edx, edx
fstp dword ptr [esp + 020h]
test al, al
pop ebx
fstp st(0)
sete dl
pop edi
mov al, dl
pop esi
add esp, 0D0h
ret
db 090h,090h,090h,090h
.text ends
end
