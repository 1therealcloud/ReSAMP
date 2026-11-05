.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern sub_4185c0:near
extern sub_543490:near
public _ZN9CPhysical22ProcessEntityCollisionEP7CEntityP9CColPoint
public loc_546d24
public loc_546d7d
public loc_546d96
public loc_546d9d
.text segment byte public use32 'CODE'
_ZN9CPhysical22ProcessEntityCollisionEP7CEntityP9CColPoint:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, ecx
jne short loc_546d24
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_546d24:
movsx ecx, word ptr [edi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
mov ebx, dword ptr [esi + 014h]
mov ebp, dword ptr [edx + 014h]
push 0
push 0
push 0
push ecx
mov ecx, esi
mov dword ptr [esp + 024h], eax
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [esp + 024h]
push eax
push ebx
push ebp
push edx
call near ptr sub_4185c0
mov ebx, eax
add esp, 020h
test ebx, ebx
jle short loc_546d9d
push esi
mov ecx, edi
call near ptr sub_543490
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
je short loc_546d7d
push edi
mov ecx, esi
call near ptr sub_543490
loc_546d7d:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 1
je short loc_546d96
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_546d96
test eax, 040000h
je short loc_546d9d
loc_546d96:
or dword ptr [edi + 01Ch], 01000h
loc_546d9d:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
