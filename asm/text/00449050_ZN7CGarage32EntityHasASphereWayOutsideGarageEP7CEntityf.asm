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
public _ZN7CGarage32EntityHasASphereWayOutsideGarageEP7CEntityf
public loc_449072
public loc_44908c
public loc_4490da
public loc_4490e6
.text segment byte public use32 'CODE'
_ZN7CGarage32EntityHasASphereWayOutsideGarageEP7CEntityf:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
push esi
mov dword ptr [esp + 0Ch], ecx
push edi
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [eax + 02Ch]
xor ebp, ebp
cmp word ptr [esi], bp
jle short loc_4490da
xor edi, edi
loc_449072:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_44908c
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_44908c:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebx + 014h]
add ecx, edi
push ecx
push eax
lea edx, [esp + 01Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esi + 8]
fadd dword ptr [ecx + edi*1 + 0Ch]
push ecx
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
je short loc_4490e6
movsx ecx, word ptr [esi]
inc ebp
add edi, 014h
cmp ebp, ecx
jl short loc_449072
loc_4490da:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
loc_4490e6:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
