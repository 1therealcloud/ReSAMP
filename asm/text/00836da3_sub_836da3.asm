.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern __imp__GetCurrentDirectoryA@8:byte
extern __imp__GetFullPathNameA@16:byte
extern __validdrive:near
extern _malloc:near
extern _strcpy_0:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public sub_836da3
public loc_836de0
public loc_836de2
public loc_836df0
public loc_836e1e
public loc_836e30
public loc_836e4b
public loc_836e68
public loc_836e7d
.text segment byte public use32 'CODE'
sub_836da3:
push ebp
mov ebp, esp
sub esp, 010Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov ebx, dword ptr [ebp + 8]
test ebx, ebx
mov dword ptr [ebp - 4], eax
je short loc_836e1e
push ebx
call near ptr __validdrive
test eax, eax
pop ecx
jne short loc_836df0
call near ptr ___doserrno
mov dword ptr [eax], 0Fh
call near ptr __errno
mov dword ptr [eax], 0Dh
loc_836de0:
xor eax, eax
loc_836de2:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop ebx
call near ptr sub_82aad4
leave
ret
loc_836df0:
and byte ptr [ebp + 0Bh], 0
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 010Ch]
push eax
push 0104h
lea eax, [ebp + 8]
add bl, 040h
push eax
mov byte ptr [ebp + 8], bl
mov byte ptr [ebp + 9], 03Ah
mov byte ptr [ebp + 0Ah], 02Eh
call dword ptr ds:[__imp__GetFullPathNameA@16]
jmp short loc_836e30
loc_836e1e:
lea eax, [ebp - 010Ch]
push eax
push 0104h
call dword ptr ds:[__imp__GetCurrentDirectoryA@8]
loc_836e30:
test eax, eax
je short loc_836de0
inc eax
cmp eax, 0104h
ja short loc_836de0
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
jne short loc_836e68
cmp eax, dword ptr [ebp + 010h]
jg short loc_836e4b
mov eax, dword ptr [ebp + 010h]
loc_836e4b:
push eax
call near ptr _malloc
pop ecx
mov ecx, eax
test ecx, ecx
jne short loc_836e7d
call near ptr __errno
mov dword ptr [eax], 0Ch
jmp near ptr loc_836de0
loc_836e68:
cmp eax, dword ptr [ebp + 010h]
jle short loc_836e7d
call near ptr __errno
mov dword ptr [eax], 022h
jmp near ptr loc_836de0
loc_836e7d:
lea eax, [ebp - 010Ch]
push eax
push ecx
call near ptr _strcpy_0
pop ecx
pop ecx
jmp near ptr loc_836de2
.text ends
end
