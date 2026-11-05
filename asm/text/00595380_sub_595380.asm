.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern sub_44dd10:near
public sub_595380
public loc_595496
public loc_5954b3
public loc_5954ed
public loc_595502
public loc_595517
public loc_59552a
public loc_59553f
public loc_595554
.text segment byte public use32 'CODE'
sub_595380:
sub esp, 084h
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 8]
movsx ecx, word ptr [eax + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 014h], edx
add eax, 0Ch
mov edx, dword ptr [eax]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 8], ecx
mov ecx, eax
mov dword ptr [esp + 0Ch], edx
mov edx, eax
mov dword ptr [esp + 04Ch], ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [esp + 028h], edx
mov edx, ecx
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 01Ch], eax
mov eax, ecx
mov dword ptr [esp + 064h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 040h], eax
mov eax, edx
mov dword ptr [esp + 070h], ecx
mov dword ptr [esp + 034h], ecx
mov ecx, edx
mov dword ptr [esp + 050h], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [esp + 044h], ecx
mov ecx, eax
mov dword ptr [esp + 074h], edx
mov dword ptr [esp + 020h], edx
mov edx, eax
mov dword ptr [esp + 05Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 038h], edx
mov edx, ecx
mov dword ptr [esp + 068h], eax
mov dword ptr [esp + 02Ch], eax
mov eax, ecx
push ebp
mov dword ptr [esp + 040h], edx
mov edx, dword ptr [esp + 010h]
push esi
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 02Ch], ecx
mov eax, edx
mov ecx, edx
push edi
mov dword ptr [esp + 084h], edx
mov dword ptr [esp + 078h], eax
mov dword ptr [esp + 06Ch], ecx
mov dword ptr [esp + 060h], edx
mov dword ptr [esp + 01Ch], 0497423F0h
mov dword ptr [esp + 020h], 0497423F0h
mov dword ptr [esp + 024h], 0497423F0h
mov dword ptr [esp + 010h], 0C97423F0h
mov dword ptr [esp + 014h], 0C97423F0h
mov dword ptr [esp + 018h], 0C97423F0h
lea esi, [esp + 028h]
mov ebp, 8
loc_595496:
mov edi, dword ptr [ebx + 8]
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_5954b3
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5954b3:
mov edi, dword ptr [edi + 014h]
push esi
lea ecx, [esp + 08Ch]
push edi
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov edx, esi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
fld dword ptr [esi]
fcomp dword ptr [esp + 028h]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_5954ed
mov ecx, dword ptr [esi]
mov dword ptr [esp + 01Ch], ecx
loc_5954ed:
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_595502
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 020h], edx
loc_595502:
fld dword ptr [esi + 8]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_595517
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 024h], eax
loc_595517:
fld dword ptr [esi]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_59552a
mov ecx, dword ptr [esi]
mov dword ptr [esp + 010h], ecx
loc_59552a:
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_59553f
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 014h], edx
loc_59553f:
fld dword ptr [esi + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_595554
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 018h], eax
loc_595554:
add esi, 0Ch
dec ebp
jne near ptr loc_595496
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
mov ecx, offset ThePaths
call near ptr sub_44dd10
pop edi
pop esi
pop ebp
pop ebx
add esp, 084h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
