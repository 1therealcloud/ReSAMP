.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern fZero:byte
extern unk_864f90:byte
public sub_566c90
public loc_566cc0
public loc_566d0b
public loc_566d18
public loc_566d4c
public loc_566d88
public loc_566d96
.text segment byte public use32 'CODE'
sub_566c90:
sub esp, 8
fld dword ptr ds:[unk_864f90]
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebp + 8]
xor eax, eax
test esi, esi
mov dword ptr [esp + 8], eax
je near ptr loc_566d96
push ebx
mov ebx, dword ptr [ebp + 4]
push edi
mov edi, esi
imul edi, edi, 0A18h
nop
loc_566cc0:
mov al, byte ptr [ebx + esi*1 - 1]
dec esi
sub edi, 0A18h
test al, al
js near ptr loc_566d88
mov ecx, dword ptr [ebp]
add ecx, edi
je near ptr loc_566d88
mov eax, dword ptr [ecx + 0594h]
test eax, eax
jne near ptr loc_566d88
cmp byte ptr [ecx + 04A4h], 1
jne near ptr loc_566d88
mov al, byte ptr [ecx + 036h]
shr al, 3
cmp al, 2
je short loc_566d0b
cmp al, 3
jne near ptr loc_566d88
loc_566d0b:
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_566d18
lea eax, [ecx + 4]
loc_566d18:
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fst dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_566d88
test edx, edx
lea eax, [edx + 030h]
jne short loc_566d4c
lea eax, [ecx + 4]
loc_566d4c:
fld dword ptr [esp + 028h]
fsub dword ptr [eax]
fld dword ptr [esp + 02Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 030h]
fsub dword ptr [eax + 8]
fmul dword ptr [edx + 018h]
fxch st(1)
fmul dword ptr [edx + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [edx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_566d88
fstp st(0)
mov dword ptr [esp + 010h], ecx
fld dword ptr [esp + 014h]
loc_566d88:
test esi, esi
jne near ptr loc_566cc0
mov eax, dword ptr [esp + 010h]
pop edi
pop ebx
loc_566d96:
pop esi
fstp st(0)
pop ebp
add esp, 8
ret
db 090h,090h
.text ends
end
