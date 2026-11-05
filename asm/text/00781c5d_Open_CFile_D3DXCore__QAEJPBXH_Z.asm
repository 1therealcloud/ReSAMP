.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __chkstk:near
extern __imp__CreateFileA@28:byte
extern __imp__CreateFileMappingA@24:byte
extern __imp__CreateFileW@28:byte
extern __imp__GetFileSize@8:byte
extern __imp__GetLastError@0:byte
extern __imp__GetVersionExA@4:byte
extern __imp__MapViewOfFile@20:byte
extern __imp__WideCharToMultiByte@32:byte
public ?Open@CFile@D3DXCore@@QAEJPBXH@Z
public loc_781c7e
public loc_781ce0
public loc_781d00
public loc_781d19
public loc_781d5f
public loc_781d6c
public loc_781d6f
public loc_781d71
.text segment byte public use32 'CODE'
?Open@CFile@D3DXCore@@QAEJPBXH@Z:
push ebp
lea ebp, [esp - 070h]
sub esp, 098h
push ebx
push esi
xor esi, esi
cmp dword ptr [ebp + 078h], esi
push edi
mov edi, ecx
jne short loc_781c7e
mov eax, 08876086Ch
jmp near ptr loc_781d71
loc_781c7e:
cmp dword ptr [ebp + 07Ch], esi
je short loc_781d00
lea eax, [ebp - 028h]
push eax
mov dword ptr [ebp - 028h], 094h
call dword ptr ds:[__imp__GetVersionExA@4]
cmp dword ptr [ebp - 018h], 2
je short loc_781ce0
mov ebx, dword ptr ds:[__imp__WideCharToMultiByte@32]
push esi
push esi
push esi
push esi
push -1
push dword ptr [ebp + 078h]
push esi
push 0FDE9h
call ebx
mov dword ptr [ebp + 06Ch], eax
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp + 07Ch], esp
push esi
push esi
push dword ptr [ebp + 06Ch]
push dword ptr [ebp + 07Ch]
push -1
push dword ptr [ebp + 078h]
push esi
push 0FDE9h
call ebx
mov eax, dword ptr [ebp + 07Ch]
mov dword ptr [ebp + 078h], eax
mov dword ptr [ebp + 07Ch], esi
loc_781ce0:
cmp dword ptr [ebp + 07Ch], esi
je short loc_781d00
push esi
push 010000000h
push 3
push esi
push 1
push 080000000h
push dword ptr [ebp + 078h]
call dword ptr ds:[__imp__CreateFileW@28]
jmp short loc_781d19
loc_781d00:
push esi
push 010000000h
push 3
push esi
push 1
push 080000000h
push dword ptr [ebp + 078h]
call dword ptr ds:[__imp__CreateFileA@28]
loc_781d19:
cmp eax, -1
mov dword ptr [edi], eax
je short loc_781d5f
push esi
push esi
push esi
push 2
push esi
push eax
call dword ptr ds:[__imp__CreateFileMappingA@24]
cmp eax, -1
mov dword ptr [edi + 4], eax
je short loc_781d5f
push esi
push dword ptr [edi]
call dword ptr ds:[__imp__GetFileSize@8]
cmp eax, -1
mov dword ptr [edi + 0Ch], eax
je short loc_781d5f
cmp eax, esi
je short loc_781d6c
push esi
push esi
push esi
push 4
push dword ptr [edi + 4]
call dword ptr ds:[__imp__MapViewOfFile@20]
cmp eax, esi
mov dword ptr [edi + 8], eax
jne short loc_781d6f
loc_781d5f:
call dword ptr ds:[__imp__GetLastError@0]
mov eax, 088760B59h
jmp short loc_781d71
loc_781d6c:
mov dword ptr [edi + 8], esi
loc_781d6f:
xor eax, eax
loc_781d71:
lea esp, [ebp - 034h]
pop edi
pop esi
pop ebx
add ebp, 070h
leave
ret 8
.text ends
end
