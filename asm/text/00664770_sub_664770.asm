.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern fZero:byte
extern unk_858b8c:byte
public sub_664770
public loc_6647d8
public loc_6647e8
public loc_6647eb
public loc_664824
public loc_664834
public loc_664865
public loc_664873
.text segment byte public use32 'CODE'
sub_664770:
sub esp, 030h
mov edx, dword ptr [ecx + 0Ch]
movsx eax, word ptr [edx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
push esi
mov esi, eax
push edi
mov edi, dword ptr [esi]
mov dword ptr [esp + 02Ch], edi
mov edi, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
add eax, 0Ch
mov dword ptr [esp + 034h], esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 020h], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [edx + 014h]
test eax, eax
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 030h], edi
lea esi, [eax + 030h]
jne short loc_6647d8
lea esi, [edx + 4]
loc_6647d8:
mov edi, dword ptr [esp + 040h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6647e8
add eax, 030h
jmp short loc_6647eb
loc_6647e8:
lea eax, [edi + 4]
loc_6647eb:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [edx + 014h]
test eax, eax
fsub dword ptr [esi + 8]
je short loc_664824
mov esi, dword ptr [eax]
mov dword ptr [esp + 8], esi
fld dword ptr [esp + 8]
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], esi
fld dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
jmp short loc_664834
loc_664824:
fld dword ptr [edx + 010h]
fcos
fld dword ptr [edx + 010h]
fsin
fld dword ptr ds:[fZero]
loc_664834:
fmul st(0), st(3)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_664865
fld dword ptr [esp + 020h]
mov byte ptr [ecx + 015h], 1
fadd dword ptr ds:[unk_858b8c]
jmp short loc_664873
loc_664865:
fld dword ptr [esp + 02Ch]
mov byte ptr [ecx + 015h], 0
fsub dword ptr ds:[unk_858b8c]
loc_664873:
mov esi, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [edx + 014h]
lea ecx, [esp + 014h]
push ecx
push edx
push esi
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
pop edi
mov eax, esi
pop esi
add esp, 030h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
