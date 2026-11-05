.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fZero:byte
extern unk_858b90:byte
public _ZN9cBuoyancy17CalcBuoyancyForceEP9CPhysicalP7CVectorS3_
public loc_6c27ec
public loc_6c27f8
public loc_6c2805
.text segment byte public use32 'CODE'
_ZN9cBuoyancy17CalcBuoyancyForceEP9CPhysicalP7CVectorS3_:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 098h]
test al, al
je near ptr loc_6c2805
lea eax, [esi + 0C0h]
push eax
lea ecx, [esi + 0Ch]
push ecx
lea edx, [esp + 0Ch]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [ecx], 0
mov dword ptr [ecx + 4], 0
fld dword ptr [esi + 0BCh]
fmul dword ptr [esi + 06Ch]
add esp, 0Ch
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr [ecx + 8]
fld dword ptr [eax + 08Ch]
fmul dword ptr [eax + 04Ch]
fld st(1)
fmul dword ptr ds:[unk_858b90]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_6c27f8
fsubp st(1), st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6c27ec
fstp st(0)
fld dword ptr ds:[fZero]
loc_6c27ec:
fstp dword ptr [ecx + 8]
mov al, 1
pop esi
add esp, 0Ch
ret 0Ch
loc_6c27f8:
fstp st(0)
mov al, 1
fstp st(0)
pop esi
add esp, 0Ch
ret 0Ch
loc_6c2805:
xor al, al
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
