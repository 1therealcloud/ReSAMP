.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CMatrixaSERKS_:near
public _ZN10CPlaceable9SetMatrixERK7CMatrix
public loc_54f672
public loc_54f679
.text segment byte public use32 'CODE'
_ZN10CPlaceable9SetMatrixERK7CMatrix:
sub esp, 010h
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_54f679
cmp dword ptr [esi + 028h], 03F800000h
jne short loc_54f672
fld dword ptr [esi + 034h]
mov eax, dword ptr [esi + 030h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 038h]
mov edx, dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 010h]
add edi, 4
fchs
mov ecx, eax
fld dword ptr [esi + 014h]
fpatan
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [edi + 8], eax
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edi + 0Ch], ecx
pop edi
pop esi
add esp, 010h
ret 4
loc_54f672:
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
loc_54f679:
mov ecx, dword ptr [edi + 014h]
push esi
call near ptr _ZN7CMatrixaSERKS_
pop edi
pop esi
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
