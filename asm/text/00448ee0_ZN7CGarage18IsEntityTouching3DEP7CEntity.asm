.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZmlRK7CMatrixRK7CVector:near
public _ZN7CGarage18IsEntityTouching3DEP7CEntity
public loc_448f15
public loc_448f33
public loc_448f51
public loc_448f70
public loc_448f8f
public loc_448fad
public loc_448fb0
public loc_448fd7
public loc_44902c
public loc_449038
.text segment byte public use32 'CODE'
_ZN7CGarage18IsEntityTouching3DEP7CEntity:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
movsx eax, word ptr [ebx + 022h]
mov edx, ecx
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax + 024h]
push ebp
push esi
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [ebx + 014h]
xor esi, esi
cmp ecx, esi
push edi
mov dword ptr [esp + 010h], edx
lea eax, [ecx + 030h]
jne short loc_448f15
lea eax, [ebx + 4]
loc_448f15:
fld dword ptr [edx + 028h]
fsub dword ptr [esp + 024h]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
je near ptr loc_44902c
cmp ecx, esi
lea eax, [ecx + 030h]
jne short loc_448f33
lea eax, [ebx + 4]
loc_448f33:
fld dword ptr [esp + 024h]
fadd dword ptr [edx + 02Ch]
fcomp dword ptr [eax]
fnstsw ax
test ah, 5
jnp near ptr loc_44902c
cmp ecx, esi
lea eax, [ecx + 030h]
jne short loc_448f51
lea eax, [ebx + 4]
loc_448f51:
fld dword ptr [edx + 030h]
fsub dword ptr [esp + 024h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 041h
je near ptr loc_44902c
cmp ecx, esi
lea eax, [ecx + 030h]
jne short loc_448f70
lea eax, [ebx + 4]
loc_448f70:
fld dword ptr [esp + 024h]
fadd dword ptr [edx + 034h]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_44902c
cmp ecx, esi
lea eax, [ecx + 030h]
jne short loc_448f8f
lea eax, [ebx + 4]
loc_448f8f:
fld dword ptr [edx + 8]
fsub dword ptr [esp + 024h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
je near ptr loc_44902c
cmp ecx, esi
je short loc_448fad
add ecx, 030h
jmp short loc_448fb0
loc_448fad:
lea ecx, [ebx + 4]
loc_448fb0:
fld dword ptr [esp + 024h]
fadd dword ptr [edx + 01Ch]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jnp short loc_44902c
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov edi, dword ptr [eax + 02Ch]
cmp word ptr [edi], si
mov dword ptr [esp + 024h], esi
jle short loc_44902c
mov edx, dword ptr [edi + 8]
loc_448fd7:
add edx, esi
push edx
mov ecx, ebx
call near ptr CPlaceable__GetMatrix
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [esi + edx*1 + 0Ch]
mov ebp, dword ptr [eax]
add esp, 0Ch
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
jne short loc_449038
mov eax, dword ptr [esp + 024h]
movsx ecx, word ptr [edi]
inc eax
add esi, 014h
cmp eax, ecx
mov dword ptr [esp + 024h], eax
jl short loc_448fd7
loc_44902c:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 4
loc_449038:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
