.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CVector15FromMultiply3X3ERK7CMatrixRKS_:near
extern unk_86f838:byte
extern unk_c196e8:byte
extern unk_c196ec:byte
extern unk_c19728:byte
extern unk_c1972c:byte
public sub_65ed40
public loc_65ed62
public loc_65ed64
public loc_65ed70
public loc_65ed73
public loc_65edba
public loc_65edc6
public loc_65edc9
public loc_65ee22
public loc_65ee68
public loc_65ee6b
.text segment byte public use32 'CODE'
sub_65ed40:
sub esp, 014h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 0534h]
cmp eax, 4
je short loc_65ed62
cmp eax, 6
je short loc_65ed62
cmp eax, 7
je short loc_65ed62
xor dl, dl
jmp short loc_65ed64
loc_65ed62:
mov dl, 1
loc_65ed64:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_65ed70
add eax, 030h
jmp short loc_65ed73
loc_65ed70:
lea eax, [ecx + 4]
loc_65ed73:
test dl, dl
fld dword ptr [eax]
fsub dword ptr [esi + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 018h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 01Ch]
jne near ptr loc_65ee22
fld st(0)
mov dl, 010h
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86f838]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_65edba
test byte ptr [esi + 03Dh], dl
jne near ptr loc_65ee6b
loc_65edba:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_65edc6
add eax, 030h
jmp short loc_65edc9
loc_65edc6:
lea eax, [ecx + 4]
loc_65edc9:
mov ecx, dword ptr [eax]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 018h], ecx
mov eax, dword ptr [eax + 8]
movzx ecx, byte ptr [esi + 03Ch]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [ecx*8 + unk_c196e8]
mov ecx, dword ptr [ecx*8 + unk_c196ec]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 0Ch]
lea eax, [esi + 020h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], ecx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], ecx
mov al, byte ptr [esi + 03Dh]
or al, dl
jmp short loc_65ee68
loc_65ee22:
movzx edx, byte ptr [esi + 03Ch]
fstp st(0)
mov eax, dword ptr [edx*8 + unk_c19728]
fstp st(0)
mov edx, dword ptr [edx*8 + unk_c1972c]
fstp st(0)
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], eax
lea eax, [esp + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [ecx + 014h]
push eax
push ecx
lea ecx, [esi + 020h]
mov dword ptr [esp + 010h], edx
call near ptr _ZN7CVector15FromMultiply3X3ERK7CMatrixRKS_
mov al, byte ptr [esi + 03Dh]
and al, 0EFh
loc_65ee68:
mov byte ptr [esi + 03Dh], al
loc_65ee6b:
mov edx, dword ptr [esp + 01Ch]
add esi, 020h
mov eax, dword ptr [esi]
mov dword ptr [edx], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esi + 8]
mov dword ptr [edx + 8], eax
pop esi
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
