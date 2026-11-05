.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_67fd30:near
extern unk_8d2f24:byte
extern unk_c18f78:byte
public sub_6803a0
public loc_68041b
public loc_680458
public loc_68045b
public loc_68045f
public loc_6804c0
public loc_6804c6
.text segment byte public use32 'CODE'
sub_6803a0:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
sub esp, 02Ch
push ebx
mov ebx, dword ptr [esp + 03Ch]
push ebp
mov ebp, dword ptr [esp + 038h]
push esi
push edi
mov edi, dword ptr [esp + 044h]
push 0
push 0
push 0
push eax
push ecx
push ebx
push edi
push ebp
call near ptr sub_67fd30
mov esi, eax
add esp, 020h
test esi, esi
je near ptr loc_6804c6
mov eax, dword ptr [edi + 4]
fld dword ptr [ebx]
mov edx, dword ptr [edi]
fst dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 8]
mov dword ptr [esp + 01Ch], eax
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 020h], ecx
jbe short loc_68045f
cmp al, 5
jae short loc_68045f
mov eax, dword ptr [esi + 014h]
fstp st(0)
test eax, eax
jne short loc_68041b
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_68041b:
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 018h]
push ecx
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_680458
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_68045b
loc_680458:
fld dword ptr [esi + 010h]
loc_68045b:
fadd dword ptr [esp + 014h]
loc_68045f:
fld st(0)
lea ecx, [esp + 018h]
fsin
push ecx
push 0
push 1
push 0
lea edx, [esp + 023h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 048h]
push ecx
push ebp
fmul dword ptr ds:[unk_8d2f24]
fsubr dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fcos
fmul dword ptr ds:[unk_8d2f24]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[unk_c18f78]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
call near ptr sub_67fd30
add esp, 020h
test eax, eax
jne short loc_6804c0
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
loc_6804c0:
mov dword ptr [ebx], 0C61C3F9Ah
loc_6804c6:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 02Ch
ret
.text ends
end
