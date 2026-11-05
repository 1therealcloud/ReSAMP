.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CVector__MagnitudeSqr:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _scaleVector:near
extern _vectorOpPlus:near
extern fOne:byte
extern fZero:byte
extern gravity:byte
extern sub_506eb0:near
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858ee4:byte
extern unk_858f08:byte
extern unk_863b70:byte
extern unk_863b74:byte
extern unk_863b78:byte
extern unk_863b7c:byte
extern unk_863b80:byte
extern unk_863b84:byte
extern unk_863b88:byte
extern unk_863b8c:byte
public sub_544d50
public loc_544d9b
public loc_544e54
public loc_544e56
public loc_544e62
public loc_544ef5
public loc_544ef9
public loc_544f8e
public loc_545032
public loc_545056
public loc_545063
public loc_545075
public loc_545093
public loc_5450a1
public loc_545119
public loc_545150
public loc_54515d
public loc_5451c6
public loc_545237
public loc_5452a9
public loc_5452af
public loc_5452bf
public loc_545342
public loc_545349
public loc_545378
public loc_5453b0
public loc_5453c1
public loc_54543c
public loc_545477
.text segment byte public use32 'CODE'
sub_544d50:
sub esp, 068h
push ebx
mov ebx, dword ptr [esp + 074h]
push ebp
mov ebp, dword ptr [esp + 074h]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0FCh]
test ecx, ecx
push edi
je short loc_544d9b
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_544d9b
cmp al, 5
jae short loc_544d9b
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 3
je short loc_544d9b
lea edx, [esp + 080h]
push edx
push ebx
push ebp
mov dword ptr [esp + 08Ch], 0
call near ptr _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf
loc_544d9b:
test byte ptr [esi + 040h], 010h
je near ptr loc_544e62
fld dword ptr [esi + 04Ch]
lea edx, [ebx + 010h]
fmul dword ptr [edx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [edx]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_544e54
fmul dword ptr [esi + 08Ch]
mov edi, dword ptr [esp + 084h]
sub esp, 0Ch
mov eax, esp
fchs
fld st(0)
fstp dword ptr [edi]
fld st(0)
fmul dword ptr [edx]
fstp dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax], ecx
fld st(0)
fmul dword ptr [edx + 4]
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
fmul dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 050h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [edi]
fdiv dword ptr [esi + 08Ch]
push 0
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [ebx + 020h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push edx
xor edx, edx
mov dl, byte ptr [ebx + 023h]
push ebx
push edx
push eax
push ebp
push esi
call near ptr sub_506eb0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret 014h
loc_544e54:
fstp st(0)
loc_544e56:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret 014h
loc_544e62:
mov eax, dword ptr [esi + 014h]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 038h]
add eax, 030h
fld dword ptr [ebx + 4]
sub esp, 0Ch
fsub dword ptr [eax + 4]
mov ecx, esp
fld dword ptr [ebx]
fsub dword ptr [eax]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
lea eax, [esp + 030h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
test dword ptr [esi + 040h], 04000000h
je short loc_544ef5
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_544ef5
cmp byte ptr [ebx + 020h], 041h
jne short loc_544ef5
mov edx, dword ptr [esi]
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 064h]
push ecx
mov ecx, esi
call dword ptr [edx + 0C4h]
fld dword ptr [esp + 024h]
fadd dword ptr [eax]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [eax + 8]
jmp short loc_544ef9
loc_544ef5:
fld dword ptr [esp + 02Ch]
loc_544ef9:
lea eax, [ebx + 010h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 024h]
mov edx, dword ptr [eax + 8]
fxch st(1)
mov dword ptr [esp + 038h], edx
fmul dword ptr [esp + 038h]
mov dword ptr [esp + 034h], ecx
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fst dword ptr [esp + 07Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_544e56
lea eax, [esi + 0A4h]
push eax
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov al, byte ptr [esi + 040h]
add esp, 0Ch
test al, 040h
je short loc_544f8e
mov dword ptr [esp + 048h], 0
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 04Ch], 0
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 050h], 0
mov ecx, dword ptr [esp + 050h]
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 044h], ecx
loc_544f8e:
fld dword ptr [esp + 018h]
lea edx, [esp + 030h]
fsub dword ptr [esp + 03Ch]
push edx
lea eax, [esp + 04Ch]
push eax
fstp dword ptr [esp + 050h]
lea ecx, [esp + 068h]
fld dword ptr [esp + 024h]
push ecx
fsub dword ptr [esp + 04Ch]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 05Ch]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov dl, byte ptr [esi + 036h]
fld dword ptr [eax]
mov al, dl
fld st(0)
and al, 7
fmul st(0), st(1)
add esp, 0Ch
fld st(2)
xor ecx, ecx
cmp al, 4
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
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[gravity]
fstp dword ptr [esp + 080h]
jne short loc_545032
fld dword ptr ds:[unk_863b70]
mov ecx, 1
jmp short loc_545093
loc_545032:
cmp al, 2
jne short loc_5450a1
mov eax, dword ptr [esi + 040h]
test ah, 1
jne short loc_5450a1
mov eax, dword ptr [esi + 0590h]
cmp eax, 9
jne short loc_545063
shr dl, 3
cmp dl, 4
je short loc_545056
cmp dl, 5
jne short loc_545063
loc_545056:
fld dword ptr ds:[unk_863b80]
mov ecx, 3
jmp short loc_545093
loc_545063:
cmp eax, 5
jne short loc_545075
fld dword ptr ds:[unk_863b88]
mov ecx, 4
jmp short loc_545093
loc_545075:
mov edx, dword ptr [esi + 014h]
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[unk_858ee4]
fnstsw ax
test ah, 5
jp short loc_5450a1
fld dword ptr ds:[unk_863b78]
mov ecx, 2
loc_545093:
fmul dword ptr [esp + 080h]
fstp dword ptr [esp + 080h]
loc_5450a1:
cmp cx, 1
mov edi, dword ptr [esp + 084h]
mov dword ptr [esp + 014h], 03F800000h
jne near ptr loc_54515d
mov eax, dword ptr [esi + 01Ch]
shr eax, 3
test al, 1
jne short loc_545119
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp short loc_545119
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp short loc_545119
fld dword ptr [esi + 04Ch]
fabs
fld dword ptr [esp + 080h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 041h
jne short loc_545119
fld dword ptr ds:[unk_863b74]
mov dword ptr [esp + 014h], 0
fmul dword ptr [esp + 010h]
fmul dword ptr [esp + 07Ch]
fstp dword ptr [edi]
loc_545119:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_5452a9
cmp dword ptr [esi + 0590h], 5
jne near ptr loc_5452a9
cmp byte ptr [ebx + 023h], 02Bh
je short loc_545150
fld dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp near ptr loc_5452a9
loc_545150:
fld dword ptr [esi + 09Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
jmp near ptr loc_5452af
loc_54515d:
cmp cx, 3
jne short loc_5451c6
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp short loc_545119
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp short loc_545119
fld dword ptr [esi + 04Ch]
fabs
fld dword ptr [esp + 080h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_545119
fld dword ptr ds:[unk_863b84]
mov edi, dword ptr [esp + 084h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
fmul dword ptr [esp + 07Ch]
jmp near ptr loc_5452bf
loc_5451c6:
cmp cx, 2
jne short loc_545237
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp near ptr loc_545119
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp near ptr loc_545119
fld dword ptr [esi + 04Ch]
fabs
fld dword ptr [esp + 080h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_545119
fld dword ptr ds:[unk_863b7c]
mov edi, dword ptr [esp + 084h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
fmul dword ptr [esp + 07Ch]
jmp near ptr loc_5452bf
loc_545237:
cmp cx, 4
jne near ptr loc_545119
fld dword ptr [esi + 044h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp near ptr loc_545119
fld dword ptr [esi + 048h]
fabs
fcomp dword ptr [esp + 080h]
fnstsw ax
test ah, 5
jp near ptr loc_545119
fld dword ptr [esi + 04Ch]
fabs
fld dword ptr [esp + 080h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_545119
fld dword ptr ds:[unk_863b8c]
mov edi, dword ptr [esp + 084h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
fmul dword ptr [esp + 07Ch]
jmp short loc_5452bf
loc_5452a9:
fld dword ptr [esi + 09Ch]
loc_5452af:
fadd dword ptr ds:[fOne]
fmul dword ptr [esp + 010h]
fmul dword ptr [esp + 07Ch]
fchs
loc_5452bf:
fstp dword ptr [edi]
mov al, byte ptr [esi + 040h]
test al, 0E0h
fld dword ptr [edi]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
jne near ptr loc_54543c
mov edx, dword ptr [esi + 08Ch]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 050h]
push ecx
call near ptr _scaleVector
mov dl, byte ptr [esi + 036h]
and dl, 7
add esp, 0Ch
cmp dl, 2
jne near ptr loc_5453b0
mov eax, dword ptr [esi + 01Ch]
shr eax, 0Ch
test al, 1
je short loc_545349
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_545342
mov cl, byte ptr [ebp + 036h]
and cl, 7
cmp cl, 1
je short loc_545349
test byte ptr [ebp + 040h], 4
jne short loc_545349
loc_545342:
lea edx, [esp + 048h]
push edx
jmp short loc_545378
loc_545349:
fld dword ptr [esp + 048h]
lea eax, [esp + 054h]
fmul dword ptr ds:[unk_858f08]
push eax
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 060h]
loc_545378:
mov ecx, dword ptr [esp + 08Ch]
call near ptr _vectorOpPlus
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 02Ch]
jmp short loc_5453c1
loc_5453b0:
lea ecx, [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 08Ch]
call near ptr _vectorOpPlus
loc_5453c1:
mov edx, dword ptr [esi + 014h]
lea eax, [esi + 0A4h]
push eax
push edx
lea eax, [esp + 05Ch]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 060h]
mov ecx, dword ptr [esi + 090h]
add esp, 0Ch
push ecx
fstp dword ptr [esp + 04Ch]
lea edx, [esp + 028h]
fld dword ptr [esp + 020h]
push edx
fsub dword ptr [esp + 060h]
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 078h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 02Ch]
push ecx
fsub dword ptr [esp + 06Ch]
fstp dword ptr [esp + 060h]
call near ptr _Z12CrossProductRK7CVectorS1_
add esp, 0Ch
push eax
lea edx, [esp + 068h]
push edx
call near ptr _scaleVector
mov ecx, dword ptr [esp + 098h]
add esp, 0Ch
lea eax, [esp + 060h]
push eax
call near ptr _vectorOpPlus
jmp short loc_545477
loc_54543c:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_545477:
fld dword ptr [edi]
mov edx, dword ptr [esp + 014h]
fdiv dword ptr [esp + 010h]
push 0
push 0
push edx
push ecx
lea eax, [ebx + 010h]
xor ecx, ecx
mov cl, byte ptr [ebx + 020h]
fstp dword ptr [esp]
push eax
xor eax, eax
mov al, byte ptr [ebx + 023h]
push ebx
push eax
push ecx
push ebp
push esi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 068h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
