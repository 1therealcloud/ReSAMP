.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
public CGarage__IsEntityEntirelyOutside
public loc_448d4c
public loc_448d66
public loc_448d80
public loc_448d9b
public loc_448db0
public loc_448dc5
public loc_448ddf
public loc_448e31
public loc_448e3d
.text segment byte public use32 'CODE'
CGarage__IsEntityEntirelyOutside:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
mov edx, dword ptr [ebx + 014h]
test edx, edx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], ecx
lea eax, [edx + 030h]
jne short loc_448d4c
lea eax, [ebx + 4]
loc_448d4c:
fld dword ptr [ecx + 028h]
fsub dword ptr [esp + 028h]
fcomp dword ptr [eax]
fnstsw ax
test ah, 5
jp short loc_448db0
test edx, edx
lea eax, [edx + 030h]
jne short loc_448d66
lea eax, [ebx + 4]
loc_448d66:
fld dword ptr [esp + 028h]
fadd dword ptr [ecx + 02Ch]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
jne short loc_448db0
test edx, edx
lea eax, [edx + 030h]
jne short loc_448d80
lea eax, [ebx + 4]
loc_448d80:
fld dword ptr [ecx + 030h]
fsub dword ptr [esp + 028h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 5
jp short loc_448db0
test edx, edx
lea eax, [edx + 030h]
jne short loc_448d9b
lea eax, [ebx + 4]
loc_448d9b:
fld dword ptr [esp + 028h]
fadd dword ptr [ecx + 034h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 041h
je near ptr loc_448e3d
loc_448db0:
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
test edi, edi
je short loc_448e31
xor ebp, ebp
cmp word ptr [edi], bp
jle short loc_448e31
loc_448dc5:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_448ddf
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_448ddf:
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [ebx + 014h]
movsx eax, bp
lea esi, [eax + eax*4]
shl esi, 2
add edx, esi
push edx
push ecx
lea eax, [esp + 01Ch]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [edi + 8]
fld dword ptr [esp + 034h]
push ecx
fadd dword ptr [ecx + esi*1 + 0Ch]
mov ecx, dword ptr [eax]
mov edx, esp
fstp dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [edx + 8], eax
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
jne short loc_448e3d
inc ebp
cmp bp, word ptr [edi]
jl short loc_448dc5
loc_448e31:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
loc_448e3d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
