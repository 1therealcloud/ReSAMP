.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern unk_858b8c:byte
public _ZN5CBike18SetUpWheelColModelEP9CColModel
public loc_6b6850
public loc_6b6872
public loc_6b68d0
public loc_6b68f2
.text segment byte public use32 'CODE'
_ZN5CBike18SetUpWheelColModelEP9CColModel:
sub esp, 050h
push ebx
mov ebx, ecx
movsx ecx, word ptr [ebx + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ebx + 05A4h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 064h]
mov ebp, dword ptr [edi + 02Ch]
mov ecx, ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 064h], edx
call near ptr _ZN7CEntity11GetColModelEv
lea ecx, [eax + 018h]
mov esi, dword ptr [ecx]
lea edx, [edi + 018h]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [ecx + 8]
mov dword ptr [edx + 8], esi
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov esi, eax
mov ecx, 6
rep movsd
mov eax, dword ptr [ebx + 05B0h]
lea esi, [eax + 010h]
mov ecx, 010h
lea edi, [esp + 020h]
rep movsd
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_6b6872
loc_6b6850:
push 2
lea edx, [esi + 010h]
push edx
lea eax, [esp + 028h]
push eax
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp esi, eax
je short loc_6b6872
test esi, esi
jne short loc_6b6850
loc_6b6872:
mov edx, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 058h]
push 0FFh
push 0Dh
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esp + 06Ch]
fld dword ptr [edx + 040h]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_858b8c]
push 043h
lea ecx, [esp + 020h]
push ecx
push ecx
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [esp]
mov dword ptr [esp + 030h], eax
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ebx, dword ptr [ebx + 05B4h]
lea esi, [ebx + 010h]
mov ecx, 010h
lea edi, [esp + 020h]
rep movsd
mov esi, dword ptr [ebx + 4]
test esi, esi
je short loc_6b68f2
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6b68d0:
push 2
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _Z17RwMatrixTransformP11RwMatrixTagPKS_15RwOpCombineType
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp esi, eax
je short loc_6b68f2
test esi, esi
jne short loc_6b68d0
loc_6b68f2:
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
push 0FFh
push 0Fh
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 06Ch]
fld dword ptr [eax + 044h]
push 043h
fmul dword ptr ds:[unk_858b8c]
lea edx, [esp + 020h]
push edx
push ecx
mov dword ptr [esp + 030h], ecx
fstp dword ptr [esp]
mov ecx, dword ptr [ebp + 8]
add ecx, 014h
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
pop edi
pop esi
mov word ptr [ebp], 2
pop ebp
mov al, 1
pop ebx
add esp, 050h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
