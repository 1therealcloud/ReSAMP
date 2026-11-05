.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern fZero:byte
extern sub_6287a0:near
public CTaskComplexDestroyCar__m28
public loc_628900
public loc_628946
public loc_628956
public loc_62895e
public loc_628973
public loc_628996
public loc_6289b6
public loc_6289bf
.text segment byte public use32 'CODE'
CTaskComplexDestroyCar__m28:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 010h]
test eax, eax
push esi
push edi
je near ptr loc_6289bf
fld dword ptr [eax + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_6289bf
mov al, byte ptr [ebx + 0Ch]
test al, al
je short loc_628900
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx]
push ecx
mov ecx, ebx
call dword ptr [eax + 024h]
pop edi
pop esi
pop ebx
ret 4
loc_628900:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
sub eax, 03ECh
je short loc_628973
dec eax
jne near ptr loc_6289b6
mov edi, dword ptr [esp + 010h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + edi*1 + 05ACh]
test ecx, ecx
jne near ptr loc_6289b6
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6289b6
xor esi, esi
lea eax, [edi + 05ACh]
loc_628946:
cmp dword ptr [eax], 0
jg short loc_628956
inc esi
add eax, 01Ch
cmp esi, 0Dh
jl short loc_628946
jmp short loc_62895e
loc_628956:
push esi
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_62895e:
cmp esi, 0Dh
jne short loc_6289b6
push 0
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponEi
mov esi, 03ECh
jmp short loc_628996
loc_628973:
mov edi, dword ptr [esp + 010h]
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + edi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_6289b6
mov esi, 03EDh
loc_628996:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_6289b6
push edi
push esi
mov ecx, ebx
call near ptr sub_6287a0
pop edi
pop esi
pop ebx
ret 4
loc_6289b6:
mov eax, dword ptr [ebx + 8]
pop edi
pop esi
pop ebx
ret 4
loc_6289bf:
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
