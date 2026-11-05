.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _atexit:near
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858c84:byte
extern unk_c1c220:byte
extern unk_c1c260:byte
extern unk_c1c264:byte
extern unk_c1c268:byte
extern unknown_libname_204:near
public _ZNK11CAutomobile23RcbanditCheck1CarWheelsER8CPtrList
public loc_6b3fc6
public loc_6b3fd6
public loc_6b3fe0
public loc_6b4029
public loc_6b4036
public loc_6b4051
public loc_6b405b
public loc_6b4063
public loc_6b406a
public loc_6b4074
public loc_6b4078
public loc_6b4093
public loc_6b409d
public loc_6b40b9
public loc_6b40bc
public loc_6b40c6
public loc_6b40d0
public loc_6b40d9
public loc_6b40dc
public loc_6b40e6
public loc_6b40ec
public loc_6b4110
public loc_6b412d
public loc_6b41b6
public loc_6b41c7
public loc_6b41cd
public loc_6b41d9
public loc_6b41e6
.text segment byte public use32 'CODE'
_ZNK11CAutomobile23RcbanditCheck1CarWheelsER8CPtrList:
sub esp, 040h
push ebx
push ebp
push esi
push edi
mov edi, ecx
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esp + 054h]
mov esi, dword ptr [eax]
test byte ptr ds:[unk_c1c268], 1
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], edx
jne short loc_6b3fc6
mov edx, dword ptr ds:[unk_c1c268]
xor eax, eax
or edx, 1
push offset unknown_libname_204
mov dword ptr ds:[unk_c1c268], edx
mov dword ptr ds:[unk_c1c260], eax
mov dword ptr ds:[unk_c1c264], eax
call near ptr _atexit
add esp, 4
loc_6b3fc6:
test esi, esi
je near ptr loc_6b41d9
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_6b3fe0
loc_6b3fd6:
mov esi, dword ptr [esp + 054h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6b3fe0:
mov ebx, dword ptr [esi]
cmp ebx, edi
mov ecx, dword ptr [esi + 4]
mov dword ptr [esp + 054h], ecx
je near ptr loc_6b41cd
mov ecx, dword ptr [ebx + 0590h]
test ecx, ecx
jne near ptr loc_6b41cd
mov bp, word ptr [ebx + 022h]
cmp bp, 01B9h
je near ptr loc_6b41cd
cmp word ptr [ebx + 02Ch], ax
je near ptr loc_6b41cd
mov word ptr [ebx + 02Ch], ax
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_6b4029
lea esi, [edi + 4]
loc_6b4029:
mov edx, dword ptr [ebx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b4036
lea eax, [ebx + 4]
loc_6b4036:
fld dword ptr [esi]
lea esi, [ecx + 030h]
fsub dword ptr [eax]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b4063
test ecx, ecx
jne short loc_6b4051
lea esi, [edi + 4]
loc_6b4051:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b405b
lea eax, [ebx + 4]
loc_6b405b:
fld dword ptr [esi]
fsub dword ptr [eax]
fchs
jmp short loc_6b4078
loc_6b4063:
test ecx, ecx
jne short loc_6b406a
lea esi, [edi + 4]
loc_6b406a:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b4074
lea eax, [ebx + 4]
loc_6b4074:
fld dword ptr [esi]
fsub dword ptr [eax]
loc_6b4078:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp near ptr loc_6b41c7
test ecx, ecx
lea esi, [ecx + 030h]
jne short loc_6b4093
lea esi, [edi + 4]
loc_6b4093:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b409d
lea eax, [ebx + 4]
loc_6b409d:
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b40d0
test ecx, ecx
je short loc_6b40b9
add ecx, 030h
jmp short loc_6b40bc
loc_6b40b9:
lea ecx, [edi + 4]
loc_6b40bc:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b40c6
lea eax, [ebx + 4]
loc_6b40c6:
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fchs
jmp short loc_6b40ec
loc_6b40d0:
test ecx, ecx
je short loc_6b40d9
add ecx, 030h
jmp short loc_6b40dc
loc_6b40d9:
lea ecx, [edi + 4]
loc_6b40dc:
test edx, edx
lea eax, [edx + 030h]
jne short loc_6b40e6
lea eax, [ebx + 4]
loc_6b40e6:
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
loc_6b40ec:
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp near ptr loc_6b41c7
movsx edx, bp
mov esi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor edi, edi
lea ebp, [ebx + 07E4h]
nop
loc_6b4110:
fld dword ptr [ebp]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6b412d
mov al, byte ptr [ebx + 036h]
and al, 0F8h
cmp al, 010h
jne near ptr loc_6b41b6
loc_6b412d:
push 0
lea ecx, [esp + 01Ch]
push ecx
push edi
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo12GetWheelPosnEiR7CVectorb
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + 014h]
push offset unk_c1c220
push eax
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
mov ecx, offset unk_c1c220
call near ptr _ZN7CMatrixaSERKS_
mov eax, dword ptr [ebx + 014h]
lea ecx, [esp + 018h]
push ecx
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
push eax
lea eax, [esp + 040h]
push offset unk_c1c220
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 054h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 058h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 05Ch], eax
fld dword ptr [esi + 040h]
fmul dword ptr ds:[unk_858c84]
push ecx
lea edx, [esp + 058h]
push edx
fstp dword ptr [esp + 068h]
call near ptr _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
add esp, 020h
test al, al
jne short loc_6b41e6
loc_6b41b6:
inc edi
add ebp, 4
cmp edi, 4
jl near ptr loc_6b4110
mov edi, dword ptr [esp + 010h]
loc_6b41c7:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_6b41cd:
mov ecx, dword ptr [esp + 054h]
test ecx, ecx
jne near ptr loc_6b3fd6
loc_6b41d9:
pop edi
pop esi
pop ebp
xor ax, ax
pop ebx
add esp, 040h
ret 4
loc_6b41e6:
pop edi
pop esi
pop ebp
mov ax, 1
pop ebx
add esp, 040h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
