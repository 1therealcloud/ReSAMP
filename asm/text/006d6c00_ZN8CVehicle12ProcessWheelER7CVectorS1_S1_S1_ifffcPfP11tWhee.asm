.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858a48:byte
extern unk_858b1c:byte
extern unk_858b4c:byte
extern unk_858b58:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858fcc:byte
extern unk_8d34b4:byte
extern unk_8d34b8:byte
extern unk_8d34c0:byte
extern unk_8d34c4:byte
extern unk_c1cdac:byte
extern unk_c1cdad:byte
extern unk_c1cdae:byte
extern unk_c2b9cc:byte
public _ZN8CVehicle12ProcessWheelER7CVectorS1_S1_S1_ifffcPfP11tWheelStatet
public loc_6d6c55
public loc_6d6c74
public loc_6d6c7b
public loc_6d6cc5
public loc_6d6ce1
public loc_6d6d4f
public loc_6d6d59
public loc_6d6dab
public loc_6d6daf
public loc_6d6dea
public loc_6d6e17
public loc_6d6e88
public loc_6d6e99
public loc_6d6ec0
public loc_6d6ece
public loc_6d6efd
public loc_6d6f12
public loc_6d6f30
public loc_6d6f32
public loc_6d6f87
public loc_6d6f8b
public loc_6d6fad
public loc_6d6faf
public loc_6d6fb6
public loc_6d6fd5
public loc_6d6fe9
public loc_6d6fff
public loc_6d701a
public loc_6d703c
public loc_6d70d8
public loc_6d70ed
public loc_6d7141
public loc_6d71bf
public loc_6d71da
public loc_6d721c
public loc_6d722e
public loc_6d724c
public loc_6d728d
public loc_6d7291
public loc_6d739f
.text segment byte public use32 'CODE'
_ZN8CVehicle12ProcessWheelER7CVectorS1_S1_S1_ifffcPfP11tWheelStatet:
sub esp, 048h
fld dword ptr ds:[fZero]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 058h]
fld dword ptr [esi + 4]
mov ebx, ecx
mov ecx, dword ptr [esp + 060h]
fmul dword ptr [ecx + 4]
push edi
fld dword ptr [esi]
mov dword ptr [esp + 014h], ebx
fmul dword ptr [ecx]
mov dword ptr [esp + 010h], 0
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 074h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6d6c55
mov byte ptr ds:[unk_c1cdae], 1
jmp short loc_6d6c74
loc_6d6c55:
fld dword ptr [esp + 070h]
mov byte ptr ds:[unk_c1cdae], 0
fcomp dword ptr ds:[fZero]
mov byte ptr ds:[unk_c1cdad], 1
fnstsw ax
test ah, 044h
jp short loc_6d6c7b
loc_6d6c74:
mov byte ptr ds:[unk_c1cdad], 0
loc_6d6c7b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ebp, dword ptr [esp + 084h]
fmul dword ptr [esp + 078h]
mov eax, dword ptr [ebp]
test eax, eax
fstp dword ptr [esp + 078h]
je short loc_6d6ce1
cmp eax, 1
fld dword ptr [esp + 078h]
mov edx, dword ptr [ebx + 0384h]
fmul dword ptr [edx + 0A4h]
mov byte ptr ds:[unk_c1cdac], 1
fstp dword ptr [esp + 078h]
jne short loc_6d6ce1
mov al, byte ptr [ebx + 036h]
shr al, 3
test al, al
je short loc_6d6cc5
cmp al, 8
jne short loc_6d6ce1
loc_6d6cc5:
fld dword ptr [ebx + 049Ch]
fabs
fmul dword ptr ds:[unk_8d34c4]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 078h]
fstp dword ptr [esp + 078h]
loc_6d6ce1:
mov edi, dword ptr [esp + 060h]
mov dword ptr [ebp], 0
fld dword ptr [edi + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [edi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [edi]
fmul dword ptr [ecx]
faddp st(1), st(0)
fst dword ptr [esp + 064h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6d6daf
cmp word ptr [esp + 088h], 1
fstp st(0)
fstp st(0)
fild dword ptr [esp + 06Ch]
fdivr dword ptr [esp + 064h]
fchs
fst dword ptr [esp + 018h]
jne short loc_6d6dab
fstp st(0)
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[unk_8d34b8]
fnstsw ax
test ah, 5
jp short loc_6d6d4f
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 064h], eax
jmp short loc_6d6d59
loc_6d6d4f:
mov ecx, dword ptr ds:[unk_8d34b8]
mov dword ptr [esp + 064h], ecx
loc_6d6d59:
fld dword ptr ds:[unk_8d34b4]
mov edx, dword ptr ds:[unk_8d34b4]
fmul dword ptr ds:[fMinusOne]
mov dword ptr [esp + 060h], edx
fstp dword ptr [esp + 088h]
call near ptr _rand
mov dword ptr [esp + 084h], eax
fild dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 088h]
fmulp st(1), st(0)
fadd dword ptr [esp + 088h]
fmul dword ptr [esp + 064h]
fadd dword ptr [esp + 018h]
loc_6d6dab:
fld dword ptr [esp + 074h]
loc_6d6daf:
mov dl, byte ptr ds:[unk_c1cdad]
test dl, dl
je short loc_6d6e17
mov eax, dword ptr [esp + 070h]
fstp st(0)
fcom dword ptr ds:[fZero]
mov dword ptr [esp + 010h], eax
fnstsw ax
test ah, 041h
jne short loc_6d6dea
fcom dword ptr [esp + 078h]
fnstsw ax
test ah, 041h
jne near ptr loc_6d6f32
fstp st(0)
fld dword ptr [esp + 078h]
jmp near ptr loc_6d6f32
loc_6d6dea:
fld dword ptr [esp + 078h]
fchs
fstp dword ptr [esp + 088h]
fcom dword ptr [esp + 088h]
fnstsw ax
test ah, 5
jp near ptr loc_6d6f32
fstp st(0)
fld dword ptr [esp + 088h]
jmp near ptr loc_6d6f32
loc_6d6e17:
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6d6f30
fild dword ptr [esp + 06Ch]
mov al, byte ptr ds:[unk_c1cdae]
test al, al
fdivr dword ptr [esp + 05Ch]
fchs
fstp dword ptr [esp + 010h]
jne near ptr loc_6d6ece
fld dword ptr [ebx + 049Ch]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_6d6ece
mov eax, dword ptr [ebx + 0590h]
fstp st(0)
cmp eax, 9
jne short loc_6d6e88
fld dword ptr ds:[unk_c2b9cc]
mov ecx, dword ptr [ebx + 0384h]
fmul dword ptr ds:[unk_858cc8]
fld dword ptr [ecx + 4]
fadd dword ptr ds:[unk_858a48]
fdivp st(1), st(0)
jmp short loc_6d6ece
loc_6d6e88:
cmp dword ptr [ebx + 0594h], 4
jne short loc_6d6e99
fld dword ptr ds:[fZero]
jmp short loc_6d6ece
loc_6d6e99:
mov ecx, dword ptr [ebx + 0384h]
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[unk_858b58]
fld dword ptr ds:[unk_c2b9cc]
fdiv dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_6d6ec0
fmul dword ptr ds:[unk_858b1c]
jmp short loc_6d6ece
loc_6d6ec0:
cmp word ptr [ebx + 022h], 01B9h
jne short loc_6d6ece
fmul dword ptr ds:[unk_858cc4]
loc_6d6ece:
fcom dword ptr [esp + 078h]
fnstsw ax
test ah, 041h
jp short loc_6d6f12
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d6efd
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6d6f30
fstp dword ptr [esp + 010h]
jmp short loc_6d6f32
loc_6d6efd:
fchs
fld dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d6f30
fstp dword ptr [esp + 010h]
jmp short loc_6d6f32
loc_6d6f12:
fstp st(0)
fld dword ptr [esp + 05Ch]
fabs
fcomp dword ptr ds:[unk_858b4c]
fnstsw ax
test ah, 041h
jne short loc_6d6f32
mov dword ptr [ebp], 3
jmp short loc_6d6f32
loc_6d6f30:
fstp st(0)
loc_6d6f32:
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fst dword ptr [esp + 088h]
fld dword ptr [esp + 078h]
fmul dword ptr [esp + 078h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6d701a
cmp dword ptr [ebp], 3
je short loc_6d6fb6
fld dword ptr ds:[unk_8d34c0]
fld dword ptr [esp + 05Ch]
fcomp dword ptr ds:[unk_858fcc]
fnstsw ax
test ah, 041h
jne short loc_6d6f8b
mov al, byte ptr [esp + 07Ch]
test al, al
je short loc_6d6f87
cmp al, 2
jne short loc_6d6f8b
loc_6d6f87:
fld st(0)
faddp st(1), st(0)
loc_6d6f8b:
test dl, dl
je short loc_6d6fad
fld dword ptr [esp + 010h]
fabs
fxch st(1)
fmul dword ptr [esp + 078h]
fcompp
fnstsw ax
test ah, 5
jp short loc_6d6faf
mov dword ptr [ebp], 1
jmp short loc_6d6fb6
loc_6d6fad:
fstp st(0)
loc_6d6faf:
mov dword ptr [ebp], 2
loc_6d6fb6:
mov al, byte ptr ds:[unk_c1cdac]
test al, al
mov edx, dword ptr [ebx + 0384h]
fld dword ptr [edx + 0A4h]
je short loc_6d6fd5
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_6d6fff
loc_6d6fd5:
cmp dword ptr [ebp], 1
jne short loc_6d6fff
mov al, byte ptr [ebx + 036h]
shr al, 3
test al, al
je short loc_6d6fe9
cmp al, 8
jne short loc_6d6fff
loc_6d6fe9:
fld dword ptr [ebx + 049Ch]
fabs
fmul dword ptr ds:[unk_8d34c4]
fsubr dword ptr ds:[fOne]
fmulp st(1), st(0)
loc_6d6fff:
fld dword ptr [esp + 088h]
fsqrt
fdivp st(1), st(0)
fmul dword ptr [esp + 078h]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fmulp st(1), st(0)
loc_6d701a:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6d703c
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6d739f
loc_6d703c:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [esi]
mov ecx, dword ptr [eax + 0384h]
xor dl, dl
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 048h]
fld st(0)
fmul dword ptr [edi]
fstp dword ptr [esp + 04Ch]
fld st(0)
fmul dword ptr [edi + 4]
fstp dword ptr [esp + 050h]
fmul dword ptr [edi + 8]
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 028h]
mov edi, dword ptr [esp + 028h]
fld dword ptr [esp + 050h]
mov dword ptr [esp + 01Ch], edi
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 02Ch]
fadd dword ptr [esp + 048h]
mov dword ptr [esp + 020h], ebp
fstp dword ptr [esp + 030h]
fld dword ptr [ecx + 0C4h]
mov ebx, dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 024h], ebx
fnstsw ax
test ah, 041h
jne short loc_6d7141
mov al, byte ptr ds:[unk_c1cdae]
test al, al
je short loc_6d70d8
fld dword ptr [ecx + 0C4h]
jmp short loc_6d70ed
loc_6d70d8:
mov al, byte ptr ds:[unk_c1cdad]
test al, al
je short loc_6d7141
fld dword ptr [ecx + 0C4h]
fmul dword ptr ds:[unk_858b8c]
loc_6d70ed:
fld st(0)
mov dl, 1
fmul dword ptr [esi]
fld st(1)
fmul dword ptr [esi + 4]
fstp dword ptr [esp + 050h]
fxch st(1)
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 054h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 028h]
fsub st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 054h]
fstp dword ptr [esp + 024h]
loc_6d7141:
test dl, dl
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 034h], eax
fmul dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esp + 024h]
faddp st(1), st(0)
mov dword ptr [esp + 03Ch], eax
fld dword ptr [esp + 028h]
mov ecx, ebp
fmul dword ptr [esp + 028h]
mov esi, ebx
mov dword ptr [esp + 040h], edi
mov dword ptr [esp + 044h], ecx
faddp st(1), st(0)
mov dword ptr [esp + 048h], esi
fsqrt
fstp dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [esp + 088h], eax
je short loc_6d71bf
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 088h]
loc_6d71bf:
fld dword ptr [esp + 07Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6d71da
mov dword ptr [esp + 040h], 03F800000h
jmp short loc_6d721c
loc_6d71da:
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 07Ch]
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 040h], ecx
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 050h]
fmul st(0), st(1)
mov dword ptr [esp + 044h], ecx
fstp dword ptr [esp + 054h]
mov esi, dword ptr [esp + 054h]
fstp st(0)
mov dword ptr [esp + 048h], esi
loc_6d721c:
test dl, dl
jne short loc_6d722e
mov edx, dword ptr [esp + 040h]
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 03Ch], esi
jmp short loc_6d728d
loc_6d722e:
fld dword ptr [esp + 088h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6d724c
mov dword ptr [esp + 034h], 03F800000h
jmp short loc_6d7291
loc_6d724c:
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 088h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fld dword ptr [esp + 020h]
mov dword ptr [esp + 034h], eax
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 050h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
fstp st(0)
mov dword ptr [esp + 03Ch], edx
loc_6d728d:
mov dword ptr [esp + 038h], ecx
loc_6d7291:
mov edi, dword ptr [esp + 068h]
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi + 08Ch]
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 050h]
push edi
push edx
mov dword ptr [esp + 084h], eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [esp + 084h]
fmul dword ptr [esp + 088h]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov eax, esp
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fdiv dword ptr [esi + 090h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fmul dword ptr [esp + 094h]
fstp st(3)
fstp st(0)
fstp st(0)
fld st(1)
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
mov dword ptr [eax], ecx
fmul st(0), st(2)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 054h]
mov edx, dword ptr [esp + 05Ch]
fmul st(0), st(2)
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 060h]
fmul st(0), st(1)
mov dword ptr [eax + 8], ecx
mov ecx, esi
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 044h]
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
fstp st(0)
fstp st(0)
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi + 4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 050h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
pop edi
pop esi
pop ebp
pop ebx
add esp, 048h
ret 030h
loc_6d739f:
pop edi
fstp st(0)
pop esi
pop ebp
pop ebx
add esp, 048h
ret 030h
db 090h,090h,090h,090h,090h
.text ends
end
