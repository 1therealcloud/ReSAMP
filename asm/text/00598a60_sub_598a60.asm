.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_598a60
public loc_598a87
public loc_598a8f
public loc_598ab0
public loc_598ad0
public loc_598aed
public loc_598b0f
public loc_598b14
public loc_598b3e
public loc_598b40
public loc_598b59
public loc_598b6b
public loc_598b91
public loc_598baf
public loc_598be7
public loc_598c1c
public loc_598c57
public loc_598c95
public loc_598cbe
public loc_598cd8
public loc_598d11
public loc_598d1a
public loc_598d42
public loc_598d51
public loc_598d6c
public loc_598d70
public loc_598d76
.text segment byte public use32 'CODE'
sub_598a60:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 07Ch
fld dword ptr [ebp + 014h]
push ebx
fmul dword ptr [ebp + 014h]
push esi
mov esi, dword ptr [ebp + 0Ch]
xor eax, eax
test esi, esi
fstp dword ptr [esp + 024h]
push edi
jle short loc_598a8f
mov ecx, dword ptr [ebp + 8]
add ecx, 4
mov edx, esi
loc_598a87:
add eax, dword ptr [ecx]
add ecx, 050h
dec edx
jne short loc_598a87
loc_598a8f:
cmp eax, dword ptr [ebp + 010h]
jle near ptr loc_598d76
test esi, esi
jle near ptr loc_598b6b
mov edi, dword ptr [ebp + 8]
add edi, 4
mov dword ptr [esp + 010h], esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_598ab0:
cmp dword ptr [edi], 0
mov dword ptr [edi + 044h], 04CBEBC20h
mov dword ptr [esp + 014h], 0
jle near ptr loc_598b59
lea ebx, [edi + 4]
jmp short loc_598ad0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_598ad0:
mov esi, dword ptr [edi - 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_598aed
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_598aed:
mov ecx, dword ptr [ebx]
mov edx, dword ptr [esi + 014h]
push ecx
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 0Ch
test eax, eax
je short loc_598b0f
add eax, 030h
jmp short loc_598b14
loc_598b0f:
mov eax, offset unk_b6f02c
loc_598b14:
fld dword ptr [eax]
fsub dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fcom dword ptr [edi + 044h]
fnstsw ax
test ah, 5
jp short loc_598b3e
fstp dword ptr [edi + 044h]
jmp short loc_598b40
loc_598b3e:
fstp st(0)
loc_598b40:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [edi]
inc eax
add ebx, 4
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_598ad0
mov esi, dword ptr [ebp + 0Ch]
loc_598b59:
mov eax, dword ptr [esp + 010h]
add edi, 050h
dec eax
mov dword ptr [esp + 010h], eax
jne near ptr loc_598ab0
loc_598b6b:
lea eax, [esi - 1]
test eax, eax
jle near ptr loc_598d42
mov ecx, dword ptr [ebp + 8]
mov edx, 1
add ecx, 048h
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 024h], eax
loc_598b91:
cmp dword ptr [esp + 014h], 4
mov eax, edx
mov dword ptr [esp + 018h], eax
jl near ptr loc_598cbe
add edx, 3
mov dword ptr [esp + 01Ch], edx
lea ebx, [ecx - 048h]
lea edx, [ecx + 058h]
loc_598baf:
fld dword ptr [edx - 8]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_598be7
mov ecx, 014h
mov esi, ebx
lea edi, [esp + 038h]
rep movsd
lea eax, [edx - 050h]
mov ecx, 014h
mov esi, eax
mov edi, ebx
rep movsd
mov ecx, 014h
lea esi, [esp + 038h]
mov edi, eax
rep movsd
mov ecx, dword ptr [esp + 010h]
loc_598be7:
fld dword ptr [edx + 048h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_598c1c
mov ecx, 014h
mov esi, ebx
lea edi, [esp + 038h]
rep movsd
mov ecx, 014h
mov esi, edx
mov edi, ebx
rep movsd
mov ecx, 014h
lea esi, [esp + 038h]
mov edi, edx
rep movsd
mov ecx, dword ptr [esp + 010h]
loc_598c1c:
fld dword ptr [edx + 098h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_598c57
mov ecx, 014h
mov esi, ebx
lea edi, [esp + 038h]
rep movsd
lea eax, [edx + 050h]
mov ecx, 014h
mov esi, eax
mov edi, ebx
rep movsd
mov ecx, 014h
lea esi, [esp + 038h]
mov edi, eax
rep movsd
mov ecx, dword ptr [esp + 010h]
loc_598c57:
fld dword ptr [edx + 0E8h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_598c95
mov ecx, 014h
mov esi, ebx
lea edi, [esp + 038h]
rep movsd
lea eax, [edx + 0A0h]
mov ecx, 014h
mov esi, eax
mov edi, ebx
rep movsd
mov ecx, 014h
lea esi, [esp + 038h]
mov edi, eax
rep movsd
mov ecx, dword ptr [esp + 010h]
loc_598c95:
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [ebp + 0Ch]
add esi, 4
add eax, 4
add edx, 0140h
cmp esi, edi
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], esi
jl near ptr loc_598baf
mov esi, edi
loc_598cbe:
cmp eax, esi
jge short loc_598d1a
mov edi, dword ptr [ebp + 8]
lea edx, [ecx - 048h]
mov dword ptr [esp + 01Ch], edx
lea edx, [eax + eax*4]
shl edx, 4
mov ebx, esi
add edx, edi
sub ebx, eax
loc_598cd8:
fld dword ptr [edx + 048h]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_598d11
mov esi, dword ptr [esp + 01Ch]
mov ecx, 014h
lea edi, [esp + 038h]
rep movsd
mov edi, dword ptr [esp + 01Ch]
mov ecx, 014h
mov esi, edx
rep movsd
mov ecx, 014h
lea esi, [esp + 038h]
mov edi, edx
rep movsd
mov ecx, dword ptr [esp + 010h]
loc_598d11:
add edx, 050h
dec ebx
jne short loc_598cd8
mov esi, dword ptr [ebp + 0Ch]
loc_598d1a:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 024h]
inc edx
add ecx, 050h
dec eax
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 024h], eax
jne near ptr loc_598b91
loc_598d42:
xor edi, edi
test esi, esi
jle short loc_598d76
mov ecx, dword ptr [ebp + 8]
mov ebx, dword ptr [ebp + 010h]
add ecx, 4
loc_598d51:
mov eax, dword ptr [ecx]
lea edx, [eax + edi*1]
cmp edx, ebx
jg short loc_598d6c
fld dword ptr [ecx + 044h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jp short loc_598d6c
mov edi, edx
jmp short loc_598d70
loc_598d6c:
mov byte ptr [ecx + 048h], 1
loc_598d70:
add ecx, 050h
dec esi
jne short loc_598d51
loc_598d76:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 010h
db 090h
.text ends
end
