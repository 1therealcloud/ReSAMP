.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetCurrentProcess@0:byte
extern __imp__TerminateProcess@8:byte
extern __lock:near
extern __unlock:near
extern unk_8a5a34:byte
extern unk_8a5a3c:byte
extern unk_8a5a40:byte
extern unk_8a5a48:byte
extern unk_c9ac40:byte
extern unk_c9ac44:byte
extern unk_c9ac48:byte
extern unk_c9d428:byte
extern unk_c9d42c:byte
extern unknown_libname_35:near
public _doexit
public loc_823c03
public loc_823c2d
public loc_823c35
public loc_823c43
public loc_823c4a
public loc_823c5a
public loc_823c62
public loc_823c69
public loc_823c79
public loc_823c81
public loc_823c88
public loc_823c99
public loc_823cab
.text segment byte public use32 'CODE'
_doexit:
push ebp
mov ebp, esp
push esi
push edi
push 8
call near ptr __lock
xor esi, esi
inc esi
cmp dword ptr ds:[unk_c9ac48], esi
pop ecx
jne short loc_823c03
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetCurrentProcess@0]
push eax
call dword ptr ds:[__imp__TerminateProcess@8]
loc_823c03:
cmp dword ptr [ebp + 0Ch], 0
mov al, byte ptr [ebp + 010h]
mov dword ptr ds:[unk_c9ac44], esi
mov byte ptr ds:[unk_c9ac40], al
jne short loc_823c69
mov ecx, dword ptr ds:[unk_c9d42c]
test ecx, ecx
je short loc_823c4a
mov eax, dword ptr ds:[unk_c9d428]
sub eax, 4
cmp eax, ecx
jmp short loc_823c43
loc_823c2d:
mov eax, dword ptr [eax]
test eax, eax
je short loc_823c35
call eax
loc_823c35:
mov eax, dword ptr ds:[unk_c9d428]
sub eax, 4
cmp eax, dword ptr ds:[unk_c9d42c]
loc_823c43:
mov dword ptr ds:[unk_c9d428], eax
jae short loc_823c2d
loc_823c4a:
mov eax, offset unk_8a5a34
mov esi, offset unk_8a5a3c
cmp eax, esi
mov edi, eax
jae short loc_823c69
loc_823c5a:
mov eax, dword ptr [edi]
test eax, eax
je short loc_823c62
call eax
loc_823c62:
add edi, 4
cmp edi, esi
jb short loc_823c5a
loc_823c69:
mov eax, offset unk_8a5a40
mov esi, offset unk_8a5a48
cmp eax, esi
mov edi, eax
jae short loc_823c88
loc_823c79:
mov eax, dword ptr [edi]
test eax, eax
je short loc_823c81
call eax
loc_823c81:
add edi, 4
cmp edi, esi
jb short loc_823c79
loc_823c88:
cmp dword ptr [ebp + 010h], 0
pop edi
pop esi
je short loc_823c99
push 8
call near ptr __unlock
jmp short loc_823cab
loc_823c99:
push dword ptr [ebp + 8]
mov dword ptr ds:[unk_c9ac48], 1
call near ptr unknown_libname_35
loc_823cab:
pop ecx
pop ebp
ret
.text ends
end
