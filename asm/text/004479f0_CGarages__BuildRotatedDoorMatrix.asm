.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_859998:byte
public CGarages__BuildRotatedDoorMatrix
public loc_447a2a
public loc_447a45
public loc_447a80
public loc_447ab3
public loc_447ad6
public loc_447afa
public loc_447b1e
public loc_447b42
public loc_447b66
.text segment byte public use32 'CODE'
CGarages__BuildRotatedDoorMatrix:
sub esp, 01Ch
fld dword ptr [esp + 024h]
push esi
fmul dword ptr ds:[unk_859998]
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld st(0)
fsin
fstp dword ptr [esp + 028h]
fcos
fstp dword ptr [esp + 4]
jne short loc_447a2a
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447a2a:
push edi
mov edi, dword ptr [esi + 014h]
test edi, edi
jne short loc_447a45
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447a45:
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr [edi + 010h]
fld dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 8]
fmul dword ptr [eax + 014h]
mov dword ptr [esp + 014h], edx
pop edi
fchs
fstp dword ptr [esp + 8]
fstp dword ptr [esp + 0Ch]
jne short loc_447a80
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447a80:
mov edx, dword ptr [esi + 014h]
lea ecx, [esp + 8]
push ecx
add edx, 010h
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
jne short loc_447ab3
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447ab3:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_447ad6
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447ad6:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_447afa
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447afa:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_447b1e
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447b1e:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 020h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_447b42
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447b42:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 024h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_447b66
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_447b66:
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx + 028h], eax
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
