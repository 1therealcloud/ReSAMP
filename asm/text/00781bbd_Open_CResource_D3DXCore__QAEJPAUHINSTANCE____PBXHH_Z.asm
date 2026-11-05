.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_FindResourceA:byte
extern __imp_FindResourceW:byte
extern __imp_GetLastError:byte
extern __imp_LoadResource:byte
extern __imp_LockResource:byte
extern __imp_SizeofResource:byte
extern sub_781b9e:near
public ?Open@CResource@D3DXCore@@QAEJPAUHINSTANCE__@@PBXHH@Z
public loc_781bd0
public loc_781be1
public loc_781bf6
public loc_781c06
public loc_781c35
public loc_781c42
public loc_781c44
.text segment byte public use32 'CODE'
?Open@CResource@D3DXCore@@QAEJPAUHINSTANCE__@@PBXHH@Z:
push ebp
mov ebp, esp
push ebx
push esi
mov ebx, ecx
xor esi, esi
cmp dword ptr [ebx], esi
push edi
je short loc_781bd0
call near ptr sub_781b9e
loc_781bd0:
cmp dword ptr [ebp + 014h], esi
mov edi, dword ptr ds:[__imp_FindResourceW]
jne short loc_781be1
mov edi, dword ptr ds:[__imp_FindResourceA]
loc_781be1:
cmp dword ptr [ebp + 010h], esi
je short loc_781bf6
push 2
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call edi
mov esi, eax
test esi, esi
jne short loc_781c06
loc_781bf6:
push 0Ah
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call edi
mov esi, eax
test esi, esi
je short loc_781c35
loc_781c06:
push esi
push dword ptr [ebp + 8]
call dword ptr ds:[__imp_SizeofResource]
test eax, eax
mov dword ptr [ebx + 8], eax
je short loc_781c35
push esi
push dword ptr [ebp + 8]
call dword ptr ds:[__imp_LoadResource]
test eax, eax
mov dword ptr [ebx], eax
je short loc_781c35
push eax
call dword ptr ds:[__imp_LockResource]
test eax, eax
mov dword ptr [ebx + 4], eax
jne short loc_781c42
loc_781c35:
call dword ptr ds:[__imp_GetLastError]
mov eax, 088760B59h
jmp short loc_781c44
loc_781c42:
xor eax, eax
loc_781c44:
pop edi
pop esi
pop ebx
pop ebp
ret 010h
.text ends
end
