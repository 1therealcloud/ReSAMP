.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeLibrary@4:byte
extern __imp__GetLastError@0:byte
extern __imp__GetProcAddress@8:byte
extern __imp__InterlockedExchange@8:byte
extern __imp__LoadLibraryA@4:byte
extern __imp__LocalAlloc@8:byte
extern __imp__RaiseException@16:byte
extern unk_c9abe0:byte
extern unk_c9abe4:byte
extern unk_c9abe8:byte
public sub_820dbd
public loc_820e42
public loc_820e73
public loc_820e7c
public loc_820e98
public loc_820eb7
public loc_820ee6
public loc_820f07
public loc_820f3b
public loc_820f42
public loc_820f58
public loc_820f8d
public loc_820fb9
public loc_820fd8
public loc_820fdd
public loc_820ff8
public loc_820ffa
.text segment byte public use32 'CODE'
sub_820dbd:
push ebp
mov ebp, esp
sub esp, 044h
push ebx
mov eax, 0400000h
push esi
mov esi, dword ptr [ebp + 8]
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 4]
mov ebx, dword ptr [esi + 0Ch]
add edx, eax
add ecx, eax
push edi
mov edi, dword ptr [esi + 014h]
add edi, eax
add ebx, eax
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [esi + 010h]
add edx, eax
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp - 038h], ecx
xor ecx, ecx
xor eax, eax
mov dword ptr [ebp - 0Ch], edi
lea edi, [ebp - 030h]
mov dword ptr [ebp - 044h], 024h
mov dword ptr [ebp - 040h], esi
mov dword ptr [ebp - 034h], ecx
stosd
mov eax, dword ptr [esi]
and eax, 1
test al, al
mov dword ptr [ebp - 02Ch], ecx
mov dword ptr [ebp - 028h], ecx
mov dword ptr [ebp - 024h], ecx
jne short loc_820e42
lea eax, [ebp - 044h]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp + 0Ch]
push eax
push 1
push ecx
push 0C06D0057h
call dword ptr ds:[__imp__RaiseException@16]
xor eax, eax
jmp near ptr loc_820ffa
loc_820e42:
mov eax, dword ptr [ebp - 018h]
mov edi, dword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
sub eax, ebx
sar eax, 2
shl eax, 2
add edx, eax
mov edx, dword ptr [edx]
mov dword ptr [ebp + 8], eax
mov eax, edx
shr eax, 01Fh
not eax
and eax, 1
mov dword ptr [ebp - 034h], eax
je short loc_820e73
lea eax, [edx + 0400002h]
mov dword ptr [ebp - 030h], eax
jmp short loc_820e7c
loc_820e73:
and edx, 0FFFFh
mov dword ptr [ebp - 030h], edx
loc_820e7c:
mov eax, dword ptr ds:[unk_c9abe8]
xor ebx, ebx
cmp eax, ecx
je short loc_820e98
lea edx, [ebp - 044h]
push edx
push ecx
call eax
mov ebx, eax
test ebx, ebx
jne near ptr loc_820fdd
loc_820e98:
test edi, edi
jne near ptr loc_820f42
mov eax, dword ptr ds:[unk_c9abe8]
test eax, eax
je short loc_820eb7
lea ecx, [ebp - 044h]
push ecx
push 1
call eax
mov edi, eax
test edi, edi
jne short loc_820f07
loc_820eb7:
push dword ptr [ebp - 038h]
call dword ptr ds:[__imp__LoadLibraryA@4]
mov edi, eax
test edi, edi
jne short loc_820f07
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [ebp - 024h], eax
mov eax, dword ptr ds:[unk_c9abe4]
test eax, eax
je short loc_820ee6
lea ecx, [ebp - 044h]
push ecx
push 3
call eax
mov edi, eax
test edi, edi
jne short loc_820f07
loc_820ee6:
lea eax, [ebp - 044h]
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp + 0Ch]
push eax
push 1
push 0
push 0C06D007Eh
call dword ptr ds:[__imp__RaiseException@16]
mov eax, dword ptr [ebp - 028h]
jmp near ptr loc_820ffa
loc_820f07:
push edi
push dword ptr [ebp - 018h]
call dword ptr ds:[__imp__InterlockedExchange@8]
cmp eax, edi
je short loc_820f3b
cmp dword ptr [esi + 018h], 0
je short loc_820f42
push 8
push 040h
call dword ptr ds:[__imp__LocalAlloc@8]
test eax, eax
je short loc_820f42
mov dword ptr [eax + 4], esi
mov ecx, dword ptr ds:[unk_c9abe0]
mov dword ptr [eax], ecx
mov dword ptr ds:[unk_c9abe0], eax
jmp short loc_820f42
loc_820f3b:
push edi
call dword ptr ds:[__imp__FreeLibrary@4]
loc_820f42:
mov eax, dword ptr ds:[unk_c9abe8]
test eax, eax
mov dword ptr [ebp - 02Ch], edi
je short loc_820f58
lea ecx, [ebp - 044h]
push ecx
push 2
call eax
mov ebx, eax
loc_820f58:
test ebx, ebx
jne short loc_820fd8
cmp dword ptr [esi + 014h], ebx
je short loc_820f8d
cmp dword ptr [esi + 01Ch], ebx
je short loc_820f8d
mov eax, dword ptr [edi + 03Ch]
add eax, edi
cmp dword ptr [eax], 04550h
jne short loc_820f8d
mov ecx, dword ptr [ebp - 4]
cmp dword ptr [eax + 8], ecx
jne short loc_820f8d
cmp edi, dword ptr [eax + 034h]
jne short loc_820f8d
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 8]
mov ebx, dword ptr [ecx + eax*1]
test ebx, ebx
jne short loc_820fd8
loc_820f8d:
push dword ptr [ebp - 030h]
push edi
call dword ptr ds:[__imp__GetProcAddress@8]
mov ebx, eax
test ebx, ebx
jne short loc_820fd8
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [ebp - 024h], eax
mov eax, dword ptr ds:[unk_c9abe4]
test eax, eax
je short loc_820fb9
lea ecx, [ebp - 044h]
push ecx
push 4
call eax
mov ebx, eax
loc_820fb9:
test ebx, ebx
jne short loc_820fd8
lea eax, [ebp - 044h]
mov dword ptr [ebp + 8], eax
lea eax, [ebp + 8]
push eax
push 1
push ebx
push 0C06D007Fh
call dword ptr ds:[__imp__RaiseException@16]
mov ebx, dword ptr [ebp - 028h]
loc_820fd8:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ebx
loc_820fdd:
mov eax, dword ptr ds:[unk_c9abe8]
test eax, eax
je short loc_820ff8
and dword ptr [ebp - 024h], 0
lea ecx, [ebp - 044h]
push ecx
push 5
mov dword ptr [ebp - 02Ch], edi
mov dword ptr [ebp - 028h], ebx
call eax
loc_820ff8:
mov eax, ebx
loc_820ffa:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
