.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeListsEnabled:byte
extern _RwEngineInstance:byte
extern _masterFreeListPtr:byte
extern unk_c9a604:byte
public _FreeListCreate
public loc_8019c1
public loc_8019d2
public loc_8019fd
public loc_801a15
public loc_801a23
public loc_801a2c
public loc_801a33
public loc_801a74
public loc_801ace
public loc_801af5
public loc_801afb
public loc_801b1f
public loc_801b4a
public loc_801b5a
.text segment byte public use32 'CODE'
_FreeListCreate:
mov eax, dword ptr ds:[_FreeListsEnabled]
test eax, eax
jne short loc_8019c1
mov dword ptr [esp + 010h], 0
loc_8019c1:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
jne short loc_8019d2
mov edi, 4
loc_8019d2:
mov ebx, dword ptr [esp + 024h]
test ebx, ebx
jne short loc_801a2c
mov eax, dword ptr ds:[_masterFreeListPtr]
test eax, eax
je short loc_8019fd
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr ds:[_RwEngineInstance]
and ecx, 0FF0000h
push ecx
push eax
call dword ptr [edx + 0144h]
jmp short loc_801a15
loc_8019fd:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr ds:[_RwEngineInstance]
and eax, 0FF0000h
push eax
push 024h
call dword ptr [ecx + 0134h]
loc_801a15:
mov ebx, eax
add esp, 8
test ebx, ebx
jne short loc_801a23
pop edi
pop esi
pop ebp
pop ebx
ret
loc_801a23:
mov dword ptr [ebx + 018h], 2
jmp short loc_801a33
loc_801a2c:
mov dword ptr [ebx + 018h], 3
loc_801a33:
mov edx, dword ptr [esp + 014h]
lea ecx, [edi - 1]
not ecx
lea eax, [edx + edi*1 - 1]
mov edx, dword ptr [esp + 020h]
and eax, ecx
mov ecx, dword ptr [esp + 018h]
lea esi, [ebx + 010h]
mov dword ptr [ebx], eax
lea ebp, [ecx + 7]
mov dword ptr [ebx + 4], ecx
shr ebp, 3
test edx, edx
mov dword ptr [ebx + 0Ch], edi
mov dword ptr [ebx + 8], ebp
mov dword ptr [esi], esi
mov dword ptr [ebx + 014h], esi
jbe short loc_801ace
imul eax, ecx
add eax, ebp
lea edx, [eax + edi*1 + 7]
mov dword ptr [esp + 01Ch], edx
loc_801a74:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push ecx
call dword ptr [edx + 0134h]
mov edx, eax
add esp, 8
test edx, edx
je short loc_801af5
mov dword ptr [edx + 4], 0
mov dword ptr [edx], 0
mov eax, dword ptr [esi]
mov dword ptr [edx + 4], esi
mov dword ptr [edx], eax
mov ecx, dword ptr [esi]
lea edi, [edx + 8]
xor eax, eax
mov dword ptr [ecx + 4], edx
mov ecx, ebp
mov dword ptr [esi], edx
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esp + 020h]
dec eax
mov dword ptr [esp + 020h], eax
jne short loc_801a74
loc_801ace:
mov ecx, dword ptr ds:[unk_c9a604]
lea eax, [ebx + 01Ch]
mov dword ptr [ebx + 020h], offset unk_c9a604
pop edi
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_c9a604]
pop esi
pop ebp
mov dword ptr [edx + 4], eax
mov dword ptr ds:[unk_c9a604], eax
mov eax, ebx
pop ebx
ret
loc_801af5:
mov eax, dword ptr [esi]
cmp eax, esi
je short loc_801b1f
loc_801afb:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
mov eax, dword ptr [esi]
add esp, 4
cmp eax, esi
jne short loc_801afb
loc_801b1f:
test byte ptr [ebx + 018h], 1
jne short loc_801b5a
mov eax, dword ptr ds:[_masterFreeListPtr]
cmp eax, ebx
je short loc_801b4a
test eax, eax
je short loc_801b4a
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push eax
call dword ptr [ecx + 0148h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
ret
loc_801b4a:
mov edx, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [edx + 0138h]
add esp, 4
loc_801b5a:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
