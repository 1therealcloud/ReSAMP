.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
public sub_65f780
public loc_65f797
public loc_65f79a
public loc_65f7d4
public loc_65f808
public loc_65f892
public loc_65f8a2
public loc_65f8b5
public loc_65f8ea
public loc_65f8fa
public loc_65f8fd
.text segment byte public use32 'CODE'
sub_65f780:
sub esp, 024h
push ebx
push esi
push edi
mov edi, ecx
mov ebx, dword ptr [edi + 0Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_65f797
add eax, 030h
jmp short loc_65f79a
loc_65f797:
lea eax, [ebx + 4]
loc_65f79a:
mov edx, dword ptr [eax]
lea esi, [edi + 044h]
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov al, byte ptr [edi + 02Ch]
test al, al
je near ptr loc_65f892
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_65f7d4
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [ebx + 014h]
push ecx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_65f7d4:
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ebx, dword ptr [edi + 0Ch]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [ebx + 014h]
test eax, eax
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
jne short loc_65f808
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_65f808:
fld dword ptr [edi + 010h]
mov ebx, dword ptr [ebx + 014h]
fld dword ptr [esp + 0Ch]
add ebx, 010h
fmul st(0), st(1)
mov ecx, dword ptr [ebx]
fld dword ptr [esp + 010h]
mov edx, dword ptr [ebx + 4]
fmul st(0), st(2)
mov eax, dword ptr [ebx + 8]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 020h], eax
fmul st(0), st(2)
fstp dword ptr [esp + 02Ch]
fadd dword ptr [esi]
fstp dword ptr [esi]
fstp st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
fld dword ptr [edi + 014h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fld dword ptr [esp + 01Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 020h]
fmul st(0), st(2)
fstp dword ptr [esp + 02Ch]
fadd dword ptr [esi]
fstp dword ptr [esi]
fstp st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
jmp short loc_65f8a2
loc_65f892:
fld dword ptr [edi + 010h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fld dword ptr [edi + 014h]
fadd dword ptr [edi + 048h]
fstp dword ptr [edi + 048h]
loc_65f8a2:
mov eax, dword ptr [edi + 0Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
je short loc_65f8b5
cmp cl, 3
jne short loc_65f8ea
loc_65f8b5:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 044h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 048h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [eax + 04Ch]
fstp dword ptr [esp + 02Ch]
fxch st(1)
fadd dword ptr [esi]
fstp dword ptr [esi]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
loc_65f8ea:
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_65f8fa
add eax, 030h
jmp short loc_65f8fd
loc_65f8fa:
lea eax, [ecx + 4]
loc_65f8fd:
fld dword ptr [esi]
fsub dword ptr [eax]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [edi + 050h]
pop edi
fstp st(0)
pop esi
fstp st(0)
pop ebx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
