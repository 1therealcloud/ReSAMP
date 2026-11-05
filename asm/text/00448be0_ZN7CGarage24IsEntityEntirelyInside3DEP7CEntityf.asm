.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZmlRK7CMatrixRK7CVector:near
public _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
public loc_448bfe
public loc_448c1c
public loc_448c3a
public loc_448c59
public loc_448c78
public loc_448c96
public loc_448c99
public loc_448cc2
public loc_448d15
public loc_448d21
.text segment byte public use32 'CODE'
_ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
mov edx, ecx
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
push esi
push edi
mov dword ptr [esp + 010h], edx
lea eax, [ecx + 030h]
jne short loc_448bfe
lea eax, [ebp + 4]
loc_448bfe:
fld dword ptr [edx + 028h]
fsub dword ptr [esp + 028h]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
je near ptr loc_448d21
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_448c1c
lea eax, [ebp + 4]
loc_448c1c:
fld dword ptr [esp + 028h]
fadd dword ptr [edx + 02Ch]
fcomp dword ptr [eax]
fnstsw ax
test ah, 5
jnp near ptr loc_448d21
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_448c3a
lea eax, [ebp + 4]
loc_448c3a:
fld dword ptr [edx + 030h]
fsub dword ptr [esp + 028h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 041h
je near ptr loc_448d21
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_448c59
lea eax, [ebp + 4]
loc_448c59:
fld dword ptr [esp + 028h]
fadd dword ptr [edx + 034h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_448d21
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_448c78
lea eax, [ebp + 4]
loc_448c78:
fld dword ptr [edx + 8]
fsub dword ptr [esp + 028h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
je near ptr loc_448d21
test ecx, ecx
je short loc_448c96
add ecx, 030h
jmp short loc_448c99
loc_448c96:
lea ecx, [ebp + 4]
loc_448c99:
fld dword ptr [esp + 028h]
fadd dword ptr [edx + 01Ch]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jnp short loc_448d21
mov ecx, ebp
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
test edi, edi
je short loc_448d15
xor ebx, ebx
cmp word ptr [edi], bx
jle short loc_448d15
mov edx, dword ptr [edi + 8]
loc_448cc2:
movsx eax, bx
lea esi, [eax + eax*4]
shl esi, 2
add edx, esi
push edx
mov ecx, ebp
call near ptr CPlaceable__GetMatrix
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [edi + 8]
fld dword ptr [esp + 034h]
fsub dword ptr [edx + esi*1 + 0Ch]
mov esi, dword ptr [eax]
push ecx
mov ecx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [ecx], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
je short loc_448d21
inc ebx
cmp bx, word ptr [edi]
jl short loc_448cc2
loc_448d15:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
loc_448d21:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret 8
db 090h,090h,090h
.text ends
end
