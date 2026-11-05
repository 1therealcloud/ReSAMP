.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern fZero:byte
extern sub_423940:near
extern sub_429a70:near
extern unk_858b40:byte
extern unk_858b44:byte
extern unk_858fd8:byte
extern unk_858fe8:byte
public sub_42a750
public loc_42a76d
public loc_42a770
public loc_42a7ac
public loc_42a809
public loc_42a819
public loc_42a84e
public loc_42a853
public loc_42a856
public loc_42a86a
public loc_42a871
public loc_42a87d
public loc_42a880
public loc_42a891
public loc_42a898
public loc_42a8a5
public loc_42a8af
public loc_42a8bc
public loc_42a8c6
public loc_42a902
public loc_42a905
public loc_42a91d
public loc_42a949
public loc_42a951
public loc_42a953
public loc_42a972
public loc_42a975
public loc_42a99e
public loc_42a9b3
public loc_42a9d3
public loc_42a9df
public loc_42a9e2
public loc_42aa24
public loc_42aa42
public loc_42aa6f
public loc_42aa76
public loc_42aaa6
public loc_42aac8
.text segment byte public use32 'CODE'
sub_42a750:
sub esp, 01Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esi + 041Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push edi
je short loc_42a76d
add eax, 030h
jmp short loc_42a770
loc_42a76d:
lea eax, [ebx + 4]
loc_42a770:
mov edx, dword ptr [eax]
lea edi, [esi + 03ECh]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov al, byte ptr [esi + 03DAh]
test al, al
je short loc_42a809
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_42a7ac
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [ebx + 014h]
push ecx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_42a7ac:
mov ebx, dword ptr [ebx + 014h]
add ebx, 010h
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [esp + 020h], edx
movsx edx, byte ptr [esi + 03DAh]
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 030h]
fld dword ptr [esp + 020h]
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul st(0), st(2)
fstp dword ptr [esp + 024h]
fxch st(1)
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 028h]
fadd dword ptr [edi]
fstp dword ptr [edi]
fld dword ptr [esp + 024h]
fadd dword ptr [edi + 4]
fstp dword ptr [edi + 4]
fld dword ptr [esp + 028h]
fadd dword ptr [edi + 8]
fstp dword ptr [edi + 8]
loc_42a809:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_42a84e
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42a819:
fld dword ptr [esi + 03F0h]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [edi]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esi + 041Ch]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [ecx + 014h]
add esp, 8
test eax, eax
je short loc_42a853
add eax, 030h
jmp short loc_42a856
loc_42a84e:
add eax, 030h
jmp short loc_42a819
loc_42a853:
lea eax, [ecx + 4]
loc_42a856:
mov ebp, dword ptr [esi + 014h]
test ebp, ebp
mov dword ptr [esp + 030h], eax
je short loc_42a86a
lea edx, [ebp + 030h]
mov dword ptr [esp + 010h], edx
jmp short loc_42a871
loc_42a86a:
lea eax, [esi + 4]
mov dword ptr [esp + 010h], eax
loc_42a871:
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_42a87d
add edx, 030h
jmp short loc_42a880
loc_42a87d:
lea edx, [ecx + 4]
loc_42a880:
test ebp, ebp
mov dword ptr [esp + 014h], edx
je short loc_42a891
lea eax, [ebp + 030h]
mov dword ptr [esp + 018h], eax
jmp short loc_42a898
loc_42a891:
lea edx, [esi + 4]
mov dword ptr [esp + 018h], edx
loc_42a898:
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_42a8a5
lea eax, [ecx + 4]
loc_42a8a5:
test ebp, ebp
lea ebx, [ebp + 030h]
jne short loc_42a8af
lea ebx, [esi + 4]
loc_42a8af:
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea edi, [edx + 030h]
jne short loc_42a8bc
lea edi, [ecx + 4]
loc_42a8bc:
test ebp, ebp
lea edx, [ebp + 030h]
jne short loc_42a8c6
lea edx, [esi + 4]
loc_42a8c6:
fld dword ptr [edi + 4]
fsub dword ptr [edx + 4]
mov edx, dword ptr [esp + 010h]
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 030h]
fsub dword ptr [ebx + 4]
fmulp st(1), st(0)
fld dword ptr [eax]
mov eax, dword ptr [esp + 014h]
fsub dword ptr [edx]
mov edx, dword ptr [esp + 018h]
fld dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
test eax, eax
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 030h]
je short loc_42a902
add eax, 030h
jmp short loc_42a905
loc_42a902:
lea eax, [ecx + 4]
loc_42a905:
fld dword ptr [eax + 8]
fcom dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 041h
je short loc_42a91d
fstp st(0)
fld dword ptr ds:[unk_858b44]
loc_42a91d:
fst dword ptr [esi + 09A8h]
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_42a951
fcom dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 041h
je short loc_42a949
fstp st(0)
fld dword ptr ds:[unk_858fe8]
loc_42a949:
fstp dword ptr [esi + 09A8h]
jmp short loc_42a953
loc_42a951:
fstp st(0)
loc_42a953:
fld dword ptr [esi + 0954h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_42a99e
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_42a972
lea ecx, [eax + 030h]
jmp short loc_42a975
loc_42a972:
add ecx, 4
loc_42a975:
mov edx, dword ptr [ecx]
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 0954h]
push edx
push esi
mov dword ptr [eax + 8], ecx
call near ptr sub_423940
add esp, 018h
jmp short loc_42a9b3
loc_42a99e:
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 01Ch]
push 1
push eax
push ecx
push esi
call near ptr sub_429a70
add esp, 010h
loc_42a9b3:
test byte ptr [esi + 03DBh], 020h
je near ptr loc_42aa76
mov ecx, dword ptr [esi + 041Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_42a9d3
lea edx, [ecx + 4]
loc_42a9d3:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_42a9df
add eax, 030h
jmp short loc_42a9e2
loc_42a9df:
lea eax, [esi + 4]
loc_42a9e2:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_42aa76
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
jne short loc_42aa42
mov al, byte ptr [ecx + 036h]
mov dl, al
shr dl, 3
cmp dl, 2
je short loc_42aa24
cmp dl, 3
jne short loc_42aa6f
loc_42aa24:
and al, 7
or al, 018h
mov byte ptr [ecx + 03BAh], 1
mov byte ptr [ecx + 03D0h], 064h
mov byte ptr [ecx + 03B9h], 2
mov byte ptr [ecx + 036h], al
jmp short loc_42aa6f
loc_42aa42:
cmp al, 3
jne short loc_42aa6f
mov ecx, dword ptr [ecx + 047Ch]
add ecx, 4
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edi, eax
test edi, edi
je short loc_42aa6f
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 0390h
jne short loc_42aa6f
mov dword ptr [edi + 0Ch], 7
loc_42aa6f:
and byte ptr [esi + 03DBh], 0DFh
loc_42aa76:
mov al, byte ptr [esi + 03DBh]
test al, al
mov cl, 02Ah
jns short loc_42aaa6
mov edx, dword ptr [esi + 0430h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0C350h
cmp edi, edx
jbe short loc_42aaa6
and al, 07Fh
mov byte ptr [esi + 03DBh], al
mov byte ptr [esi + 03BAh], cl
loc_42aaa6:
cmp byte ptr [esi + 03BAh], 029h
jne short loc_42aac8
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_858fd8]
fnstsw ax
test ah, 5
jp short loc_42aac8
mov byte ptr [esi + 03BAh], cl
loc_42aac8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
.text ends
end
