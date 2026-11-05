.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __dosmaperr:near
extern __errno:near
extern __imp__GetLastError@0:byte
extern __imp__WriteFile@20:byte
extern __lseeki64_lk:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_c9c300:byte
public sub_82b6c2
public loc_82b6eb
public loc_82b71e
public loc_82b73e
public loc_82b74d
public loc_82b76a
public loc_82b779
public loc_82b7b9
public loc_82b7c2
public loc_82b7c4
public loc_82b7f0
public loc_82b812
public loc_82b81d
public loc_82b826
public loc_82b82b
public loc_82b840
public loc_82b854
public loc_82b857
public loc_82b859
.text segment byte public use32 'CODE'
sub_82b6c2:
push ebp
mov ebp, esp
sub esp, 0420h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push edi
xor edi, edi
cmp dword ptr [ebp + 010h], edi
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 014h], edi
mov dword ptr [ebp - 018h], edi
jne short loc_82b6eb
xor eax, eax
jmp near ptr loc_82b859
loc_82b6eb:
mov eax, dword ptr [ebp + 8]
push ebx
mov ebx, dword ptr [ebp + 8]
and eax, 01Fh
sar ebx, 5
push esi
lea esi, [eax + eax*8]
lea ebx, [ebx*4 + unk_c9c300]
mov eax, dword ptr [ebx]
shl esi, 2
test byte ptr [eax + esi*1 + 4], 020h
je short loc_82b71e
push 2
push edi
push edi
push dword ptr [ebp + 8]
call near ptr __lseeki64_lk
add esp, 010h
loc_82b71e:
mov eax, dword ptr [ebx]
add eax, esi
test byte ptr [eax + 4], 080h
je near ptr loc_82b7f0
cmp dword ptr [ebp + 010h], edi
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 8], edi
jbe near ptr loc_82b82b
loc_82b73e:
mov ecx, dword ptr [ebp - 010h]
sub ecx, dword ptr [ebp + 0Ch]
lea eax, [ebp - 0420h]
mov dword ptr [ebp - 0Ch], edi
loc_82b74d:
cmp ecx, dword ptr [ebp + 010h]
jae short loc_82b779
mov edx, dword ptr [ebp - 010h]
inc dword ptr [ebp - 010h]
mov dl, byte ptr [edx]
inc ecx
cmp dl, 0Ah
jne short loc_82b76a
inc dword ptr [ebp - 018h]
mov byte ptr [eax], 0Dh
inc eax
inc dword ptr [ebp - 0Ch]
loc_82b76a:
mov byte ptr [eax], dl
inc eax
inc dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 0Ch], 0400h
jl short loc_82b74d
loc_82b779:
mov edi, eax
lea eax, [ebp - 0420h]
sub edi, eax
push 0
lea eax, [ebp - 01Ch]
push eax
push edi
lea eax, [ebp - 0420h]
push eax
mov eax, dword ptr [ebx]
push dword ptr [eax + esi*1]
call dword ptr ds:[__imp__WriteFile@20]
test eax, eax
je short loc_82b7b9
mov eax, dword ptr [ebp - 01Ch]
add dword ptr [ebp - 014h], eax
cmp eax, edi
jl short loc_82b7c2
mov eax, dword ptr [ebp - 010h]
sub eax, dword ptr [ebp + 0Ch]
xor edi, edi
cmp eax, dword ptr [ebp + 010h]
jb short loc_82b73e
jmp short loc_82b7c4
loc_82b7b9:
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [ebp - 8], eax
loc_82b7c2:
xor edi, edi
loc_82b7c4:
mov eax, dword ptr [ebp - 014h]
cmp eax, edi
jne near ptr loc_82b854
cmp dword ptr [ebp - 8], edi
je short loc_82b82b
push 5
pop esi
cmp dword ptr [ebp - 8], esi
jne short loc_82b81d
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
mov dword ptr [eax], esi
jmp short loc_82b826
loc_82b7f0:
push edi
lea ecx, [ebp - 01Ch]
push ecx
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [eax]
call dword ptr ds:[__imp__WriteFile@20]
test eax, eax
je short loc_82b812
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 014h], eax
jmp short loc_82b7c4
loc_82b812:
call dword ptr ds:[__imp__GetLastError@0]
mov dword ptr [ebp - 8], eax
jmp short loc_82b7c4
loc_82b81d:
push dword ptr [ebp - 8]
call near ptr __dosmaperr
pop ecx
loc_82b826:
or eax, 0FFFFFFFFh
jmp short loc_82b857
loc_82b82b:
mov eax, dword ptr [ebx]
test byte ptr [eax + esi*1 + 4], 040h
je short loc_82b840
mov eax, dword ptr [ebp + 0Ch]
cmp byte ptr [eax], 01Ah
jne short loc_82b840
xor eax, eax
jmp short loc_82b857
loc_82b840:
call near ptr __errno
mov dword ptr [eax], 01Ch
call near ptr ___doserrno
mov dword ptr [eax], edi
jmp short loc_82b826
loc_82b854:
sub eax, dword ptr [ebp - 018h]
loc_82b857:
pop esi
pop ebx
loc_82b859:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
call near ptr sub_82aad4
leave
ret
.text ends
end
