.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern sub_4185c0:near
extern sub_543490:near
public _ZN13CMonsterTruck22ProcessEntityCollisionEP7CEntityP9CColPoint
public loc_6c8af7
public loc_6c8b4c
public loc_6c8b50
public loc_6c8b6a
public loc_6c8bbc
public loc_6c8bd8
public loc_6c8bf7
public loc_6c8c24
public loc_6c8c40
public loc_6c8c43
public loc_6c8c93
public loc_6c8c97
public loc_6c8cd6
public loc_6c8cf9
public loc_6c8d07
public loc_6c8d20
public loc_6c8d3e
public loc_6c8d52
public loc_6c8d54
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck22ProcessEntityCollisionEP7CEntityP9CColPoint:
sub esp, 024h
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 010h
push edi
je short loc_6c8af7
or byte ptr [esi + 042Bh], 1
loc_6c8af7:
push ebx
push ebp
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esi + 0838h]
mov edx, dword ptr [esi + 083Ch]
mov edi, dword ptr [esp + 038h]
mov ebp, eax
mov ebx, dword ptr [ebp + 02Ch]
mov eax, dword ptr [esi + 0840h]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 040h]
test ah, 090h
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esi + 0844h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 030h], ecx
jne short loc_6c8b4c
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_6c8b50
loc_6c8b4c:
mov byte ptr [ebx + 6], 0
loc_6c8b50:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_6c8b6a
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6c8b6a:
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esi + 014h]
push 0
mov dword ptr [esp + 03Ch], ecx
lea eax, [esp + 028h]
push eax
lea ecx, [esi + 0724h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 044h]
push ecx
push edx
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 04Ch]
push eax
push ebp
push ecx
call near ptr sub_4185c0
mov edx, eax
mov al, byte ptr [ebx + 6]
add esp, 020h
test al, al
mov dword ptr [esp + 014h], edx
jne short loc_6c8bbc
mov byte ptr [ebx + 6], 4
jmp near ptr loc_6c8cf9
loc_6c8bbc:
xor ecx, ecx
lea eax, [esi + 08F8h]
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], eax
lea ebx, [esi + 0838h]
lea ebp, [esi + 072Ch]
loc_6c8bd8:
fld dword ptr [esp + ecx*4 + 024h]
fcomp dword ptr [ebx]
fnstsw ax
test ah, 041h
jne near ptr loc_6c8cd6
test byte ptr [esi + 01Ch], 1
jne short loc_6c8bf7
test edx, edx
jne near ptr loc_6c8cd6
loc_6c8bf7:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + ecx*4 + 024h]
inc eax
mov dword ptr [esp + 010h], eax
mov al, byte ptr [ebp + 01Dh]
mov dword ptr [ebx - 064h], 0
mov dword ptr [ebx], edx
mov byte ptr [ecx + esi*1 + 0574h], al
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
je short loc_6c8c24
cmp al, 4
jne short loc_6c8c97
loc_6c8c24:
lea eax, [ebx + 0B0h]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6c8c40
add eax, 030h
jmp short loc_6c8c43
loc_6c8c40:
lea eax, [edi + 4]
loc_6c8c43:
fld dword ptr [ebp - 8]
mov ecx, dword ptr [esp + 03Ch]
fsub dword ptr [eax]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fld dword ptr [ebp - 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 8], edx
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6c8c93
mov eax, dword ptr [esp + 038h]
mov cl, byte ptr [eax + edi*1 + 0574h]
mov byte ptr [eax + esi*1 + 0574h], cl
loc_6c8c93:
mov ecx, dword ptr [esp + 038h]
loc_6c8c97:
mov dl, byte ptr [ebp + 01Bh]
mov byte ptr [esi + 0BAh], dl
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jne short loc_6c8cd6
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 048Ch], edi
xor edx, dword ptr [edi + 01Ch]
mov eax, dword ptr [esi + 01Ch]
and edx, 040000000h
xor eax, edx
mov dword ptr [esi + 01Ch], eax
mov edx, dword ptr [edi + 01Ch]
xor edx, eax
mov eax, dword ptr [edi + 01Ch]
and edx, 07FFFFFFFh
xor edx, eax
mov dword ptr [esi + 01Ch], edx
loc_6c8cd6:
mov eax, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 014h]
inc ecx
add eax, 0Ch
add ebx, 4
add ebp, 02Ch
cmp ecx, 4
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], eax
jl near ptr loc_6c8bd8
loc_6c8cf9:
test edx, edx
pop ebp
pop ebx
jg short loc_6c8d07
mov eax, dword ptr [esp + 8]
test eax, eax
jle short loc_6c8d52
loc_6c8d07:
push edi
mov ecx, esi
call near ptr sub_543490
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
je short loc_6c8d20
push esi
mov ecx, edi
call near ptr sub_543490
loc_6c8d20:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jle short loc_6c8d54
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
je short loc_6c8d3e
cmp cl, 4
jne short loc_6c8d54
test byte ptr [edi + 040h], 4
je short loc_6c8d54
loc_6c8d3e:
mov ecx, dword ptr [esi + 01Ch]
or ecx, 01000h
pop edi
mov dword ptr [esi + 01Ch], ecx
pop esi
add esp, 024h
ret 8
loc_6c8d52:
mov eax, edx
loc_6c8d54:
pop edi
pop esi
add esp, 024h
ret 8
db 090h,090h,090h,090h
.text ends
end
