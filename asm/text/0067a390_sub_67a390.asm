.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern unk_8d2f1c:byte
extern unk_8d2f20:byte
extern unk_8d2f24:byte
extern unk_8d2f28:byte
extern unk_8d2f2c:byte
extern unk_8d2f30:byte
extern unk_c18f78:byte
extern unk_c18f7c:byte
public sub_67a390
public loc_67a3a7
public loc_67a3aa
public loc_67a3f6
public loc_67a437
public loc_67a475
public loc_67a4b3
public loc_67a4c8
public loc_67a4db
public loc_67a52a
public loc_67a56a
public loc_67a56d
public loc_67a571
public loc_67a59f
public loc_67a5a8
public loc_67a5c0
.text segment byte public use32 'CODE'
sub_67a390:
sub esp, 024h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_67a3a7
add eax, 030h
jmp short loc_67a3aa
loc_67a3a7:
lea eax, [ecx + 4]
loc_67a3aa:
mov edx, dword ptr [eax]
mov ebx, dword ptr [esp + 034h]
mov ecx, ebx
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 02Ch]
test eax, eax
db 0Fh,084h,0D4h,01h,00h,00h ; je 0x67a59f
fld dword ptr [eax + 020h]
mov ecx, dword ptr [eax + 014h]
fdiv dword ptr [ecx + 010h]
movsx eax, word ptr [eax + 02Ch]
add eax, -079h
cmp eax, 0Dh
fstp dword ptr [esp + 030h]
db 0Fh,087h,0B7h,01h,00h,00h ; ja 0x67a59f
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x67a5c0]
dd offset loc_67a5c0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x67a5a8]
dd offset loc_67a5a8
loc_67a3f6:
fld dword ptr ds:[unk_8d2f24]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[unk_c18f78]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 030h]
fld dword ptr ds:[unk_8d2f1c]
fmul st(0), st(1)
fadd st(0), st(3)
fstp dword ptr [esp + 8]
fmul dword ptr ds:[unk_8d2f20]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
jmp near ptr loc_67a4db
loc_67a437:
fld dword ptr ds:[unk_8d2f28]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[unk_8d2f2c]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 030h]
fld dword ptr ds:[unk_8d2f24]
fmul st(0), st(1)
fadd st(0), st(3)
fstp dword ptr [esp + 8]
fmul dword ptr ds:[unk_c18f78]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
jmp short loc_67a4db
loc_67a475:
fld dword ptr ds:[unk_8d2f30]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[unk_c18f7c]
fmul dword ptr [esp + 030h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 030h]
fld dword ptr ds:[unk_8d2f24]
fmul st(0), st(1)
fadd st(0), st(3)
fstp dword ptr [esp + 8]
fmul dword ptr ds:[unk_c18f78]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
jmp short loc_67a4db
loc_67a4b3:
mov eax, dword ptr ds:[unk_8d2f28]
mov ecx, dword ptr ds:[unk_8d2f2c]
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 010h], ecx
jmp short loc_67a4db
loc_67a4c8:
mov edx, dword ptr ds:[unk_8d2f30]
mov eax, dword ptr ds:[unk_c18f7c]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 010h], eax
loc_67a4db:
fld dword ptr [esi + 014h]
lea ecx, [esi + 018h]
mov edx, dword ptr [ecx]
fst dword ptr [esp + 030h]
push ebp
mov ebp, dword ptr [ecx + 4]
mov eax, dword ptr [ecx + 8]
push edi
mov edi, dword ptr [esi + 024h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], ebp
mov dword ptr [esp + 024h], eax
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
jbe short loc_67a571
cmp cl, 5
jae short loc_67a571
mov eax, dword ptr [edi + 014h]
fstp st(0)
test eax, eax
jne short loc_67a52a
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_67a52a:
mov edi, dword ptr [edi + 014h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 02Ch]
push edi
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov esi, dword ptr [esi + 024h]
mov dword ptr [esp + 028h], edx
mov ebp, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], ebp
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov ecx, dword ptr [esi + 014h]
add esp, 0Ch
test ecx, ecx
je short loc_67a56a
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_67a56d
loc_67a56a:
fld dword ptr [esi + 010h]
loc_67a56d:
fadd dword ptr [esp + 038h]
loc_67a571:
fld st(0)
mov ecx, ebx
fsin
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], eax
pop edi
pop ebp
fmul dword ptr [esp + 8]
fsubr dword ptr [ebx]
fstp dword ptr [ebx]
fcos
fmul dword ptr [esp + 8]
fadd dword ptr [ebx + 4]
fstp dword ptr [ebx + 4]
fld dword ptr [esp + 010h]
fadd dword ptr [ebx + 8]
fstp dword ptr [ebx + 8]
loc_67a59f:
pop esi
pop ebx
add esp, 024h
ret 8
nop
loc_67a5a8:
dd offset loc_67a4c8
dd offset loc_67a3f6
dd offset loc_67a437
dd offset loc_67a4b3
dd offset loc_67a475
dd offset loc_67a59f
loc_67a5c0:
db 00h,05h,05h,05h,05h,05h,05h,05h,05h,01h,02h,03h,04h,00h,090h,090h
.text ends
end
