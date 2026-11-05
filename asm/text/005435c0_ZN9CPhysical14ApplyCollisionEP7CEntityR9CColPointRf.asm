.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern fOne:byte
extern fZero:byte
extern sub_506eb0:near
extern unk_858c24:byte
extern unk_858cb0:byte
public _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
public loc_54365e
public loc_543687
public loc_543689
public loc_543695
public loc_543817
public loc_54382f
public loc_543833
public loc_543869
.text segment byte public use32 'CODE'
_ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf:
sub esp, 040h
push ebx
push ebp
push esi
mov esi, ecx
test byte ptr [esi + 040h], 010h
push edi
mov edi, dword ptr [esp + 058h]
je near ptr loc_543695
fld dword ptr [esi + 04Ch]
lea edx, [edi + 010h]
fmul dword ptr [edx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_543687
fmul dword ptr [esi + 08Ch]
mov ebx, dword ptr [esp + 05Ch]
sub esp, 0Ch
mov eax, esp
fchs
fld st(0)
fstp dword ptr [ebx]
fld st(0)
fmul dword ptr [edx]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax], ecx
fld st(0)
fmul dword ptr [edx + 4]
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
fmul dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr [ebx]
fdiv dword ptr [esi + 08Ch]
push 0
push 0
push 03F800000h
push ecx
fstp dword ptr [esp]
push edx
loc_54365e:
mov ecx, dword ptr [esp + 068h]
xor edx, edx
mov dl, byte ptr [edi + 023h]
xor eax, eax
mov al, byte ptr [edi + 020h]
push edi
push edx
push eax
push ecx
push esi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret 0Ch
loc_543687:
fstp st(0)
loc_543689:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 040h
ret 0Ch
loc_543695:
mov eax, dword ptr [esi + 014h]
fld dword ptr [edi]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov edx, esp
fstp dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 02Ch]
fld dword ptr [edi + 4]
mov dword ptr [edx], ebp
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx + 8], ecx
lea edx, [esp + 038h]
push edx
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
lea ebx, [edi + 010h]
mov eax, ebx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 030h]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_543689
mov edx, dword ptr [esi + 014h]
lea ecx, [esi + 0A4h]
push ecx
push edx
lea eax, [esp + 040h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 044h]
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
push edx
fld dword ptr [esp + 038h]
lea eax, [esp + 058h]
fsub dword ptr [esp + 050h]
push eax
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 058h]
fstp dword ptr [esp + 04Ch]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov ecx, dword ptr [esp + 074h]
fld dword ptr [eax]
add esp, 018h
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
fstp dword ptr [esp + 058h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 09Ch]
fadd dword ptr ds:[fOne]
fmul dword ptr [esp + 058h]
fmul dword ptr [esp + 010h]
fchs
fld st(0)
fstp dword ptr [ecx]
mov cl, byte ptr [esi + 036h]
fld dword ptr [esp + 014h]
and cl, 7
cmp cl, 2
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 030h]
fmul dword ptr [esp + 01Ch]
fstp dword ptr [esp + 034h]
jne short loc_543817
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_543817
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 034h]
loc_543817:
test byte ptr [esi + 040h], 4
jne short loc_543869
cmp cl, 2
jne short loc_54382f
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54382f
xor al, al
jmp short loc_543833
loc_54382f:
xor eax, eax
mov al, 1
loc_543833:
mov ecx, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 028h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 040h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_543869:
mov ecx, dword ptr [esp + 05Ch]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 05Ch]
push 0
push 03F800000h
push ecx
fstp dword ptr [esp]
push ebx
jmp near ptr loc_54365e
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
