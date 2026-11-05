.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_693610:near
extern fOne:byte
extern fZero:byte
extern unk_858c20:byte
extern unk_858fe4:byte
extern unk_870a74:byte
extern unk_870a78:byte
extern unk_870a7c:byte
public _ZN26CTaskComplexGoPickUpEntity18CreateFirstSubTaskEP4CPed
public loc_69364c
public loc_69365c
public loc_69365f
public loc_6936e2
public loc_6936ee
public loc_693726
public loc_69372f
public loc_693749
public loc_693778
public loc_69377f
public loc_693792
public loc_693799
public loc_693812
public loc_693831
public loc_693839
public loc_693856
public loc_693892
public loc_6938da
public loc_6938fc
public loc_69391a
public loc_693923
public loc_693926
public loc_693950
public loc_6939b9
.text segment byte public use32 'CODE'
_ZN26CTaskComplexGoPickUpEntity18CreateFirstSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_693610
push eax
mov dword ptr fs:[0], esp
sub esp, 024h
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0Ch]
test edi, edi
je near ptr loc_6939b9
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_69364c
lea ecx, [edi + 4]
loc_69364c:
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_69365c
add eax, 030h
jmp short loc_69365f
loc_69365c:
lea eax, [edx + 4]
loc_69365f:
fld dword ptr [eax + 8]
mov edx, dword ptr ds:[unk_870a74]
fsub dword ptr [ecx + 8]
push ebx
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fst dword ptr [esp + 040h]
fld dword ptr [eax]
fsub dword ptr [ecx]
fstp dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
movsx ecx, word ptr [edi + 022h]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, dword ptr [eax + 014h]
mov dword ptr [esi + 010h], edx
fld dword ptr [ebx + 4]
fchs
fsub dword ptr ds:[unk_870a78]
fstp dword ptr [esi + 014h]
fld dword ptr [ebx + 8]
fchs
fstp dword ptr [esi + 018h]
fld dword ptr [ebx + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr [ebx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_6936ee
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
fchs
fld dword ptr [esp + 040h]
fpatan
fstp dword ptr [esp + 040h]
je short loc_6936e2
mov eax, dword ptr [esp + 040h]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp near ptr loc_693799
loc_6936e2:
mov ecx, dword ptr [esp + 040h]
mov dword ptr [edi + 010h], ecx
jmp near ptr loc_693799
loc_6936ee:
fld dword ptr [ebx + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fcomp dword ptr [ebx + 010h]
fnstsw ax
test ah, 5
jp short loc_69372f
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
fchs
fld dword ptr [esp + 040h]
fpatan
fsub dword ptr ds:[unk_858fe4]
fstp dword ptr [esp + 040h]
je short loc_693726
mov edx, dword ptr [esp + 040h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_693799
loc_693726:
mov eax, dword ptr [esp + 040h]
mov dword ptr [edi + 010h], eax
jmp short loc_693799
loc_69372f:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_693749
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_693749:
mov edi, dword ptr [edi + 014h]
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 5
jp short loc_693799
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_693778
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
fchs
fxch st(1)
fpatan
fstp dword ptr [esp + 040h]
jmp short loc_69377f
loc_693778:
mov edx, dword ptr [eax + 010h]
mov dword ptr [esp + 040h], edx
loc_69377f:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_693792
mov eax, dword ptr [esp + 040h]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_693799
loc_693792:
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 010h], ecx
loc_693799:
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 4
jne short loc_693812
add eax, 044h
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 020h], 0
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esi + 0Ch]
add eax, 050h
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], edx
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], ecx
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 010h]
loc_693812:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 018h]
test eax, eax
je short loc_693839
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_693831
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_693839
loc_693831:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_693839:
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_693856
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_693856:
mov eax, dword ptr [edi + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 8]
mov edi, dword ptr [esi + 0Ch]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax]
mov eax, dword ptr [edi + 014h]
test eax, eax
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
jne short loc_693892
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [edi + 014h]
push edx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_693892:
mov edi, dword ptr [edi + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr [edi + 018h]
fld dword ptr [esp + 010h]
fmul dword ptr [edi + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [edi + 010h]
lea edi, [esi + 01Ch]
faddp st(1), st(0)
fld st(0)
fabs
fld dword ptr [esp + 040h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6938da
fstp st(0)
fstp st(0)
fld dword ptr ds:[unk_870a7c]
fadd dword ptr [ebx + 0Ch]
mov dword ptr [esi + 020h], 0
fstp dword ptr [edi]
jmp short loc_693926
loc_6938da:
fchs
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jne short loc_6938fc
fstp st(0)
fld dword ptr [ebx]
mov dword ptr [esi + 020h], 0
fsub dword ptr ds:[unk_870a7c]
fstp dword ptr [edi]
jmp short loc_693926
loc_6938fc:
fcomp dword ptr ds:[fZero]
mov dword ptr [edi], 0
fnstsw ax
test ah, 041h
jne short loc_69391a
fld dword ptr ds:[unk_870a7c]
fadd dword ptr [ebx + 010h]
jmp short loc_693923
loc_69391a:
fld dword ptr [ebx + 4]
fsub dword ptr ds:[unk_870a7c]
loc_693923:
fstp dword ptr [esi + 020h]
loc_693926:
fld dword ptr [ebx + 8]
pop ebx
fadd dword ptr ds:[fOne]
fstp dword ptr [esi + 024h]
mov esi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_693950
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_693950:
mov esi, dword ptr [esi + 014h]
push edi
lea ecx, [esp + 024h]
push esi
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 8]
push 028h
mov dword ptr [esp + 020h], edx
call near ptr _ZN5CTasknwEj
add esp, 010h
mov dword ptr [esp + 03Ch], eax
test eax, eax
mov dword ptr [esp + 034h], 0
je short loc_6939b9
push 1
push 0
push 0
push 03E4CCCCDh
lea ecx, [esp + 018h]
push ecx
push 4
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 024h]
mov dword ptr fs:[0], ecx
add esp, 030h
ret 4
loc_6939b9:
mov ecx, dword ptr [esp + 02Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 030h
ret 4
db 090h,090h
.text ends
end
