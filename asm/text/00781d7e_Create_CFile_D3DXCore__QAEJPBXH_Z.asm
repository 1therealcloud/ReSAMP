.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __chkstk:near
extern __imp__CreateFileA@28:byte
extern __imp__CreateFileW@28:byte
extern __imp__GetLastError@0:byte
extern __imp__GetVersionExA@4:byte
extern __imp__WideCharToMultiByte@32:byte
public ?Create@CFile@D3DXCore@@QAEJPBXH@Z
public loc_781da2
public loc_781e04
public loc_781e1f
public loc_781e33
public loc_781e47
public loc_781e49
.text segment byte public use32 'CODE'
?Create@CFile@D3DXCore@@QAEJPBXH@Z:
push ebp
lea ebp, [esp - 070h]
sub esp, 09Ch
push ebx
push esi
push edi
xor esi, esi
cmp dword ptr [ebp + 078h], esi
mov edi, ecx
mov dword ptr [ebp + 06Ch], edi
jne short loc_781da2
mov eax, 08876086Ch
jmp near ptr loc_781e49
loc_781da2:
cmp dword ptr [ebp + 07Ch], esi
je short loc_781e1f
lea eax, [ebp - 02Ch]
push eax
mov dword ptr [ebp - 02Ch], 094h
call dword ptr ds:[__imp__GetVersionExA@4]
cmp dword ptr [ebp - 01Ch], 2
je short loc_781e04
mov edi, dword ptr ds:[__imp__WideCharToMultiByte@32]
push esi
push esi
push esi
push esi
push -1
push dword ptr [ebp + 078h]
mov ebx, 0FDE9h
push esi
push ebx
call edi
mov dword ptr [ebp + 068h], eax
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp + 07Ch], esp
push esi
push esi
push dword ptr [ebp + 068h]
push dword ptr [ebp + 07Ch]
push -1
push dword ptr [ebp + 078h]
push esi
push ebx
call edi
mov eax, dword ptr [ebp + 07Ch]
mov edi, dword ptr [ebp + 06Ch]
mov dword ptr [ebp + 078h], eax
mov dword ptr [ebp + 07Ch], esi
loc_781e04:
cmp dword ptr [ebp + 07Ch], esi
je short loc_781e1f
push esi
push esi
push 2
push esi
push esi
push 040000000h
push dword ptr [ebp + 078h]
call dword ptr ds:[__imp__CreateFileW@28]
jmp short loc_781e33
loc_781e1f:
push esi
push esi
push 2
push esi
push esi
push 040000000h
push dword ptr [ebp + 078h]
call dword ptr ds:[__imp__CreateFileA@28]
loc_781e33:
cmp eax, -1
mov dword ptr [edi], eax
jne short loc_781e47
call dword ptr ds:[__imp__GetLastError@0]
mov eax, 088760B59h
jmp short loc_781e49
loc_781e47:
xor eax, eax
loc_781e49:
lea esp, [ebp - 038h]
pop edi
pop esi
pop ebx
add ebp, 070h
leave
ret 8
.text ends
end
