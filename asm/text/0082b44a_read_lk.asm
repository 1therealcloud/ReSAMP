.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __dosmaperr:near
extern __errno:near
extern __imp__GetLastError@0:byte
extern __imp__ReadFile@20:byte
extern __lseek_lk:near
extern unk_c9c300:byte
public __read_lk
public loc_82b4b0
public loc_82b4ea
public loc_82b4fa
public loc_82b502
public loc_82b525
public loc_82b527
public loc_82b53f
public loc_82b55b
public loc_82b570
public loc_82b575
public loc_82b59d
public loc_82b5be
public loc_82b5c9
public loc_82b5ce
public loc_82b5e3
public loc_82b5e6
public loc_82b5e7
public loc_82b5f5
public loc_82b605
public loc_82b60b
public loc_82b610
public loc_82b612
.text segment byte public use32 'CODE'
__read_lk:
push ebp
mov ebp, esp
sub esp, 0Ch
and dword ptr [ebp - 8], 0
cmp dword ptr [ebp + 010h], 0
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push esi
push edi
mov edx, ebx
je near ptr loc_82b610
mov eax, dword ptr [ebp + 8]
mov ecx, eax
and eax, 01Fh
sar ecx, 5
lea esi, [eax + eax*8]
lea edi, [ecx*4 + unk_c9c300]
mov eax, dword ptr [edi]
shl esi, 2
add eax, esi
mov cl, byte ptr [eax + 4]
test cl, 2
jne near ptr loc_82b610
test cl, 048h
je short loc_82b4b0
mov al, byte ptr [eax + 5]
cmp al, 0Ah
je short loc_82b4b0
dec dword ptr [ebp + 010h]
mov byte ptr [ebx], al
mov eax, dword ptr [edi]
lea edx, [ebx + 1]
mov dword ptr [ebp - 8], 1
mov byte ptr [eax + esi*1 + 5], 0Ah
loc_82b4b0:
push 0
lea eax, [ebp - 0Ch]
push eax
push dword ptr [ebp + 010h]
mov eax, dword ptr [edi]
push edx
push dword ptr [eax + esi*1]
call dword ptr ds:[__imp__ReadFile@20]
test eax, eax
jne short loc_82b502
call dword ptr ds:[__imp__GetLastError@0]
push 5
pop esi
cmp eax, esi
jne short loc_82b4ea
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
mov dword ptr [eax], esi
jmp short loc_82b4fa
loc_82b4ea:
cmp eax, 06Dh
je near ptr loc_82b610
push eax
call near ptr __dosmaperr
pop ecx
loc_82b4fa:
or eax, 0FFFFFFFFh
jmp near ptr loc_82b612
loc_82b502:
mov eax, dword ptr [edi]
mov edx, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], edx
lea ecx, [eax + esi*1 + 4]
mov al, byte ptr [ecx]
test al, al
jns near ptr loc_82b60b
test edx, edx
je short loc_82b525
cmp byte ptr [ebx], 0Ah
jne short loc_82b525
or al, 4
jmp short loc_82b527
loc_82b525:
and al, 0FBh
loc_82b527:
mov byte ptr [ecx], al
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 8]
add ecx, eax
cmp eax, ecx
mov dword ptr [ebp + 010h], eax
mov dword ptr [ebp - 8], ecx
jae near ptr loc_82b605
loc_82b53f:
mov eax, dword ptr [ebp + 010h]
mov al, byte ptr [eax]
cmp al, 01Ah
je near ptr loc_82b5f5
cmp al, 0Dh
je short loc_82b55b
mov byte ptr [ebx], al
inc ebx
inc dword ptr [ebp + 010h]
jmp near ptr loc_82b5e7
loc_82b55b:
dec ecx
cmp dword ptr [ebp + 010h], ecx
jae short loc_82b575
mov eax, dword ptr [ebp + 010h]
inc eax
cmp byte ptr [eax], 0Ah
jne short loc_82b570
add dword ptr [ebp + 010h], 2
jmp short loc_82b5c9
loc_82b570:
mov dword ptr [ebp + 010h], eax
jmp short loc_82b5e3
loc_82b575:
inc dword ptr [ebp + 010h]
push 0
lea eax, [ebp - 0Ch]
push eax
push 1
lea eax, [ebp - 1]
push eax
mov eax, dword ptr [edi]
push dword ptr [eax + esi*1]
call dword ptr ds:[__imp__ReadFile@20]
test eax, eax
jne short loc_82b59d
call dword ptr ds:[__imp__GetLastError@0]
test eax, eax
jne short loc_82b5e3
loc_82b59d:
cmp dword ptr [ebp - 0Ch], 0
je short loc_82b5e3
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 048h
je short loc_82b5be
mov al, byte ptr [ebp - 1]
cmp al, 0Ah
je short loc_82b5c9
mov byte ptr [ebx], 0Dh
mov ecx, dword ptr [edi]
mov byte ptr [ecx + esi*1 + 5], al
jmp short loc_82b5e6
loc_82b5be:
cmp ebx, dword ptr [ebp + 0Ch]
jne short loc_82b5ce
cmp byte ptr [ebp - 1], 0Ah
jne short loc_82b5ce
loc_82b5c9:
mov byte ptr [ebx], 0Ah
jmp short loc_82b5e6
loc_82b5ce:
push 1
push -1
push dword ptr [ebp + 8]
call near ptr __lseek_lk
add esp, 0Ch
cmp byte ptr [ebp - 1], 0Ah
je short loc_82b5e7
loc_82b5e3:
mov byte ptr [ebx], 0Dh
loc_82b5e6:
inc ebx
loc_82b5e7:
mov ecx, dword ptr [ebp - 8]
cmp dword ptr [ebp + 010h], ecx
jb near ptr loc_82b53f
jmp short loc_82b605
loc_82b5f5:
mov eax, dword ptr [edi]
lea esi, [eax + esi*1 + 4]
mov al, byte ptr [esi]
test al, 040h
jne short loc_82b605
or al, 2
mov byte ptr [esi], al
loc_82b605:
sub ebx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 8], ebx
loc_82b60b:
mov eax, dword ptr [ebp - 8]
jmp short loc_82b612
loc_82b610:
xor eax, eax
loc_82b612:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
