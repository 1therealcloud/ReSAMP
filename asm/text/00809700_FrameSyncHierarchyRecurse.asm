.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
public _FrameSyncHierarchyRecurse
public loc_80970c
public loc_809733
public loc_809743
public loc_809753
public loc_809778
.text segment byte public use32 'CODE'
_FrameSyncHierarchyRecurse:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_809778
push ebx
push ebp
push edi
loc_80970c:
mov ecx, dword ptr [esp + 018h]
xor ebx, ebx
mov bl, byte ptr [esi + 3]
or ebx, ecx
test bl, 4
je short loc_809733
mov eax, dword ptr [esi + 4]
lea ecx, [esi + 010h]
add eax, 050h
lea edx, [esi + 050h]
push eax
push ecx
push edx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_809733:
mov edi, dword ptr [esi + 090h]
lea ebp, [esi + 090h]
cmp edi, ebp
je short loc_809753
loc_809743:
lea eax, [edi - 8]
push eax
call dword ptr [eax + 010h]
mov edi, dword ptr [edi]
add esp, 4
cmp edi, ebp
jne short loc_809743
loc_809753:
mov al, byte ptr [esi + 3]
push ebx
and al, 0F3h
mov byte ptr [esi + 3], al
mov eax, dword ptr [esi + 098h]
push eax
call near ptr _FrameSyncHierarchyRecurse
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_80970c
pop edi
pop ebp
pop ebx
loc_809778:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
