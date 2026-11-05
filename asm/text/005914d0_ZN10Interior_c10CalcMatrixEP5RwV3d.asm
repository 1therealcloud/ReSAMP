.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType:near
extern _ZN15InteriorGroup_c9GetEntityEv:near
public _ZN10Interior_c10CalcMatrixEP5RwV3d
public loc_591575
.text segment byte public use32 'CODE'
_ZN10Interior_c10CalcMatrixEP5RwV3d:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 024h]
push edi
xor edi, edi
mov eax, 03F800000h
lea ebx, [esi + 018h]
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [ebx], eax
mov eax, dword ptr [esi + 014h]
or ecx, 020003h
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esi + 028h], edi
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 03Ch], edi
mov dword ptr [esi + 038h], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 050h], edi
mov dword ptr [esi + 04Ch], edi
mov dword ptr [esi + 048h], edi
mov dword ptr [esi + 024h], ecx
mov ecx, dword ptr [eax + 020h]
push edi
push ecx
lea edx, [esp + 014h]
push edx
push ebx
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov eax, dword ptr [esp + 02Ch]
push 2
push eax
push ebx
call near ptr _Z17RwMatrixTranslateP11RwMatrixTagPK5RwV3d15RwOpCombineType
mov ecx, dword ptr [esi + 0Ch]
add esp, 01Ch
call near ptr _ZN15InteriorGroup_c9GetEntityEv
mov eax, dword ptr [eax + 018h]
cmp eax, edi
je short loc_591575
mov eax, dword ptr [eax + 4]
add eax, 010h
push eax
push ebx
push ebx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_591575:
xor eax, eax
push eax
push ebx
push ebx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
