.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN14CBaseModelInfo11Get2dEffectEi:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
public sub_533380
public loc_5333a0
public loc_5333b9
public loc_5333c2
public loc_5333d8
public loc_5333f2
.text segment byte public use32 'CODE'
sub_533380:
push ecx
push ebx
mov ebx, ecx
movsx eax, word ptr [ebx + 022h]
push ebp
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [ebp + 0Dh]
push esi
push edi
xor edi, edi
test eax, eax
mov dword ptr [esp + 010h], eax
jle short loc_5333c2
loc_5333a0:
push edi
mov ecx, ebp
call near ptr _ZN14CBaseModelInfo11Get2dEffectEi
mov esi, eax
cmp byte ptr [esi + 0Ch], 8
jne short loc_5333b9
mov ecx, dword ptr [esp + 01Ch]
cmp dword ptr [esi + 010h], ecx
je short loc_5333d8
loc_5333b9:
mov eax, dword ptr [esp + 010h]
inc edi
cmp edi, eax
jl short loc_5333a0
loc_5333c2:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
xor ecx, ecx
pop ebp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
pop ebx
pop ecx
ret 8
loc_5333d8:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_5333f2
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [ebx + 014h]
push edx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5333f2:
mov eax, dword ptr [ebx + 014h]
push esi
mov esi, dword ptr [esp + 01Ch]
push eax
push esi
call near ptr _ZmlRK7CMatrixRK7CVector
add esp, 0Ch
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h
.text ends
end
