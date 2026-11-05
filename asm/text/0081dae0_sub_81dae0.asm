.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleFileNameA@12:byte
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetSystemDirectoryA@8:byte
extern __imp__LoadLibraryA@4:byte
extern __imp__RegCloseKey@4:byte
extern __imp__RegOpenKeyExA@20:byte
extern __imp__RegQueryValueExA@24:byte
extern aQuicktime_qtsF:byte
extern aSoftwareAppleC:byte
extern unk_8e2a8c:byte
public sub_81dae0
public loc_81db35
public loc_81db60
public loc_81db77
public loc_81dbc2
public loc_81dc7e
public loc_81dcc3
public loc_81dcd2
public loc_81dd88
public loc_81ddcd
public loc_81dddc
public loc_81de62
.text segment byte public use32 'CODE'
sub_81dae0:
sub esp, 010Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 0118h]
push esi
xor ebx, ebx
xor esi, esi
cmp ebp, ebx
push edi
je near ptr loc_81de62
push ebp
call dword ptr ds:[__imp__GetModuleHandleA@4]
mov edi, dword ptr ds:[__imp__GetModuleFileNameA@12]
cmp eax, ebx
je short loc_81db35
lea ecx, [esp + 018h]
push 0104h
push ecx
push eax
call edi
test eax, eax
jbe short loc_81db35
lea edx, [esp + 018h]
push edx
call dword ptr ds:[__imp__LoadLibraryA@4]
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_81db35:
lea eax, [esp + 018h]
push 0104h
push eax
push ebx
call edi
test eax, eax
jbe short loc_81dbc2
lea edi, [esp + 018h]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
lea eax, [esp + ecx*1 + 017h]
lea ecx, [esp + 018h]
cmp eax, ecx
jb short loc_81dbc2
loc_81db60:
mov cl, byte ptr [eax]
cmp cl, 05Ch
je short loc_81db77
cmp cl, 02Fh
je short loc_81db77
dec eax
lea edx, [esp + 018h]
cmp eax, edx
jae short loc_81db60
jmp short loc_81dbc2
loc_81db77:
lea ecx, [esp + 018h]
cmp eax, ecx
jb short loc_81dbc2
mov byte ptr [eax + 1], bl
mov edi, ebp
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
sub edi, ecx
lea edx, [esp + 018h]
mov esi, edi
mov ebp, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebp
dec edi
shr ecx, 2
rep movsd
mov ecx, ebp
lea eax, [esp + 018h]
and ecx, 3
push eax
rep movsb
call dword ptr ds:[__imp__LoadLibraryA@4]
mov esi, eax
cmp esi, ebx
jne near ptr loc_81de62
loc_81dbc2:
mov ebp, dword ptr ds:[__imp__RegOpenKeyExA@20]
lea ecx, [esp + 010h]
push ecx
push 020019h
push ebx
push offset aSoftwareAppleC
push 080000002h
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 028h], 0104h
call ebp
test eax, eax
jne near ptr loc_81dcc3
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 014h]
lea eax, [esp + 018h]
push edx
push eax
push ebx
push ebx
push offset aQuicktime_qtsF
push ecx
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne near ptr loc_81dcc3
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr ds:[__imp__RegCloseKey@4]
lea edi, [esp + 018h]
or ecx, 0FFFFFFFFh
xor eax, eax
mov dword ptr [esp + 010h], ebx
repne scasb
not ecx
dec ecx
cmp byte ptr [esp + ecx*1 + 017h], 05Ch
je short loc_81dc7e
lea edi, [esp + 018h]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
cmp byte ptr [esp + ecx*1 + 017h], 02Fh
je short loc_81dc7e
mov edi, offset unk_8e2a8c
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 018h]
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov edi, edx
mov edx, ecx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_81dc7e:
mov edi, dword ptr [esp + 0120h]
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 018h]
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov edi, edx
mov edx, ecx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
lea eax, [esp + 018h]
and ecx, 3
push eax
rep movsb
call dword ptr ds:[__imp__LoadLibraryA@4]
mov esi, eax
cmp esi, ebx
jne near ptr loc_81de62
loc_81dcc3:
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
je short loc_81dcd2
push eax
call dword ptr ds:[__imp__RegCloseKey@4]
loc_81dcd2:
lea ecx, [esp + 010h]
mov dword ptr [esp + 010h], ebx
push ecx
push 020019h
push ebx
push offset aSoftwareAppleC
push 080000001h
mov dword ptr [esp + 028h], 0104h
call ebp
test eax, eax
jne near ptr loc_81ddcd
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 014h]
lea eax, [esp + 018h]
push edx
push eax
push ebx
push ebx
push offset aQuicktime_qtsF
push ecx
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne near ptr loc_81ddcd
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr ds:[__imp__RegCloseKey@4]
lea edi, [esp + 018h]
or ecx, 0FFFFFFFFh
xor eax, eax
mov dword ptr [esp + 010h], ebx
repne scasb
not ecx
dec ecx
cmp byte ptr [esp + ecx*1 + 017h], 05Ch
je short loc_81dd88
lea edi, [esp + 018h]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
cmp byte ptr [esp + ecx*1 + 017h], 02Fh
je short loc_81dd88
mov edi, offset unk_8e2a8c
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 018h]
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebp, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebp
dec edi
shr ecx, 2
rep movsd
mov ecx, ebp
and ecx, 3
rep movsb
loc_81dd88:
mov edi, dword ptr [esp + 0120h]
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 018h]
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebp, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebp
dec edi
shr ecx, 2
rep movsd
mov ecx, ebp
lea eax, [esp + 018h]
and ecx, 3
push eax
rep movsb
call dword ptr ds:[__imp__LoadLibraryA@4]
mov esi, eax
cmp esi, ebx
jne near ptr loc_81de62
loc_81ddcd:
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
je short loc_81dddc
push eax
call dword ptr ds:[__imp__RegCloseKey@4]
loc_81dddc:
lea ecx, [esp + 018h]
push 0104h
push ecx
call dword ptr ds:[__imp__GetSystemDirectoryA@8]
test eax, eax
jbe short loc_81de62
mov edi, offset unk_8e2a8c
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 018h]
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebx, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebx
dec edi
shr ecx, 2
rep movsd
mov ecx, ebx
lea edx, [esp + 018h]
and ecx, 3
rep movsb
mov edi, dword ptr [esp + 0120h]
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebx, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebx
dec edi
shr ecx, 2
rep movsd
mov ecx, ebx
lea eax, [esp + 018h]
and ecx, 3
push eax
rep movsb
call dword ptr ds:[__imp__LoadLibraryA@4]
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_81de62:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
db 090h
.text ends
end
