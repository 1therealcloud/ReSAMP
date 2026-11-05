.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FrameSyncHierarchyRecurse:near
extern _FrameSyncHierarchyRecurseNoLTM:near
extern _RwEngineInstance:byte
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
public __rwFrameSyncDirty
public loc_809575
public loc_809579
public loc_8095a2
public loc_8095b2
public loc_8095c6
public loc_8095d6
public loc_8095da
public loc_8095fd
public loc_80960d
public loc_80961d
public loc_809645
public loc_809655
public loc_809669
public loc_809673
public loc_809683
public loc_809693
public loc_8096b4
public loc_8096b8
public loc_8096d2
.text segment byte public use32 'CODE'
__rwFrameSyncDirty:
sub esp, 010h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
add eax, 0BCh
mov dword ptr [esp + 010h], eax
mov ebx, dword ptr [eax]
cmp ebx, eax
mov dword ptr [esp + 8], ebx
je near ptr loc_8096d2
push ebp
push esi
push edi
jmp short loc_809579
loc_809575:
mov ebx, dword ptr [esp + 014h]
loc_809579:
xor eax, eax
mov al, byte ptr [ebx - 5]
test al, 1
mov dword ptr [esp + 010h], eax
je near ptr loc_809645
mov ebp, eax
and ebp, 4
mov dword ptr [esp + 018h], ebp
je short loc_8095a2
lea esi, [ebx + 8]
lea edi, [ebx + 048h]
mov ecx, 010h
rep movsd
loc_8095a2:
mov esi, dword ptr [ebx + 088h]
lea edi, [ebx + 088h]
cmp esi, edi
je short loc_8095c6
loc_8095b2:
lea eax, [esi - 8]
push eax
call dword ptr [eax + 010h]
mov esi, dword ptr [esi]
add esp, 4
cmp esi, edi
jne short loc_8095b2
mov eax, dword ptr [esp + 010h]
loc_8095c6:
mov esi, dword ptr [ebx + 090h]
test esi, esi
je near ptr loc_8096b8
jmp short loc_8095da
loc_8095d6:
mov ebp, dword ptr [esp + 018h]
loc_8095da:
xor ebx, ebx
mov bl, byte ptr [esi + 3]
or ebx, ebp
test bl, 4
je short loc_8095fd
mov ecx, dword ptr [esi + 4]
lea edx, [esi + 010h]
add ecx, 050h
lea eax, [esi + 050h]
push ecx
push edx
push eax
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_8095fd:
mov edi, dword ptr [esi + 090h]
lea ebp, [esi + 090h]
cmp edi, ebp
je short loc_80961d
loc_80960d:
lea eax, [edi - 8]
push eax
call dword ptr [eax + 010h]
mov edi, dword ptr [edi]
add esp, 4
cmp edi, ebp
jne short loc_80960d
loc_80961d:
mov al, byte ptr [esi + 3]
mov ecx, dword ptr [esi + 098h]
and al, 0F3h
push ebx
push ecx
mov byte ptr [esi + 3], al
call near ptr _FrameSyncHierarchyRecurse
mov esi, dword ptr [esi + 09Ch]
add esp, 8
test esi, esi
jne short loc_8095d6
mov ebx, dword ptr [esp + 014h]
jmp short loc_8096b4
loc_809645:
mov esi, dword ptr [ebx + 088h]
lea edi, [ebx + 088h]
cmp esi, edi
je short loc_809669
loc_809655:
lea eax, [esi - 8]
push eax
call dword ptr [eax + 010h]
mov esi, dword ptr [esi]
add esp, 4
cmp esi, edi
jne short loc_809655
mov eax, dword ptr [esp + 010h]
loc_809669:
mov edi, dword ptr [ebx + 090h]
test edi, edi
je short loc_8096b8
loc_809673:
mov esi, dword ptr [edi + 090h]
lea ebp, [edi + 090h]
cmp esi, ebp
je short loc_809693
loc_809683:
lea eax, [esi - 8]
push eax
call dword ptr [eax + 010h]
mov esi, dword ptr [esi]
add esp, 4
cmp esi, ebp
jne short loc_809683
loc_809693:
mov al, byte ptr [edi + 3]
mov edx, dword ptr [edi + 098h]
and al, 0F7h
push edx
mov byte ptr [edi + 3], al
call near ptr _FrameSyncHierarchyRecurseNoLTM
mov edi, dword ptr [edi + 09Ch]
add esp, 4
test edi, edi
jne short loc_809673
loc_8096b4:
mov eax, dword ptr [esp + 010h]
loc_8096b8:
mov ecx, dword ptr [esp + 01Ch]
and al, 0F0h
mov byte ptr [ebx - 5], al
mov eax, dword ptr [ebx]
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jne near ptr loc_809575
pop edi
pop esi
pop ebp
loc_8096d2:
mov eax, dword ptr ds:[_RwEngineInstance]
pop ebx
add eax, 0BCh
mov dword ptr [eax], eax
mov eax, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + 0BCh]
mov dword ptr [eax + 0C0h], ecx
mov eax, 1
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
